"""
Sinkronisasi Master OPD (OPD Induk, RSUD, Puskesmas, Sekolah) dari ref_unkerja.xlsx
dan pemetaan OPD pegawai SPOT (data_pegawai) dari backup/face-recognation_ardi_v3.sql.

Aturan baku:
1. Idempoten dan menjaga ID master_opd yang sudah ada (mis. Diskominfo id=1, Dinas Sosial id=3).
2. Membiarkan koordinat (latitude, longitude) awal tetap NULL dengan default radius_meter = 100.
3. Hanya memperbarui kolom OPD pada pegawai yang SUDAH terdaftar di data_pegawai SPOT.

Penggunaan:
  python scripts/sync_opd_and_pegawai.py --dry-run
  python scripts/sync_opd_and_pegawai.py --apply
"""

import argparse
import os
import struct
import zipfile
import zlib
import xml.etree.ElementTree as ET
from collections import Counter
from pathlib import Path

import psycopg2
from psycopg2.extras import execute_batch


ROOT_DIR = Path(__file__).resolve().parent.parent
DEFAULT_XLSX = ROOT_DIR / "backup" / "ref_unkerja.xlsx"
DEFAULT_SQL = ROOT_DIR / "backup" / "face-recognation_ardi_v3.sql"

SCHOOL_SUBPREFIXES = ("031010", "031020", "031030", "031040")
RSUD_PREFIXES = ("031180", "031181", "031182", "031183")
LEGACY_SETDA_PREFIXES = ("0305", "0306", "0307")
LEGACY_UNKER_FIXES = {
    "03060900000000": "031609000000000",  # Typo panjang 14-digit UPTD Perhubungan
}


def load_env(env_path: Path):
    if not env_path.exists():
        return
    for raw in env_path.read_text(encoding="utf-8").splitlines():
        line = raw.strip()
        if line and not line.startswith("#") and "=" in line:
            k, v = line.split("=", 1)
            os.environ.setdefault(k.strip(), v.strip())


def get_db_conn():
    load_env(ROOT_DIR / ".env")
    return psycopg2.connect(
        host=os.environ.get("DB_HOST", "localhost"),
        port=os.environ.get("DB_PORT", "5434"),
        dbname=os.environ.get("DB_NAME", "db_face_recognation_v3.0"),
        user=os.environ.get("DB_USER", "postgres"),
        password=os.environ.get("DB_PASSWORD", "apalah123"),
    )


def parse_xlsx_units(xlsx_path: Path):
    """Membaca ref_unkerja.xlsx menggunakan stdlib XML parser (mendukung inlineStr dan sharedStrings)."""
    ns = {"s": "http://schemas.openxmlformats.org/spreadsheetml/2006/main"}
    with zipfile.ZipFile(xlsx_path) as z:
        shared = []
        if "xl/sharedStrings.xml" in z.namelist():
            sroot = ET.fromstring(z.read("xl/sharedStrings.xml"))
            for si in sroot.findall("s:si", ns):
                shared.append("".join(t.text or "" for t in si.findall(".//s:t", ns)))

        sheet_name = sorted(
            n for n in z.namelist() if n.startswith("xl/worksheets/sheet")
        )[0]
        root = ET.fromstring(z.read(sheet_name))
        rows = []
        for row in root.findall(".//s:sheetData/s:row", ns):
            vals = []
            for c in row.findall("s:c", ns):
                t = c.attrib.get("t")
                if t == "inlineStr":
                    val = "".join(x.text or "" for x in c.findall(".//s:t", ns))
                else:
                    v = c.find("s:v", ns)
                    val = v.text if v is not None else None
                    if t == "s" and val is not None:
                        val = shared[int(val)]
                vals.append((val or "").strip())
            if len(vals) >= 2 and vals[0]:
                rows.append((vals[0], vals[1]))

    # Lewati baris header ('kunker', 'nunker')
    data_rows = rows[1:] if rows and rows[0][0].lower() == "kunker" else rows
    ref_exact = {code: name for code, name in data_rows if code}

    units = {}
    for code, name in data_rows:
        if len(code) != 15:
            continue
        if code[4:] == "0" * 11:
            units[code] = {
                "kode_opd": code,
                "nama_opd": name,
                "kategori_unit": "OPD_INDUK",
                "parent_kode": None,
            }
        elif code[:6] in RSUD_PREFIXES and code[6:] == "0" * 9:
            units[code] = {
                "kode_opd": code,
                "nama_opd": name,
                "kategori_unit": "RSUD",
                "parent_kode": "031100000000000",
            }
        elif code.startswith("0311") and "puskesmas" in name.lower() and code[6:] == "0" * 9:
            units[code] = {
                "kode_opd": code,
                "nama_opd": name,
                "kategori_unit": "PUSKESMAS",
                "parent_kode": "031100000000000",
            }
        elif code[:6] in SCHOOL_SUBPREFIXES and code[8:10] != "00" and code[10:] == "0" * 5:
            units[code] = {
                "kode_opd": code,
                "nama_opd": name,
                "kategori_unit": "SEKOLAH",
                "parent_kode": "031000000000000",
            }
    return units, ref_exact


def _parse_sql_tuple(line: str):
    s = line[line.index("VALUES (") + 8 : line.rindex(");")]
    fields, cur, in_str, i = [], [], False, 0
    while i < len(s):
        ch = s[i]
        if in_str:
            if ch == "'":
                if i + 1 < len(s) and s[i + 1] == "'":
                    cur.append("'")
                    i += 2
                    continue
                in_str = False
            else:
                cur.append(ch)
        else:
            if ch == "'":
                in_str = True
            elif ch == ",":
                val = "".join(cur).strip()
                fields.append(None if val == "NULL" else val)
                cur = []
            else:
                cur.append(ch)
        i += 1
    val = "".join(cur).strip()
    fields.append(None if val == "NULL" else val)
    return fields


def parse_ardi_pegawai(sql_path: Path):
    """Mengekstrak data pegawai dari blok PGDMP TABLE DATA 'pegawai'."""
    with open(sql_path, "rb") as f:
        magic = f.read(5)
        if magic != b"PGDMP":
            raise ValueError("File SQL sumber bukan format PostgreSQL custom dump (PGDMP).")
        vmaj, vmin, _vrev = struct.unpack("BBB", f.read(3))
        int_size, off_size, _fmt = struct.unpack("BBB", f.read(3))

        def read_int():
            sign = struct.unpack("B", f.read(1))[0]
            val = int.from_bytes(f.read(int_size), "little")
            return -val if sign else val

        def read_str():
            length = read_int()
            if length < 0:
                return None
            if length == 0:
                return ""
            return f.read(length).decode("utf-8", errors="replace")

        def read_off():
            flag = struct.unpack("B", f.read(1))[0]
            val = int.from_bytes(f.read(off_size), "little")
            return flag, val

        comp_algo = struct.unpack("B", f.read(1))[0]
        for _ in range(7):
            read_int()
        read_str()  # dbname
        read_str()  # sv
        read_str()  # dv
        toc_count = read_int()

        pegawai_offset = None
        for _ in range(toc_count):
            _dump_id = read_int()
            _had_dumper = read_int()
            _table_oid = read_str()
            _oid = read_str()
            tag = read_str()
            desc = read_str()
            _section = read_int()
            _defn = read_str()
            _drop_stmt = read_str()
            _copy_stmt = read_str()
            _namespace = read_str()
            _tablespace = read_str()
            if vmaj > 1 or (vmaj == 1 and vmin >= 14):
                read_str()  # tableam
            if vmaj > 1 or (vmaj == 1 and vmin >= 16):
                read_int()  # relkind
            _owner = read_str()
            _with_oids = read_str()
            while read_str() is not None:
                pass
            _data_state, offset = read_off()
            if desc == "TABLE DATA" and tag == "pegawai":
                pegawai_offset = offset
                break

        if not pegawai_offset:
            raise RuntimeError("Blok TABLE DATA 'pegawai' tidak ditemukan di file dump SQL.")

        f.seek(pegawai_offset)
        _blk_type = struct.unpack("B", f.read(1))[0]
        _blk_id = read_int()
        chunks = []
        if comp_algo == 1:
            decomp = zlib.decompressobj()
            while True:
                sz = read_int()
                if sz <= 0:
                    break
                chunks.append(decomp.decompress(f.read(sz)))
            chunks.append(decomp.flush())
        else:
            while True:
                sz = read_int()
                if sz <= 0:
                    break
                chunks.append(f.read(sz))
        raw = b"".join(chunks).decode("utf-8", errors="replace")

    pegawai_by_nip = {}
    for line in raw.splitlines():
        if not line.startswith("INSERT INTO public.pegawai"):
            continue
        parts = _parse_sql_tuple(line)
        if len(parts) < 9:
            continue
        nip = (parts[1] or "").strip()
        if not nip:
            continue
        unker = (parts[6] or "").strip() if parts[6] else ""
        unker = LEGACY_UNKER_FIXES.get(unker, unker)
        if len(unker) == 14:
            unker = unker + "0"
        nama_unker = (parts[7] or "").strip() if parts[7] else None
        jabatan = (parts[8] or "").strip() if parts[8] else None
        pegawai_by_nip[nip] = {
            "nip": nip,
            "name": (parts[2] or "").strip(),
            "unker": unker or None,
            "nama_unker": nama_unker,
            "jabatan": jabatan,
        }
    return pegawai_by_nip


def resolve_opd_kode(unker: str, map10: dict, map6: dict, map4: dict):
    """Longest-prefix matcher: 10-digit Sekolah -> 6-digit RSUD/Puskesmas -> 4-digit OPD Induk."""
    if not unker:
        return None
    if len(unker) >= 10 and unker[:10] in map10:
        return map10[unker[:10]]
    if len(unker) >= 6 and unker[:6] in map6:
        return map6[unker[:6]]
    if len(unker) >= 4:
        p4 = unker[:4]
        if p4 in LEGACY_SETDA_PREFIXES:
            p4 = "0301"
        if p4 in map4:
            return map4[p4]
    return None


def main():
    parser = argparse.ArgumentParser(description="Sinkronisasi Master OPD & Pemetaan OPD Pegawai SPOT")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--dry-run", action="store_true", help="Simulasi tanpa mengubah database (default)")
    mode.add_argument("--apply", action="store_true", help="Terapkan perubahan ke database PostgreSQL")
    parser.add_argument("--xlsx", type=Path, default=DEFAULT_XLSX)
    parser.add_argument("--sql", type=Path, default=DEFAULT_SQL)
    args = parser.parse_args()

    apply_changes = bool(args.apply)
    print(f"=== MODE: {'APPLY (PERMANEN)' if apply_changes else 'DRY-RUN (SIMULASI)'} ===")

    units, ref_exact = parse_xlsx_units(args.xlsx)
    pegawai_ardi = parse_ardi_pegawai(args.sql)

    # Lengkapi sekolah valid yang tercatat di SQL pegawai namun belum ada di Excel
    added_extra_schools = []
    for info in pegawai_ardi.values():
        u = info["unker"]
        if not u or len(u) != 15:
            continue
        if u[:6] in SCHOOL_SUBPREFIXES and u[8:10] != "00":
            school_code = u[:10] + "00000"
            if school_code not in units and info["nama_unker"]:
                units[school_code] = {
                    "kode_opd": school_code,
                    "nama_opd": info["nama_unker"],
                    "kategori_unit": "SEKOLAH",
                    "parent_kode": "031000000000000",
                }
                ref_exact.setdefault(school_code, info["nama_unker"])
                added_extra_schools.append((school_code, info["nama_unker"]))

    max_len_name = max(len(u["nama_opd"]) for u in units.values())
    unit_cats = Counter(u["kategori_unit"] for u in units.values())
    print(f"Unit mandiri siap sinkron: {len(units)} (maks panjang nama={max_len_name} karakter)")
    for cat, cnt in sorted(unit_cats.items()):
        print(f"  - {cat:10s}: {cnt}")
    if added_extra_schools:
        print(f"Tambahan sekolah dari ardi_v3.sql ({len(added_extra_schools)}): {added_extra_schools}")

    map10 = {k[:10]: k for k, u in units.items() if u["kategori_unit"] == "SEKOLAH"}
    map6 = {k[:6]: k for k, u in units.items() if u["kategori_unit"] in ("RSUD", "PUSKESMAS")}
    map4 = {k[:4]: k for k, u in units.items() if u["kategori_unit"] == "OPD_INDUK"}

    conn = get_db_conn()
    try:
        cur = conn.cursor()

        if apply_changes:
            cur.execute("""
                ALTER TABLE master_opd ALTER COLUMN nama_opd TYPE VARCHAR(150);
                ALTER TABLE master_opd ADD COLUMN IF NOT EXISTS kategori_unit VARCHAR(30) NOT NULL DEFAULT 'OPD_INDUK';
                ALTER TABLE master_opd ADD COLUMN IF NOT EXISTS parent_opd_id INTEGER REFERENCES master_opd(id) ON DELETE SET NULL;
                ALTER TABLE master_opd ADD COLUMN IF NOT EXISTS latitude DOUBLE PRECISION;
                ALTER TABLE master_opd ADD COLUMN IF NOT EXISTS longitude DOUBLE PRECISION;
                ALTER TABLE master_opd ADD COLUMN IF NOT EXISTS radius_meter INTEGER NOT NULL DEFAULT 100;
                ALTER TABLE data_pegawai ADD COLUMN IF NOT EXISTS opd_id INTEGER REFERENCES master_opd(id) ON DELETE SET NULL;
                ALTER TABLE data_pegawai ADD COLUMN IF NOT EXISTS kode_unker VARCHAR(50);
                ALTER TABLE data_pegawai ADD COLUMN IF NOT EXISTS nama_unit_kerja VARCHAR(255);
                ALTER TABLE data_pegawai ADD COLUMN IF NOT EXISTS jabatan VARCHAR(500);
                CREATE INDEX IF NOT EXISTS idx_master_opd_kategori ON master_opd(kategori_unit);
                CREATE INDEX IF NOT EXISTS idx_data_pegawai_opd_id ON data_pegawai(opd_id);
            """)

        cur.execute("SELECT id, nama_opd, kode_opd FROM master_opd ORDER BY id")
        existing_opds = cur.fetchall()
        by_kode = {r[2].strip(): r[0] for r in existing_opds if r[2]}
        by_name = {r[1].strip().lower(): r[0] for r in existing_opds if r[1]}

        kode_to_db_id = {}
        matched_existing = 0
        to_insert = []
        to_update_existing = []

        for kode, u in units.items():
            eid = by_kode.get(kode)
            if eid is None:
                eid = by_name.get(u["nama_opd"].strip().lower())
            if eid is not None:
                matched_existing += 1
                kode_to_db_id[kode] = eid
                to_update_existing.append((u["nama_opd"], kode, u["kategori_unit"], eid))
            else:
                to_insert.append((u["nama_opd"], kode, u["kategori_unit"], 100))

        print(
            f"\nSinkronisasi master_opd: {matched_existing} cocok/perbarui ID eksisting, "
            f"{len(to_insert)} unit baru akan ditambahkan"
        )

        if apply_changes:
            for nama_opd, kode, cat, eid in to_update_existing:
                cur.execute(
                    """
                    UPDATE master_opd
                    SET nama_opd = %s, kode_opd = %s, kategori_unit = %s
                    WHERE id = %s
                    """,
                    (nama_opd, kode, cat, eid),
                )
            for nama_opd, kode, cat, rad in to_insert:
                cur.execute(
                    """
                    INSERT INTO master_opd (nama_opd, kode_opd, kategori_unit, latitude, longitude, radius_meter)
                    VALUES (%s, %s, %s, NULL, NULL, %s)
                    RETURNING id
                    """,
                    (nama_opd, kode, cat, rad),
                )
                kode_to_db_id[kode] = cur.fetchone()[0]

            # Update parent_opd_id untuk RSUD/Puskesmas/Sekolah
            for kode, u in units.items():
                pkode = u["parent_kode"]
                if pkode and pkode in kode_to_db_id and kode in kode_to_db_id:
                    cur.execute(
                        "UPDATE master_opd SET parent_opd_id = %s WHERE id = %s",
                        (kode_to_db_id[pkode], kode_to_db_id[kode]),
                    )

            cur.execute(
                "SELECT setval(pg_get_serial_sequence('master_opd', 'id'), COALESCE((SELECT MAX(id) FROM master_opd), 1))"
            )
        else:
            # Simulasi ID sementara untuk laporan dry-run
            sim_id = 10000
            for _nama, kode, _cat, _rad in to_insert:
                sim_id += 1
                kode_to_db_id[kode] = sim_id

        # Pemetaan pegawai SPOT di tabel data_pegawai (HANYA UPDATE baris yang sudah ada)
        cur.execute("SELECT id, nip FROM data_pegawai ORDER BY id")
        spot_rows = cur.fetchall()
        mapped_updates = []
        mapped_cat_counts = Counter()
        not_in_ardi = 0
        null_or_unmapped_unker = 0

        for dp_id, nip in spot_rows:
            nip_clean = (nip or "").strip()
            info = pegawai_ardi.get(nip_clean)
            if not info:
                not_in_ardi += 1
                continue
            target_kode = resolve_opd_kode(info["unker"], map10, map6, map4)
            if not target_kode or target_kode not in kode_to_db_id:
                null_or_unmapped_unker += 1
                continue
            target_opd_id = kode_to_db_id[target_kode]
            unit_name = info["nama_unker"] or ref_exact.get(info["unker"]) or units[target_kode]["nama_opd"]
            mapped_cat_counts[units[target_kode]["kategori_unit"]] += 1
            mapped_updates.append((
                target_opd_id,
                info["unker"],
                unit_name[:255] if unit_name else None,
                info["jabatan"][:500] if info["jabatan"] else None,
                dp_id,
            ))

        print(f"\nPemetaan data_pegawai SPOT ({len(spot_rows)} total baris di DB lokal):")
        print(f"  - Berhasil dipetakan ke OPD    : {len(mapped_updates)}")
        for cat, cnt in sorted(mapped_cat_counts.items()):
            print(f"      * {cat:10s}: {cnt}")
        print(f"  - NIP tidak ada di ardi_v3.sql : {not_in_ardi}")
        print(f"  - Unker NULL / tidak terpetakan: {null_or_unmapped_unker}")

        # Cek kondisi users_asn eksisting terhadap hasil pemetaan
        cur.execute("SELECT user_id, nip, nama_lengkap, opd_id, role FROM users_asn ORDER BY user_id")
        users_asn_rows = cur.fetchall()
        users_null_opd = [u for u in users_asn_rows if u[3] is None]
        print(f"\nusers_asn terdaftar saat ini: {len(users_asn_rows)} (dengan opd_id NULL: {len(users_null_opd)})")

        if apply_changes:
            execute_batch(
                cur,
                """
                UPDATE data_pegawai
                SET opd_id = %s, kode_unker = %s, nama_unit_kerja = %s, jabatan = %s
                WHERE id = %s
                """,
                mapped_updates,
                page_size=500,
            )
            # Sinkronkan users_asn yang opd_id-nya masih NULL bila ada
            cur.execute("""
                UPDATE users_asn ua
                SET opd_id = dp.opd_id
                FROM data_pegawai dp
                WHERE ua.nip = dp.nip
                  AND ua.opd_id IS NULL
                  AND dp.opd_id IS NOT NULL
            """)
            conn.commit()
            print("\nPERUBAHAN BERHASIL DISIMPAN KE POSTGRESQL.")
        else:
            conn.rollback()
            print("\nDRY-RUN SELESAI (belum ada data yang diubah).")
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()


if __name__ == "__main__":
    main()
