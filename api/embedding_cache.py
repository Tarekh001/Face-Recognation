"""
Thread-safe In-Memory Embedding Cache untuk Pencocokan Wajah Multi-Gate.
Menjaga paritas matematis 100% dengan `score_face_identity` di `api/facenet_utils.py`
serta mendukung invalidasi otomatis dan matrix dot-product NumPy.
"""

import os
import pickle
import threading
import numpy as np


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

    def __init__(self, embeddings_dir: str, admin_embeddings_dir: str | None = None, min_coherence: float = 0.60):
        self.embeddings_dir = embeddings_dir
        self.admin_embeddings_dir = admin_embeddings_dir
        self.min_coherence = float(min_coherence)
        self._lock = threading.RLock()

        self._primary: dict[str, dict] = {}
        self._admin: dict[str, dict] = {}
        self._all_primary_scanned = False

        self._mat_dirty = True
        self._mat_keys: list[str] = []
        self._mat_entries: list[dict] = []
        self._mat_key_to_idx: dict[str, int] = {}
        self._mat_centroids: np.ndarray | None = None

    def invalidate(self, nip: str | None = None):
        """Menghapus cache entri tertentu (atau seluruh cache jika nip=None)."""
        with self._lock:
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

        if not known_embeddings:
            return None

        if isinstance(known_embeddings, np.ndarray) and known_embeddings.ndim == 1:
            raw_list = [known_embeddings]
        else:
            raw_list = list(known_embeddings)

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

        cand_nip, cand_name = _read_txt_metadata(txt_path, folder_name)
        return {
            "nip": cand_nip,
            "name": cand_name,
            "centroid": centroid,
            "clean_embs": clean_mat,
            "sample_count": sample_count,
            "pkl_path": pkl_path,
            "txt_path": txt_path,
            "pkl_mtime": pkl_mtime,
            "txt_mtime": txt_mtime,
        }

    @staticmethod
    def _is_entry_stale(entry: dict) -> bool:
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

    def _get_entry(self, folder_name: str, allow_admin_dir_fallback: bool, check_mtime: bool) -> tuple[str, dict] | None:
        entry = self._primary.get(folder_name)
        if entry is not None:
            if check_mtime and self._is_entry_stale(entry):
                reloaded = self._load_entry(self.embeddings_dir, folder_name)
                if reloaded is not None:
                    self._primary[folder_name] = reloaded
                    self._mat_dirty = True
                    return ("primary", reloaded)
                del self._primary[folder_name]
                self._mat_dirty = True
            else:
                return ("primary", entry)
        else:
            loaded = self._load_entry(self.embeddings_dir, folder_name)
            if loaded is not None:
                self._primary[folder_name] = loaded
                self._mat_dirty = True
                return ("primary", loaded)

        if allow_admin_dir_fallback and self.admin_embeddings_dir:
            adm_entry = self._admin.get(folder_name)
            if adm_entry is not None:
                if check_mtime and self._is_entry_stale(adm_entry):
                    reloaded = self._load_entry(self.admin_embeddings_dir, folder_name)
                    if reloaded is not None:
                        self._admin[folder_name] = reloaded
                        return ("admin", reloaded)
                    del self._admin[folder_name]
                    return None
                return ("admin", adm_entry)
            loaded_adm = self._load_entry(self.admin_embeddings_dir, folder_name)
            if loaded_adm is not None:
                self._admin[folder_name] = loaded_adm
                return ("admin", loaded_adm)

        return None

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

        with self._lock:
            if candidate_ids is None:
                if not self._all_primary_scanned:
                    if os.path.isdir(self.embeddings_dir):
                        disk_folders = {
                            entry.name
                            for entry in os.scandir(self.embeddings_dir)
                            if entry.is_dir()
                        }
                    else:
                        disk_folders = set()

                    stale_keys = [k for k in self._primary if k not in disk_folders]
                    for k in stale_keys:
                        del self._primary[k]
                        self._mat_dirty = True

                    for fname in disk_folders:
                        if fname not in self._primary:
                            loaded = self._load_entry(self.embeddings_dir, fname)
                            if loaded is not None:
                                self._primary[fname] = loaded
                                self._mat_dirty = True

                    self._all_primary_scanned = True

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

                scored_entries = self._mat_entries
                centroid_scores = (
                    np.zeros(evaluated, dtype=np.float32)
                    if q is None
                    else (self._mat_centroids @ q)
                )
            else:
                folders = list(dict.fromkeys(str(cid) for cid in candidate_ids if cid))
                check_mtime = len(folders) <= 50

                primary_keys: list[str] = []
                extra_entries: list[dict] = []

                for folder_name in folders:
                    res = self._get_entry(
                        folder_name,
                        allow_admin_dir_fallback=allow_admin_dir_fallback,
                        check_mtime=check_mtime,
                    )
                    if res is None:
                        continue
                    kind, entry = res
                    if kind == "primary":
                        primary_keys.append(folder_name)
                    else:
                        extra_entries.append(entry)

                evaluated = len(primary_keys) + len(extra_entries)
                if evaluated == 0:
                    return {
                        "matched": False,
                        "reason": "NO_CANDIDATES",
                        "evaluated": 0,
                        "top1": None,
                        "top2": None,
                        "margin_gap": 0.0,
                    }

                if self._mat_dirty and primary_keys:
                    self._rebuild_matrix_locked()

                scored_entries = []
                centroid_scores = []

                if primary_keys:
                    if q is None:
                        for k in primary_keys:
                            scored_entries.append(self._primary[k])
                            centroid_scores.append(0.0)
                    else:
                        idxs = [self._mat_key_to_idx[k] for k in primary_keys]
                        sub_mat = self._mat_centroids[idxs]
                        sims = sub_mat @ q
                        scored_entries = [self._primary[k] for k in primary_keys]
                        centroid_scores = sims

                if extra_entries:
                    extra_sims = (
                        [0.0] * len(extra_entries)
                        if q is None
                        else [float(np.dot(q, e["centroid"])) for e in extra_entries]
                    )
                    if isinstance(centroid_scores, np.ndarray):
                        centroid_scores = np.concatenate(
                            [centroid_scores, np.asarray(extra_sims, dtype=np.float32)]
                        )
                    else:
                        centroid_scores = np.asarray(list(centroid_scores) + extra_sims, dtype=np.float32)
                    scored_entries = list(scored_entries) + extra_entries
                elif not isinstance(centroid_scores, np.ndarray):
                    centroid_scores = np.asarray(centroid_scores, dtype=np.float32)

        # Hitung mean & max hanya untuk top-K kandidat (di luar atau tetap ringan)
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
) -> EmbeddingCache:
    """Mengembalikan instance singleton EmbeddingCache."""
    global _GLOBAL_CACHE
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
            )
        return _GLOBAL_CACHE


def invalidate_embedding_cache(nip: str | None = None):
    """Menginvalidasi cache global untuk NIP tertentu (aman dipanggil sebelum cache dibuat)."""
    with _CACHE_LOCK:
        cache = _GLOBAL_CACHE
    if cache is not None:
        cache.invalidate(nip)
