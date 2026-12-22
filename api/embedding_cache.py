"""
Thread-safe In-Memory Embedding Cache untuk Pencocokan Wajah Multi-Gate.
Menjaga paritas matematis 100% dengan `score_face_identity` di `api/facenet_utils.py`
serta mendukung invalidasi otomatis, backend DB/Dual/Disk, dan matrix dot-product NumPy.
"""

import os
import pickle
import threading
import numpy as np


_VALID_STORAGE_MODES = ("disk", "dual", "db")


def encode_embedding_bytes(vec, expected_dim: int = 512) -> bytes:
    """
    Validates a 1-D finite embedding vector of shape (expected_dim,) with norm > 1e-9,
    L2-normalizes it as np.float32, and serializes it to raw little-endian bytes (2048 bytes for 512-d).
    """
    if vec is None:
        raise ValueError("Embedding vector cannot be None")
    arr = np.asarray(vec, dtype=np.float32)
    if arr.ndim != 1 or arr.shape != (expected_dim,):
        raise ValueError(f"Expected 1-D vector of shape ({expected_dim},), got {arr.shape}")
    if not np.all(np.isfinite(arr)):
        raise ValueError("Embedding vector contains NaN or Inf values")
    norm = float(np.linalg.norm(arr))
    if norm <= 1e-9:
        raise ValueError("Embedding vector norm is too close to zero")
    normed = (arr / norm).astype(np.float32)
    return normed.tobytes()


def decode_embedding_bytes(raw, expected_dim: int = 512) -> np.ndarray:
    """
    Decodes raw bytes/memoryview/bytearray into a 1-D L2-normalized np.float32 vector
    of shape (expected_dim,), validating byte size, finiteness, and non-zero norm.
    """
    if raw is None:
        raise ValueError("Raw embedding bytes cannot be None")
    raw_bytes = bytes(raw)
    expected_bytes = expected_dim * 4
    if len(raw_bytes) != expected_bytes:
        raise ValueError(f"Expected {expected_bytes} bytes for dim {expected_dim}, got {len(raw_bytes)}")
    arr = np.frombuffer(raw_bytes, dtype=np.float32).copy()
    if arr.shape != (expected_dim,):
        raise ValueError(f"Expected decoded shape ({expected_dim},), got {arr.shape}")
    if not np.all(np.isfinite(arr)):
        raise ValueError("Decoded embedding vector contains NaN or Inf values")
    norm = float(np.linalg.norm(arr))
    if norm <= 1e-9:
        raise ValueError("Decoded embedding vector norm is too close to zero")
    return (arr / norm).astype(np.float32)


def _read_txt_metadata(txt_path: str, fallback_nip: str) -> tuple[str, str]:
    """Membaca file metadata [NIP, Nama] UTF-8 (fallback ke nama folder)."""
    if not os.path.exists(txt_path):
        return fallback_nip, fallback_nip
    try:
        with open(txt_path, "r", encoding="utf-8") as f:
            line = f.readline().strip().strip("[]")
        parts = line.split(", ", 1)
        nip = parts[0].strip() or fallback_nip
        name = parts[1].strip() if len(parts) > 1 and parts[1].strip() else nip
        return nip, name
    except Exception:
        return fallback_nip, fallback_nip


def _prune_outlier_embeddings(embeddings, min_coherence: float = 0.60) -> list[np.ndarray]:
    """
    Menyaring embedding outlier berdasarkan rata-rata kemiripan leave-one-out.
    Identik dengan `prune_outlier_embeddings` di `api/facenet_utils.py`.
    """
    normed = []
    for emb in (embeddings or []):
        if emb is None:
            continue
        arr = np.asarray(emb, dtype=np.float32)
        n = float(np.linalg.norm(arr))
        if n > 1e-9:
            normed.append(arr / n)

    if len(normed) <= 2:
        return normed

    coherences = []
    for i, vec in enumerate(normed):
        others = [float(np.dot(vec, normed[j])) for j in range(len(normed)) if j != i]
        coherences.append(sum(others) / len(others))

    kept = [vec for vec, coh in zip(normed, coherences) if coh >= min_coherence]
    if len(kept) < 2:
        ranked = sorted(zip(coherences, normed), key=lambda pair: pair[0], reverse=True)
        return [vec for _, vec in ranked[:2]]
    return kept


def _extract_query_vector(test_embedding) -> np.ndarray | None:
    """Mengekstrak dan menormalisasi vektor query tunggal (float32, L2-normalized)."""
    if test_embedding is None:
        return None
    q_arr = None
    if isinstance(test_embedding, (list, tuple)):
        for cand in test_embedding:
            if cand is not None:
                q_arr = np.asarray(cand, dtype=np.float32)
                break
    else:
        q_arr = np.asarray(test_embedding, dtype=np.float32)

    if q_arr is None or q_arr.size == 0:
        return None
    q_norm = float(np.linalg.norm(q_arr))
    if q_norm <= 1e-9:
        return None
    return (q_arr / q_norm).astype(np.float32)


class EmbeddingCache:
    """Cache vektor biometrik thread-safe dengan master matrix NumPy & invalidasi selektif."""

    @staticmethod
    def _validate_storage_mode(storage_mode: str) -> str:
        if not isinstance(storage_mode, str):
            raise ValueError(f"Invalid storage_mode: {storage_mode!r}. Expected one of {_VALID_STORAGE_MODES}.")
        mode = storage_mode.strip().lower()
        if mode not in _VALID_STORAGE_MODES:
            raise ValueError(f"Invalid storage_mode: {storage_mode!r}. Expected one of {_VALID_STORAGE_MODES}.")
        return mode

    @staticmethod
    def _normalize_model_name(model_name: str | None) -> str:
        if model_name is None:
            return "keras_facenet_512"
        cleaned = str(model_name).strip()
        return cleaned or "keras_facenet_512"

    def __init__(
        self,
        embeddings_dir: str,
        admin_embeddings_dir: str | None = None,
        min_coherence: float = 0.60,
        storage_mode: str = "dual",
        model_name: str = "keras_facenet_512",
        db_loader=None,
    ):
        self.embeddings_dir = embeddings_dir
        self.admin_embeddings_dir = admin_embeddings_dir
        self.min_coherence = float(min_coherence)
        self.storage_mode = self._validate_storage_mode(storage_mode)
        self.model_name = self._normalize_model_name(model_name)
        self._db_loader = db_loader
        self._lock = threading.RLock()
        self._version = 0

        self._primary: dict[str, dict] = {}
        self._admin: dict[str, dict] = {}
        self._all_primary_scanned = False

        self._mat_dirty = True
        self._mat_keys: list[str] = []
        self._mat_entries: list[dict] = []
        self._mat_key_to_idx: dict[str, int] = {}
        self._mat_centroids: np.ndarray | None = None

    def configure(self, storage_mode=None, model_name=None, db_loader=None):
        """Memperbarui konfigurasi backend cache dan menginvalidasi seluruh entri."""
        with self._lock:
            if storage_mode is not None:
                self.storage_mode = self._validate_storage_mode(storage_mode)
            if model_name is not None:
                self.model_name = self._normalize_model_name(model_name)
            if db_loader is not None:
                self._db_loader = db_loader
            self.invalidate(None)

    def invalidate(self, nip: str | None = None):
        """Menghapus cache entri tertentu (atau seluruh cache jika nip=None)."""
        with self._lock:
            self._version += 1
            if nip is None:
                self._primary.clear()
                self._admin.clear()
                self._all_primary_scanned = False
                self._mat_dirty = True
                self._mat_keys = []
                self._mat_entries = []
                self._mat_key_to_idx = {}
                self._mat_centroids = None
                return

            key = str(nip)
            removed = False
            if key in self._primary:
                del self._primary[key]
                removed = True
            if key in self._admin:
                del self._admin[key]
            if removed:
                self._mat_dirty = True
            # Reset full-scan flag so new folders added manually can be rediscovered on candidate_ids=None
            self._all_primary_scanned = False

    def _build_entry_from_vectors(
        self,
        folder_name,
        nip,
        name,
        raw_vectors,
        source,
        pkl_path=None,
        txt_path=None,
        pkl_mtime=None,
        txt_mtime=None,
    ) -> dict | None:
        if raw_vectors is None:
            return None

        if isinstance(raw_vectors, np.ndarray) and raw_vectors.ndim == 1:
            raw_list = [raw_vectors]
        else:
            raw_list = list(raw_vectors)

        if not raw_list:
            return None

        sample_count = len(raw_list)
        clean_embs = _prune_outlier_embeddings(raw_list, min_coherence=self.min_coherence)
        if not clean_embs:
            return None

        clean_mat = np.vstack(clean_embs).astype(np.float32)
        centroid = np.mean(clean_mat, axis=0)
        c_norm = float(np.linalg.norm(centroid))
        if c_norm <= 1e-9:
            return None
        centroid = (centroid / c_norm).astype(np.float32)

        resolved_nip = str(nip or folder_name)
        resolved_name = str(name or resolved_nip)
        return {
            "nip": resolved_nip,
            "name": resolved_name,
            "centroid": centroid,
            "clean_embs": clean_mat,
            "sample_count": sample_count,
            "source": source,
            "pkl_path": pkl_path,
            "txt_path": txt_path,
            "pkl_mtime": pkl_mtime,
            "txt_mtime": txt_mtime,
        }

    def _build_entries_from_db_payload(self, payload: dict[str, dict] | None) -> dict[str, dict]:
        entries: dict[str, dict] = {}
        if not payload:
            return entries
        for key, item in payload.items():
            if not isinstance(item, dict):
                continue
            k = str(key)
            nip = item.get("nip") or k
            name = item.get("name") or nip
            vectors = item.get("vectors")
            if (vectors is None or len(vectors) == 0) and item.get("centroid") is not None:
                vectors = [item["centroid"]]
            entry = self._build_entry_from_vectors(
                folder_name=k,
                nip=nip,
                name=name,
                raw_vectors=vectors,
                source="db",
            )
            if entry is not None:
                entries[k] = entry
        return entries

    def _load_entry(self, base_dir: str, folder_name: str) -> dict | None:
        if not base_dir:
            return None
        pkl_path = os.path.join(base_dir, folder_name, f"{folder_name}.pkl")
        if not os.path.exists(pkl_path):
            return None
        txt_path = os.path.join(base_dir, folder_name, f"{folder_name}.txt")

        try:
            pkl_mtime = os.path.getmtime(pkl_path)
            txt_mtime = os.path.getmtime(txt_path) if os.path.exists(txt_path) else None
            with open(pkl_path, "rb") as f:
                known_embeddings = pickle.load(f)
        except Exception:
            return None

        cand_nip, cand_name = _read_txt_metadata(txt_path, folder_name)
        return self._build_entry_from_vectors(
            folder_name=folder_name,
            nip=cand_nip,
            name=cand_name,
            raw_vectors=known_embeddings,
            source="disk",
            pkl_path=pkl_path,
            txt_path=txt_path,
            pkl_mtime=pkl_mtime,
            txt_mtime=txt_mtime,
        )

    @staticmethod
    def _is_entry_stale(entry: dict) -> bool:
        if entry.get("source") != "disk":
            return False
        try:
            if not os.path.exists(entry["pkl_path"]):
                return True
            if os.path.getmtime(entry["pkl_path"]) != entry["pkl_mtime"]:
                return True
            txt_exists = os.path.exists(entry["txt_path"])
            if txt_exists:
                if os.path.getmtime(entry["txt_path"]) != entry["txt_mtime"]:
                    return True
            elif entry["txt_mtime"] is not None:
                return True
            return False
        except OSError:
            return True

    def _ensure_all_primary_loaded(self):
        for attempt in range(3):
            with self._lock:
                if self._all_primary_scanned:
                    return
                mode = self.storage_mode
                model_name = self.model_name
                db_loader = self._db_loader
                start_version = self._version
                existing_disk_keys = {
                    k for k, v in self._primary.items() if v.get("source") == "disk"
                }

            db_entries: dict[str, dict] = {}
            if mode in ("db", "dual") and db_loader is not None:
                db_payload = db_loader(None, "primary", model_name)
                db_entries = self._build_entries_from_db_payload(db_payload)

            disk_folders: set[str] = set()
            new_disk_entries: dict[str, dict] = {}
            if mode in ("disk", "dual"):
                if self.embeddings_dir and os.path.isdir(self.embeddings_dir):
                    disk_folders = {
                        entry.name
                        for entry in os.scandir(self.embeddings_dir)
                        if entry.is_dir()
                    }
                for fname in disk_folders:
                    if mode == "dual" and fname in db_entries:
                        continue
                    if fname in existing_disk_keys:
                        continue
                    loaded = self._load_entry(self.embeddings_dir, fname)
                    if loaded is not None:
                        new_disk_entries[fname] = loaded

            with self._lock:
                if (
                    self._version != start_version
                    or self.storage_mode != mode
                    or self.model_name != model_name
                ):
                    if attempt < 2:
                        continue
                    # Concurrent invalidations exhausted retries; leave _all_primary_scanned=False
                    # and let the next call rescan cleanly.
                    return

                if mode == "db":
                    valid_keys = set(db_entries.keys())
                    for k in [k for k in self._primary if k not in valid_keys]:
                        del self._primary[k]
                        self._mat_dirty = True
                    if db_entries:
                        self._primary.update(db_entries)
                        self._mat_dirty = True
                elif mode == "disk":
                    for k in [
                        k
                        for k, v in self._primary.items()
                        if k not in disk_folders or v.get("source") != "disk"
                    ]:
                        del self._primary[k]
                        self._mat_dirty = True
                    if new_disk_entries:
                        self._primary.update(new_disk_entries)
                        self._mat_dirty = True
                else:  # dual
                    valid_keys = set(db_entries.keys()) | disk_folders
                    for k in [k for k in self._primary if k not in valid_keys]:
                        del self._primary[k]
                        self._mat_dirty = True
                    if db_entries:
                        self._primary.update(db_entries)
                        self._mat_dirty = True
                    if new_disk_entries:
                        self._primary.update(new_disk_entries)
                        self._mat_dirty = True

                self._all_primary_scanned = True
                return

    def _resolve_entries_for_keys(
        self,
        folders: list[str],
        allow_admin_dir_fallback: bool,
        check_mtime: bool,
        collect_scoring_vectors: bool = False,
        query_vector: np.ndarray | None = None,
    ) -> tuple[list[tuple[str, str, dict]], list[dict] | None, np.ndarray | None]:
        """
        Resolves candidate entries for `folders` according to `storage_mode` ("disk"|"dual"|"db"),
        performing all DB and disk I/O outside `self._lock`.
        Returns (resolved_list[(scope, key, entry)], scored_entries, centroid_scores).
        """
        for attempt in range(3):
            with self._lock:
                mode = self.storage_mode
                model_name = self.model_name
                db_loader = self._db_loader
                admin_dir = self.admin_embeddings_dir
                start_version = self._version

                cached_hits: dict[str, tuple[str, dict]] = {}
                disk_stale_checks: list[tuple[str, str, dict]] = []
                missing_keys: list[str] = []

                for k in folders:
                    entry = self._primary.get(k)
                    if entry is not None:
                        if mode == "db" and entry.get("source") != "db":
                            missing_keys.append(k)
                        elif entry.get("source") == "disk" and check_mtime:
                            disk_stale_checks.append((k, "primary", entry))
                        else:
                            cached_hits[k] = ("primary", entry)
                        continue

                    if allow_admin_dir_fallback:
                        adm_entry = self._admin.get(k)
                        if adm_entry is not None:
                            if mode == "db" and adm_entry.get("source") != "db":
                                missing_keys.append(k)
                            elif adm_entry.get("source") == "disk" and check_mtime:
                                disk_stale_checks.append((k, "admin", adm_entry))
                            else:
                                cached_hits[k] = ("admin", adm_entry)
                            continue

                    missing_keys.append(k)

            # Outside lock: perform stale checks (disk-only) and batch DB / disk loads
            stale_to_drop: list[tuple[str, str]] = []
            for k, scope, entry in disk_stale_checks:
                if not self._is_entry_stale(entry):
                    cached_hits[k] = (scope, entry)
                else:
                    stale_to_drop.append((k, scope))
                    missing_keys.append(k)

            loaded_primary: dict[str, dict] = {}
            loaded_admin: dict[str, dict] = {}

            if missing_keys:
                if mode in ("db", "dual") and db_loader is not None:
                    db_primary_payload = db_loader(missing_keys, "primary", model_name)
                    loaded_primary.update(self._build_entries_from_db_payload(db_primary_payload))

                still_missing = [k for k in missing_keys if k not in loaded_primary]
                if mode in ("disk", "dual") and still_missing:
                    for k in still_missing:
                        e = self._load_entry(self.embeddings_dir, k)
                        if e is not None:
                            loaded_primary[k] = e

                still_missing_after_primary = [k for k in missing_keys if k not in loaded_primary]
                if allow_admin_dir_fallback and still_missing_after_primary:
                    if mode in ("db", "dual") and db_loader is not None:
                        db_admin_payload = db_loader(still_missing_after_primary, "admin", model_name)
                        loaded_admin.update(self._build_entries_from_db_payload(db_admin_payload))

                    still_missing_admin = [
                        k for k in still_missing_after_primary if k not in loaded_admin
                    ]
                    if mode in ("disk", "dual") and admin_dir and still_missing_admin:
                        for k in still_missing_admin:
                            e = self._load_entry(admin_dir, k)
                            if e is not None:
                                loaded_admin[k] = e

            with self._lock:
                if (
                    self._version != start_version
                    or self.storage_mode != mode
                    or self.model_name != model_name
                ) and attempt < 2:
                    continue

                version_ok = (
                    self._version == start_version
                    and self.storage_mode == mode
                    and self.model_name == model_name
                )

                if version_ok:
                    for k, scope in stale_to_drop:
                        if scope == "primary" and k not in loaded_primary and k in self._primary:
                            del self._primary[k]
                            self._mat_dirty = True
                        elif scope == "admin" and k not in loaded_admin and k in self._admin:
                            del self._admin[k]

                    for k, e in loaded_primary.items():
                        self._primary[k] = e
                        self._mat_dirty = True
                    for k, e in loaded_admin.items():
                        self._admin[k] = e

                resolved_list: list[tuple[str, str, dict]] = []
                primary_keys: list[str] = []
                extra_entries: list[dict] = []

                for k in folders:
                    if k in loaded_primary:
                        e = self._primary.get(k, loaded_primary[k]) if version_ok else loaded_primary[k]
                        resolved_list.append(("primary", k, e))
                        if version_ok and k in self._primary:
                            primary_keys.append(k)
                        else:
                            extra_entries.append(e)
                    elif k in loaded_admin:
                        e = self._admin.get(k, loaded_admin[k]) if version_ok else loaded_admin[k]
                        resolved_list.append(("admin", k, e))
                        extra_entries.append(e)
                    elif k in cached_hits:
                        scope, e = cached_hits[k]
                        resolved_list.append((scope, k, e))
                        if scope == "primary" and version_ok and k in self._primary:
                            primary_keys.append(k)
                        else:
                            extra_entries.append(e)

                if not collect_scoring_vectors:
                    return resolved_list, None, None

                evaluated = len(primary_keys) + len(extra_entries)
                if evaluated == 0:
                    return resolved_list, [], np.zeros(0, dtype=np.float32)

                if self._mat_dirty and primary_keys:
                    self._rebuild_matrix_locked()

                scored_entries: list[dict] = []
                centroid_scores: list[float] | np.ndarray = []

                if primary_keys:
                    if query_vector is None:
                        for k in primary_keys:
                            scored_entries.append(self._primary[k])
                            centroid_scores.append(0.0)
                    else:
                        idxs = [self._mat_key_to_idx[k] for k in primary_keys]
                        sub_mat = self._mat_centroids[idxs]
                        sims = sub_mat @ query_vector
                        scored_entries = [self._primary[k] for k in primary_keys]
                        centroid_scores = sims

                if extra_entries:
                    extra_sims = (
                        [0.0] * len(extra_entries)
                        if query_vector is None
                        else [float(np.dot(query_vector, e["centroid"])) for e in extra_entries]
                    )
                    if isinstance(centroid_scores, np.ndarray):
                        centroid_scores = np.concatenate(
                            [centroid_scores, np.asarray(extra_sims, dtype=np.float32)]
                        )
                    else:
                        centroid_scores = np.asarray(
                            list(centroid_scores) + extra_sims, dtype=np.float32
                        )
                    scored_entries = list(scored_entries) + extra_entries
                elif not isinstance(centroid_scores, np.ndarray):
                    centroid_scores = np.asarray(centroid_scores, dtype=np.float32)

                return resolved_list, scored_entries, centroid_scores

        return [], [], np.zeros(0, dtype=np.float32)

    def get_user_embeddings(
        self,
        identity_key: str,
        allow_admin_dir_fallback: bool = False,
    ) -> list[np.ndarray] | None:
        """
        Mengembalikan daftar vektor 1-D L2-normalized float32 milik identitas tertentu
        sesuai storage_mode aktif ('db', 'dual', atau 'disk'), atau None jika tidak ditemukan.
        """
        if not identity_key:
            return None
        key = str(identity_key)
        resolved, _, _ = self._resolve_entries_for_keys(
            [key],
            allow_admin_dir_fallback=allow_admin_dir_fallback,
            check_mtime=True,
            collect_scoring_vectors=False,
        )
        if not resolved:
            return None
        _, _, entry = resolved[0]
        return [row.copy() for row in entry["clean_embs"]]

    def _rebuild_matrix_locked(self):
        if not self._primary:
            self._mat_keys = []
            self._mat_entries = []
            self._mat_key_to_idx = {}
            self._mat_centroids = None
            self._mat_dirty = False
            return

        keys = list(self._primary.keys())
        self._mat_keys = keys
        self._mat_entries = [self._primary[k] for k in keys]
        self._mat_key_to_idx = {k: i for i, k in enumerate(keys)}
        self._mat_centroids = np.vstack([e["centroid"] for e in self._mat_entries]).astype(np.float32)
        self._mat_dirty = False

    def memory_stats(self) -> dict:
        with self._lock:
            n_primary = len(self._primary)
            n_admin = len(self._admin)
            bytes_total = 0
            for e in self._primary.values():
                bytes_total += e["centroid"].nbytes + e["clean_embs"].nbytes
            for e in self._admin.values():
                bytes_total += e["centroid"].nbytes + e["clean_embs"].nbytes
            if self._mat_centroids is not None:
                bytes_total += self._mat_centroids.nbytes
            return {
                "primary_entries": n_primary,
                "admin_entries": n_admin,
                "numpy_mb": round(bytes_total / (1024.0 * 1024.0), 2),
                "storage_mode": self.storage_mode,
                "model_name": self.model_name,
            }

    def match_multi_gate(
        self,
        test_embedding,
        candidate_ids=None,
        centroid_threshold: float = 0.78,
        mean_threshold: float = 0.73,
        margin_gap: float = 0.05,
        require_margin: bool = True,
        allow_admin_dir_fallback: bool = False,
    ) -> dict:
        q = _extract_query_vector(test_embedding)

        if candidate_ids is None:
            self._ensure_all_primary_loaded()
            with self._lock:
                if self._mat_dirty:
                    self._rebuild_matrix_locked()

                evaluated = len(self._mat_entries)
                if evaluated == 0:
                    return {
                        "matched": False,
                        "reason": "NO_CANDIDATES",
                        "evaluated": 0,
                        "top1": None,
                        "top2": None,
                        "margin_gap": 0.0,
                    }

                scored_entries = list(self._mat_entries)
                centroid_scores = (
                    np.zeros(evaluated, dtype=np.float32)
                    if q is None
                    else (self._mat_centroids @ q)
                )
        else:
            folders = list(dict.fromkeys(str(cid) for cid in candidate_ids if cid))
            if not folders:
                return {
                    "matched": False,
                    "reason": "NO_CANDIDATES",
                    "evaluated": 0,
                    "top1": None,
                    "top2": None,
                    "margin_gap": 0.0,
                }
            check_mtime = len(folders) <= 50
            _, scored_entries, centroid_scores = self._resolve_entries_for_keys(
                folders,
                allow_admin_dir_fallback=allow_admin_dir_fallback,
                check_mtime=check_mtime,
                collect_scoring_vectors=True,
                query_vector=q,
            )
            evaluated = len(scored_entries)
            if evaluated == 0:
                return {
                    "matched": False,
                    "reason": "NO_CANDIDATES",
                    "evaluated": 0,
                    "top1": None,
                    "top2": None,
                    "margin_gap": 0.0,
                }

        # Hitung mean & max hanya untuk top-K kandidat (di luar lock)
        total = len(scored_entries)
        top_k = min(total, 10)
        if total > top_k:
            top_indices = np.argpartition(centroid_scores, -top_k)[-top_k:]
        else:
            top_indices = np.arange(total)

        top_candidates = []
        for idx in top_indices:
            entry = scored_entries[int(idx)]
            cent_sim = float(centroid_scores[int(idx)])
            if q is None:
                mean_sim = 0.0
                max_sim = 0.0
            else:
                embs_sims = entry["clean_embs"] @ q
                mean_sim = float(np.mean(embs_sims))
                max_sim = float(np.max(embs_sims))
            top_candidates.append(
                {
                    "nip": entry["nip"],
                    "name": entry["name"],
                    "centroid": cent_sim,
                    "mean": mean_sim,
                    "max": max_sim,
                    "sample_count": entry["sample_count"],
                }
            )

        top_candidates.sort(key=lambda r: (r["centroid"], r["mean"]), reverse=True)
        top1 = top_candidates[0]
        top2 = top_candidates[1] if len(top_candidates) >= 2 else None
        actual_gap = (top1["centroid"] - top2["centroid"]) if top2 else 1.0

        effective_mean_thr = 0.0 if top1["sample_count"] <= 1 else mean_threshold
        passed_centroid = top1["centroid"] >= centroid_threshold
        passed_mean = top1["mean"] >= effective_mean_thr
        passed_gap = (not require_margin) or (top2 is None) or (actual_gap >= margin_gap)

        matched = bool(passed_centroid and passed_mean and passed_gap)
        reason = "MATCH"
        if not passed_centroid:
            reason = "BELOW_CENTROID_THRESHOLD"
        elif not passed_mean:
            reason = "BELOW_MEAN_THRESHOLD"
        elif not passed_gap:
            reason = "AMBIGUOUS_MARGIN_GAP"

        return {
            "matched": matched,
            "reason": reason,
            "evaluated": evaluated,
            "top1": top1,
            "top2": top2,
            "margin_gap": actual_gap,
        }


_CACHE_LOCK = threading.Lock()
_GLOBAL_CACHE: EmbeddingCache | None = None


def get_embedding_cache(
    embeddings_dir: str | None = None,
    admin_embeddings_dir: str | None = None,
    min_coherence: float = 0.60,
    storage_mode: str | None = None,
    model_name: str | None = None,
    db_loader=None,
) -> EmbeddingCache:
    """Mengembalikan instance singleton EmbeddingCache."""
    global _GLOBAL_CACHE
    has_config_updates = False
    with _CACHE_LOCK:
        if _GLOBAL_CACHE is None:
            if embeddings_dir is None:
                base = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
                embeddings_dir = os.path.join(base, "samples_embedding")
                admin_embeddings_dir = admin_embeddings_dir or os.path.join(base, "admin_embeddings")
            _GLOBAL_CACHE = EmbeddingCache(
                embeddings_dir=embeddings_dir,
                admin_embeddings_dir=admin_embeddings_dir,
                min_coherence=min_coherence,
                storage_mode=storage_mode if storage_mode is not None else "dual",
                model_name=model_name if model_name is not None else "keras_facenet_512",
                db_loader=db_loader,
            )
        else:
            has_config_updates = any(v is not None for v in (storage_mode, model_name, db_loader))
        cache = _GLOBAL_CACHE
    if has_config_updates:
        cache.configure(storage_mode=storage_mode, model_name=model_name, db_loader=db_loader)
    return cache


def invalidate_embedding_cache(nip: str | None = None):
    """Menginvalidasi cache global untuk NIP tertentu (aman dipanggil sebelum cache dibuat)."""
    with _CACHE_LOCK:
        cache = _GLOBAL_CACHE
    if cache is not None:
        cache.invalidate(nip)
