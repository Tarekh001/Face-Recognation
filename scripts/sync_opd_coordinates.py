"""
Sinkronisasi Koordinat (latitude, longitude) & radius_meter Master OPD
dari Backup/opds_261209204400.csv ke public.master_opd.

Aturan baku:
1. Cocokkan secara ketat melalui kode_opd = kdunker (15 digit), hanya pada baris
   CSV aktif (deleted_at kosong / \\N).
2. Validasi batas wilayah Kabupaten Tangerang (-6.6 <= lat <= -5.8 dan
   106.1 <= lon <= 107.0) agar koordinat placeholder (-6.0, 106.0) atau rusak
   otomatis dilewati (tetap NULL).
3. Idempoten & aman: secara default hanya mengisi baris master_opd yang koordinatnya
   masih NULL (melindungi koordinat yang sudah diset manual admin via Web),
   kecuali dijalankan dengan flag --overwrite.
4. Menyinkronkan latitude, longitude, dan radius_meter sesuai nilai radius di CSV.

Penggunaan:
  python scripts/sync_opd_coordinates.py --dry-run
  python scripts/sync_opd_coordinates.py --apply
  python scripts/sync_opd_coordinates.py --apply --overwrite
"""

from __future__ import annotations

import argparse
import csv
import os
import sys
from collections import Counter
from pathlib import Path

import psycopg2
from psycopg2.extras import execute_batch


if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8")

ROOT_DIR = Path(__file__).resolve().parent.parent
DEFAULT_CSV = ROOT_DIR / "Backup" / "opds_261209204400.csv"

# Batas geografis wajar Kabupaten Tangerang
LAT_MIN, LAT_MAX = -6.6, -5.8
LON_MIN, LON_MAX = 106.1, 107.0


def load_env(env_path: Path) -> None:
    if not env_path.is_file():
        return
    for raw in env_path.read_text(encoding="utf-8").splitlines():
        line = raw.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        k, v = line.split("=", 1)
        os.environ.setdefault(k.strip(), v.strip().strip('"').strip("'"))


def get_db_conn():
    load_env(ROOT_DIR / ".env")
    return psycopg2.connect(
        host=os.environ.get("DB_HOST", "localhost"),
        port=int(os.environ.get("DB_PORT", "5432")),
        dbname=os.environ.get("DB_NAME", "db_face_recognation_v3.0"),
        user=os.environ.get("DB_USER", "postgres"),
        password=os.environ.get("DB_PASSWORD", ""),
    )


def _is_null(val: str | None) -> bool:
    return val is None or val.strip() in ("", r"\N", "NULL", "null")


def _parse_float(val: str | None) -> float | None:
    if _is_null(val):
        return None
    try:
        return float(val.strip().replace(",", "."))
    except Exception:
        return None


def _is_valid_tangerang_coord(lat: float | None, lon: float | None) -> bool:
    if lat is None or lon is None:
        return False
    if lat == 0.0 or lon == 0.0:
        return False
    return (LAT_MIN <= lat <= LAT_MAX) and (LON_MIN <= lon <= LON_MAX)


def load_csv_coordinates(csv_path: Path) -> dict[str, dict]:
    by_kd: dict[str, dict] = {}
    with csv_path.open("r", encoding="utf-8-sig", newline="") as fh:
        for row in csv.DictReader(fh):
            if not _is_null(row.get("deleted_at")):
                continue
            kd = (row.get("kdunker") or "").strip()
            if not kd:
                continue
            lat = _parse_float(row.get("latitude"))
            lon = _parse_float(row.get("longitude"))
            rad_raw = _parse_float(row.get("radius"))
            rad_int = max(10, int(round(rad_raw))) if rad_raw is not None and rad_raw > 0 else None
            valid = _is_valid_tangerang_coord(lat, lon)

            candidate = {
                "kdunker": kd,
                "nama_opd": (row.get("nama_opd") or "").strip(),
                "latitude": lat,
                "longitude": lon,
                "radius_meter": rad_int,
                "valid": valid,
                "updated_at": (row.get("updated_at") or "").strip(),
            }
            prev = by_kd.get(kd)
            if prev is None or (candidate["valid"], candidate["updated_at"]) > (prev["valid"], prev["updated_at"]):
                by_kd[kd] = candidate
    return by_kd


def main() -> int:
    parser = argparse.ArgumentParser(description="Sinkronisasi koordinat & radius_meter master_opd dari CSV")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--dry-run", action="store_true", help="Simulasi tanpa mengubah database (default)")
    mode.add_argument("--apply", action="store_true", help="Terapkan perubahan ke database PostgreSQL")
    parser.add_argument(
        "--overwrite",
        action="store_true",
        help="Timpa juga OPD yang sudah memiliki koordinat sebelumnya (default: hanya isi yang NULL)",
    )
    parser.add_argument("--csv", type=Path, default=DEFAULT_CSV)
    args = parser.parse_args()

    apply_mode = bool(args.apply)
    csv_path: Path = args.csv
    if not csv_path.is_file():
        print(f"[ERROR] File CSV tidak ditemukan: {csv_path}", file=sys.stderr)
        return 2

    print("=" * 72)
    print(f"MODE      : {'APPLY (PERMANEN)' if apply_mode else 'DRY-RUN (SIMULASI AMAN)'}")
    print(f"OVERWRITE : {args.overwrite}")
    print(f"CSV FILE  : {csv_path}")
    print("=" * 72)

    csv_map = load_csv_coordinates(csv_path)
    print(f"Total kdunker unik aktif di CSV: {len(csv_map):,}")

    conn = get_db_conn()
    try:
        with conn.cursor() as cur:
            cur.execute(
                """
                SELECT id, nama_opd, kode_opd, kategori_unit, latitude, longitude, radius_meter
                FROM public.master_opd
                ORDER BY id
                """
            )
            opds = cur.fetchall()

            updates: list[tuple] = []
            updated_by_kat: Counter[str] = Counter()
            skipped_existing = 0
            skipped_bad_coord: list[tuple] = []
            unmatched: list[tuple] = []

            for oid, nama, kode, kat, cur_lat, cur_lon, cur_rad in opds:
                k = (kode or "").strip()
                item = csv_map.get(k) if k else None
                if item is None:
                    unmatched.append((oid, kat, k, nama))
                    continue

                if not item["valid"]:
                    skipped_bad_coord.append((oid, kat, k, nama, item["latitude"], item["longitude"]))
                    continue

                has_existing_coord = cur_lat is not None and cur_lon is not None
                if has_existing_coord and not args.overwrite:
                    skipped_existing += 1
                    continue

                new_rad = item["radius_meter"] if item["radius_meter"] is not None else (cur_rad or 100)
                updates.append((item["latitude"], item["longitude"], new_rad, oid))
                updated_by_kat[kat] += 1

            print(f"\nRingkasan terhadap public.master_opd ({len(opds):,} baris):")
            print(f"  - Akan di-update (koordinat valid + radius) : {len(updates):,}")
            for kat, cnt in sorted(updated_by_kat.items()):
                print(f"      * {kat:10s}: {cnt:,}")
            print(f"  - Sudah punya koordinat (DILINDUNGI/skip)   : {skipped_existing:,}")
            print(f"  - Dilewati (koordinat placeholder/di luar)  : {len(skipped_bad_coord):,}")
            for row in skipped_bad_coord:
                print(f"      * [id={row[0]}] {row[3]} ({row[2]}) -> ({row[4]}, {row[5]})")
            print(f"  - Tidak ditemukan di CSV                    : {len(unmatched):,}")
            for row in unmatched:
                print(f"      * [id={row[0]}] {row[3]} ({row[2]})")

            if apply_mode:
                if updates:
                    execute_batch(
                        cur,
                        """
                        UPDATE public.master_opd
                        SET latitude = %s,
                            longitude = %s,
                            radius_meter = %s
                        WHERE id = %s
                        """,
                        updates,
                        page_size=250,
                    )
                conn.commit()
                print(f"\n[APPLY] Berhasil memperbarui {len(updates):,} baris public.master_opd!")
            else:
                conn.rollback()
                print("\n[DRY-RUN] Selesai tanpa mengubah database.")
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
