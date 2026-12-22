"""
Migrasi Vektor Embedding Wajah (.pkl/.txt) ke Tabel PostgreSQL `face_embeddings`.

Menggunakan psycopg2 + numpy ONLY (tanpa TensorFlow/PyTorch/Flask) agar aman
dijalankan pada lingkungan Windows maupun server produksi.

Penggunaan:
    python scripts/migrate_embeddings_to_db.py --dry-run   # Default: simulasi & validasi tanpa menulis ke DB
    python scripts/migrate_embeddings_to_db.py --apply     # Buat tabel/index (idempoten) & batch-upsert ke DB
    python scripts/migrate_embeddings_to_db.py --verify    # Verifikasi 100% paritas pose vector & L2 centroid DB vs disk
"""

from __future__ import annotations

import argparse
import os
import pickle
import sys
from pathlib import Path
from typing import Any

import numpy as np
import psycopg2
from psycopg2.extras import execute_values

BASE_DIR = Path(__file__).resolve().parent.parent
DEFAULT_PRIMARY_DIR = BASE_DIR / "samples_embedding"
DEFAULT_ADMIN_DIR = BASE_DIR / "admin_embeddings"
DEFAULT_SAMPLES_DIR = BASE_DIR / "samples"

DDL_STATEMENTS = """
CREATE TABLE IF NOT EXISTS face_embeddings (
    id SERIAL PRIMARY KEY,
    identity_key VARCHAR(50) NOT NULL,
    display_name VARCHAR(150),
    user_id INTEGER REFERENCES users_asn(user_id) ON DELETE CASCADE,
    non_asn_id INTEGER REFERENCES users_non_asn(non_asn_id) ON DELETE CASCADE,
    source_scope VARCHAR(20) NOT NULL DEFAULT 'primary',
    pose_index INTEGER NOT NULL DEFAULT 0,
    embedding_bytes BYTEA NOT NULL,
    embedding_dim INTEGER NOT NULL DEFAULT 512,
    model_name VARCHAR(64) NOT NULL DEFAULT 'keras_facenet_512',
    source_type VARCHAR(40) NOT NULL DEFAULT 'register',
    photo_path VARCHAR(500),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_face_emb_identity_scope_model_pose UNIQUE (identity_key, source_scope, model_name, pose_index)
);
CREATE INDEX IF NOT EXISTS idx_face_emb_lookup ON face_embeddings (source_scope, is_active, model_name, identity_key);
CREATE INDEX IF NOT EXISTS idx_face_emb_identity_key ON face_embeddings (identity_key);
CREATE INDEX IF NOT EXISTS idx_face_emb_user_id ON face_embeddings (user_id);
CREATE INDEX IF NOT EXISTS idx_face_emb_non_asn_id ON face_embeddings (non_asn_id);
"""

UPSERT_SQL = """
INSERT INTO face_embeddings (
    identity_key,
    display_name,
    user_id,
    non_asn_id,
    source_scope,
    pose_index,
    embedding_bytes,
    embedding_dim,
    model_name,
    source_type,
    photo_path,
    is_active
) VALUES %s
ON CONFLICT (identity_key, source_scope, model_name, pose_index)
DO UPDATE SET
    display_name = EXCLUDED.display_name,
    user_id = EXCLUDED.user_id,
    non_asn_id = EXCLUDED.non_asn_id,
    embedding_bytes = EXCLUDED.embedding_bytes,
    embedding_dim = EXCLUDED.embedding_dim,
    source_type = EXCLUDED.source_type,
    photo_path = EXCLUDED.photo_path,
    is_active = TRUE,
    updated_at = CURRENT_TIMESTAMP
"""


def load_env_file(env_path: Path) -> None:
    """Memuat variabel .env tanpa menimpa environment yang sudah diset."""
    if not env_path.exists():
        return
    for raw in env_path.read_text(encoding="utf-8").splitlines():
        line = raw.strip()
        if line and not line.startswith("#") and "=" in line:
            k, v = line.split("=", 1)
            os.environ.setdefault(k.strip(), v.strip())


def get_db_connection():
    """Membuka koneksi psycopg2 ke PostgreSQL berdasarkan .env / defaults."""
    return psycopg2.connect(
        host=os.environ.get("DB_HOST", "localhost"),
        port=int(os.environ.get("DB_PORT", "5434")),
        dbname=os.environ.get("DB_NAME", "db_face_recognation_v3.0"),
        user=os.environ.get("DB_USER", "postgres"),
        password=os.environ.get("DB_PASSWORD", "apalah123"),
    )


def parse_txt_name(txt_path: Path) -> str | None:
    """Membaca nama dari file metadata [NIP, Nama] secara aman."""
    if not txt_path.is_file():
        return None
    try:
        line = txt_path.read_text(encoding="utf-8", errors="replace").splitlines()[0].strip()
    except (IndexError, OSError):
        return None
    line = line.strip("[]")
    if "," not in line:
        return None
    _, name_part = line.split(",", 1)
    cleaned = name_part.strip()
    return cleaned if cleaned else None


def normalize_embedding(raw_vec: Any) -> np.ndarray | None:
    """Validasi vektor 512-d, finite, norm > 1e-9, lalu L2-normalisasi float32."""
    if raw_vec is None:
        return None
    arr = np.asarray(raw_vec, dtype=np.float32)
    if arr.shape != (512,):
        return None
    if not np.all(np.isfinite(arr)):
        return None
    norm = float(np.linalg.norm(arr))
    if norm <= 1e-9:
        return None
    return (arr / norm).astype(np.float32)


def compute_l2_centroid(vectors: list[np.ndarray]) -> np.ndarray | None:
    """Menghitung centroid rata-rata lalu L2-normalisasi float32."""
    if not vectors:
        return None
    mat = np.vstack(vectors).astype(np.float32)
    centroid = np.mean(mat, axis=0, dtype=np.float32)
    norm = float(np.linalg.norm(centroid))
    if norm <= 1e-9:
        return None
    return (centroid / norm).astype(np.float32)


def load_disk_pkl(pkl_path: Path) -> list[np.ndarray]:
    """Memuat seluruh pose vektor valid (512-d L2-normalized float32) dari file .pkl."""
    with pkl_path.open("rb") as f:
        obj = pickle.load(f)
    if obj is None:
        return []
    if isinstance(obj, np.ndarray) and obj.ndim == 1:
        raw_list = [obj]
    else:
        raw_list = list(obj)

    vectors: list[np.ndarray] = []
    for item in raw_list:
        normed = normalize_embedding(item)
        if normed is not None:
            vectors.append(normed)
    return vectors


def fetch_db_identity_maps(conn) -> tuple[dict[str, tuple[int, str]], dict[str, tuple[int, str]], dict[str, str]]:
    """Mengambil peta identity -> (id, nama) dari users_asn, users_non_asn, dan data_pegawai."""
    asn_map: dict[str, tuple[int, str]] = {}
    non_asn_map: dict[str, tuple[int, str]] = {}
    pegawai_map: dict[str, str] = {}

    with conn.cursor() as cur:
        cur.execute("SELECT nip, user_id, nama_lengkap FROM users_asn")
        for nip, uid, nama in cur.fetchall():
            if nip:
                asn_map[str(nip).strip()] = (int(uid), (nama or "").strip())

        cur.execute("SELECT nik, non_asn_id, nama_lengkap FROM users_non_asn")
        for nik, naid, nama in cur.fetchall():
            if nik:
                non_asn_map[str(nik).strip()] = (int(naid), (nama or "").strip())

        cur.execute("SELECT nip, nama_lengkap FROM data_pegawai")
        for nip, nama in cur.fetchall():
            if nip:
                pegawai_map[str(nip).strip()] = (nama or "").strip()

    return asn_map, non_asn_map, pegawai_map


def scan_disk_embeddings(
    primary_dir: Path,
    admin_dir: Path,
    samples_dir: Path,
    model_name: str,
    asn_map: dict[str, tuple[int, str]],
    non_asn_map: dict[str, tuple[int, str]],
    pegawai_map: dict[str, str],
) -> tuple[list[tuple], dict[str, Any]]:
    """Memindai folder samples_embedding dan admin_embeddings menjadi baris siap upsert & ringkasan."""
    rows: list[tuple] = []
    stats: dict[str, Any] = {
        "scopes": {},
        "total_identities": 0,
        "total_vectors": 0,
        "linked_asn": 0,
        "linked_non_asn": 0,
        "pegawai_only_unlinked": 0,
        "orphan_unlinked": 0,
        "with_photo_path": 0,
        "skipped_dirs": [],
        "invalid_vectors": 0,
    }

    scopes = [
        ("primary", primary_dir),
        ("admin", admin_dir),
    ]

    for source_scope, base_dir in scopes:
        scope_identities = 0
        scope_vectors = 0
        if not base_dir.is_dir():
            stats["scopes"][source_scope] = {"identities": 0, "vectors": 0}
            continue

        for entry_name in sorted(os.listdir(base_dir)):
            if entry_name.startswith("."):
                continue
            folder_path = base_dir / entry_name
            if not folder_path.is_dir():
                continue

            identity_key = entry_name.strip()
            pkl_path = folder_path / f"{identity_key}.pkl"
            txt_path = folder_path / f"{identity_key}.txt"

            if not pkl_path.is_file():
                stats["skipped_dirs"].append((source_scope, identity_key, "missing_pkl"))
                continue

            try:
                with pkl_path.open("rb") as f:
                    raw_obj = pickle.load(f)
            except Exception as exc:
                stats["skipped_dirs"].append((source_scope, identity_key, f"pickle_error: {exc}"))
                continue

            raw_list = [raw_obj] if isinstance(raw_obj, np.ndarray) and raw_obj.ndim == 1 else list(raw_obj or [])
            valid_vectors: list[np.ndarray] = []
            for raw_vec in raw_list:
                normed = normalize_embedding(raw_vec)
                if normed is None:
                    stats["invalid_vectors"] += 1
                else:
                    valid_vectors.append(normed)

            if not valid_vectors:
                stats["skipped_dirs"].append((source_scope, identity_key, "no_valid_512d_vectors"))
                continue

            asn_info = asn_map.get(identity_key)
            non_asn_info = non_asn_map.get(identity_key)
            user_id = asn_info[0] if asn_info else None
            non_asn_id = non_asn_info[0] if (non_asn_info and user_id is None) else None

            if user_id is not None:
                stats["linked_asn"] += 1
            elif non_asn_id is not None:
                stats["linked_non_asn"] += 1
            elif identity_key in pegawai_map:
                stats["pegawai_only_unlinked"] += 1
            else:
                stats["orphan_unlinked"] += 1

            txt_name = parse_txt_name(txt_path)
            db_fallback_name = (
                (asn_info[1] if asn_info else "")
                or (non_asn_info[1] if non_asn_info else "")
                or pegawai_map.get(identity_key, "")
            )
            display_name = (txt_name or db_fallback_name or identity_key)[:150]

            scope_identities += 1
            for pose_idx, vec in enumerate(valid_vectors):
                vec_bytes = vec.tobytes()
                if len(vec_bytes) != 2048:
                    raise ValueError(f"Ukuran byte tidak valid untuk {identity_key} pose {pose_idx}: {len(vec_bytes)}")

                rel_photo = samples_dir / identity_key / f"{pose_idx}.jpg"
                photo_path = f"samples/{identity_key}/{pose_idx}.jpg" if rel_photo.is_file() else None
                if photo_path is not None:
                    stats["with_photo_path"] += 1

                rows.append((
                    identity_key,
                    display_name,
                    user_id,
                    non_asn_id,
                    source_scope,
                    pose_idx,
                    psycopg2.Binary(vec_bytes),
                    512,
                    model_name,
                    "migrated_pkl",
                    photo_path,
                    True,
                ))
                scope_vectors += 1

        stats["scopes"][source_scope] = {"identities": scope_identities, "vectors": scope_vectors}
        stats["total_identities"] += scope_identities
        stats["total_vectors"] += scope_vectors

    return rows, stats


def run_dry_run(stats: dict[str, Any]) -> int:
    """Menampilkan hasil simulasi tanpa memodifikasi database."""
    print("=== DRY-RUN MIGRASI FACE EMBEDDINGS ===")
    for scope, info in stats["scopes"].items():
        print(f"  - Scope '{scope}': {info['identities']} identitas, {info['vectors']} pose vektor")
    print(f"Total identitas valid    : {stats['total_identities']}")
    print(f"Total baris pose (rows)  : {stats['total_vectors']}")
    print(f"Link users_asn (user_id) : {stats['linked_asn']}")
    print(f"Link users_non_asn       : {stats['linked_non_asn']}")
    print(f"Data pegawai only (null) : {stats['pegawai_only_unlinked']}")
    print(f"Legacy/orphan (null)     : {stats['orphan_unlinked']}")
    print(f"Baris dengan photo_path  : {stats['with_photo_path']}")
    print(f"Vektor invalid dilewati  : {stats['invalid_vectors']}")
    print(f"Folder dilewati          : {len(stats['skipped_dirs'])}")
    if stats["skipped_dirs"]:
        for item in stats["skipped_dirs"][:10]:
            print(f"    * {item}")
    return 0


def run_apply(conn, rows: list[tuple], stats: dict[str, Any], batch_size: int = 1000) -> int:
    """Membuat tabel/index secara idempoten dan melakukan batch upsert ke PostgreSQL."""
    with conn:
        with conn.cursor() as cur:
            cur.execute(DDL_STATEMENTS)
            for start in range(0, len(rows), batch_size):
                batch = rows[start:start + batch_size]
                execute_values(cur, UPSERT_SQL, batch, page_size=batch_size)

    with conn.cursor() as cur:
        cur.execute("SELECT source_scope, COUNT(DISTINCT identity_key), COUNT(*) FROM face_embeddings WHERE is_active = TRUE GROUP BY source_scope ORDER BY source_scope")
        db_summary = cur.fetchall()

    print("=== APPLY MIGRASI FACE EMBEDDINGS SELESAI ===")
    print(f"Total baris di-upsert    : {len(rows)} ({stats['total_identities']} identitas)")
    for scope, id_cnt, row_cnt in db_summary:
        print(f"  - DB active '{scope}': {id_cnt} identitas, {row_cnt} baris")
    return 0


def run_verify(conn, primary_dir: Path, admin_dir: Path, model_name: str) -> int:
    """Memverifikasi 100% pose vector & L2 centroid di PostgreSQL vs file .pkl di disk."""
    disk_map: dict[tuple[str, str], list[np.ndarray]] = {}
    for source_scope, base_dir in [("primary", primary_dir), ("admin", admin_dir)]:
        if not base_dir.is_dir():
            continue
        for entry_name in sorted(os.listdir(base_dir)):
            if entry_name.startswith("."):
                continue
            folder_path = base_dir / entry_name
            if not folder_path.is_dir():
                continue
            pkl_path = folder_path / f"{entry_name}.pkl"
            if not pkl_path.is_file():
                continue
            vecs = load_disk_pkl(pkl_path)
            if vecs:
                disk_map[(source_scope, entry_name.strip())] = vecs

    db_map: dict[tuple[str, str], list[tuple[int, np.ndarray]]] = {}
    bad_byte_rows = 0
    with conn.cursor() as cur:
        cur.execute(
            """
            SELECT source_scope, identity_key, pose_index, embedding_bytes, embedding_dim
            FROM face_embeddings
            WHERE is_active = TRUE AND model_name = %s
            ORDER BY source_scope ASC, identity_key ASC, pose_index ASC, id ASC
            """,
            (model_name,),
        )
        for scope, identity_key, pose_idx, raw_bytes, emb_dim in cur.fetchall():
            buf = bytes(raw_bytes)
            if emb_dim != 512 or len(buf) != 2048:
                bad_byte_rows += 1
                continue
            vec = np.frombuffer(buf, dtype=np.float32).copy()
            db_map.setdefault((scope, identity_key), []).append((int(pose_idx), vec))

    missing_in_db = 0
    pose_count_mismatch = 0
    pose_vector_mismatch = 0
    centroid_mismatch = 0
    verified_identities = 0
    verified_poses = 0

    for key, disk_vecs in disk_map.items():
        db_entries = db_map.get(key)
        if not db_entries:
            missing_in_db += 1
            continue
        db_vecs = [vec for _, vec in sorted(db_entries, key=lambda x: x[0])]
        if len(db_vecs) != len(disk_vecs):
            pose_count_mismatch += 1
            continue

        all_poses_ok = True
        for d_vec, p_vec in zip(disk_vecs, db_vecs):
            if not np.allclose(d_vec, p_vec, atol=1e-6):
                pose_vector_mismatch += 1
                all_poses_ok = False
                break
        if not all_poses_ok:
            continue

        disk_centroid = compute_l2_centroid(disk_vecs)
        db_centroid = compute_l2_centroid(db_vecs)
        if disk_centroid is None or db_centroid is None or not np.allclose(disk_centroid, db_centroid, atol=1e-6):
            centroid_mismatch += 1
            continue

        verified_identities += 1
        verified_poses += len(db_vecs)

    extra_in_db = len(set(db_map.keys()) - set(disk_map.keys()))

    print("=== VERIFY FACE EMBEDDINGS DB VS DISK ===")
    print(f"Identitas disk           : {len(disk_map)}")
    print(f"Identitas DB (aktif)     : {len(db_map)}")
    print(f"Identitas terverifikasi  : {verified_identities}")
    print(f"Pose terverifikasi       : {verified_poses}")
    print(f"Bad byte rows            : {bad_byte_rows}")
    print(f"Missing in DB            : {missing_in_db}")
    print(f"Pose count mismatch      : {pose_count_mismatch}")
    print(f"Pose vector mismatch     : {pose_vector_mismatch}")
    print(f"Centroid mismatch        : {centroid_mismatch}")
    print(f"Extra active keys in DB  : {extra_in_db}")

    has_error = any([
        bad_byte_rows,
        missing_in_db,
        pose_count_mismatch,
        pose_vector_mismatch,
        centroid_mismatch,
        verified_identities != len(disk_map),
    ])
    return 1 if has_error else 0


def main() -> int:
    load_env_file(BASE_DIR / ".env")
    model_name = os.environ.get("EMBEDDING_MODEL_NAME", "keras_facenet_512").strip() or "keras_facenet_512"

    parser = argparse.ArgumentParser(description="Migrasi vektor embedding wajah dari disk (.pkl) ke PostgreSQL.")
    mode_group = parser.add_mutually_exclusive_group()
    mode_group.add_argument("--dry-run", action="store_true", help="Simulasi & validasi tanpa menulis ke database (default)")
    mode_group.add_argument("--apply", action="store_true", help="Buat tabel/index idempoten & upsert embedding ke PostgreSQL")
    mode_group.add_argument("--verify", action="store_true", help="Verifikasi seluruh pose vector & L2 centroid DB vs disk")
    args = parser.parse_args()

    conn = get_db_connection()
    try:
        if args.verify:
            return run_verify(conn, DEFAULT_PRIMARY_DIR, DEFAULT_ADMIN_DIR, model_name)

        asn_map, non_asn_map, pegawai_map = fetch_db_identity_maps(conn)
        rows, stats = scan_disk_embeddings(
            DEFAULT_PRIMARY_DIR,
            DEFAULT_ADMIN_DIR,
            DEFAULT_SAMPLES_DIR,
            model_name,
            asn_map,
            non_asn_map,
            pegawai_map,
        )
        if args.apply:
            return run_apply(conn, rows, stats)
        return run_dry_run(stats)
    finally:
        conn.close()


if __name__ == "__main__":
    sys.exit(main())
