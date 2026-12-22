import uuid
import os
import json
import time
import math
import jwt
import shutil
from sqlalchemy.exc import IntegrityError
from models import (
    db,
    User,
    UserAsn,
    UserNonAsn,
    Presensi,
    PresensiAsn,
    PresensiNonAsn,
    MasterOpd,
    AuditLog,
    Device,
    SnMesin,
    UserAksesOpd,
    DataPegawai,
    UserAdmin,
    AppSetting,
    HariLiburCustom,
    JadwalKegiatan,
    UndanganKegiatan,
    PresensiKegiatan,
    MasterJamKerja,
    RosterJadwalShift,
    FaceEmbedding,
)
from functools import wraps
from flask import Blueprint, request, jsonify, Response
from api.facenet_utils import (
    get_embedding,
    get_embeddings,
    compare_faces,
    score_face_identity,
    read_txt,
    is_valid_image,
    register_user_and_generate_embeddings,
)
from api.embedding_cache import (
    encode_embedding_bytes,
    decode_embedding_bytes,
    get_embedding_cache,
    invalidate_embedding_cache,
)
from config.config import (
    EMBEDDINGS_DIR,
    ADMIN_EMBEDDINGS_DIR,
    TEMP_DIR,
    THRESHOLD,
    FACE_MEAN_THRESHOLD,
    FACE_MARGIN_GAP,
    FACE_OUTLIER_MIN_COHERENCE,
    EMBEDDING_STORAGE_MODE,
    EMBEDDING_MODEL_NAME,
)
from uuid import uuid4
from datetime import datetime, timedelta, date as date_type, time as time_type
import pytz
from werkzeug.security import generate_password_hash
# pyrefly: ignore [missing-import]
import holidays

api_blueprint = Blueprint("api", __name__)
SECRET_KEY = "diskominfo_tangerang_secret_key"


def _db_fetch_embeddings(identity_keys, source_scope, model_name):
    """Muat vektor biometrik aktif dari face_embeddings sebagai dict polos (tanpa objek ORM)."""
    base_filters = [
        FaceEmbedding.source_scope == source_scope,
        FaceEmbedding.is_active.is_(True),
        FaceEmbedding.model_name == model_name,
    ]
    order_cols = (
        FaceEmbedding.identity_key.asc(),
        FaceEmbedding.pose_index.asc(),
        FaceEmbedding.id.asc(),
    )

    rows = []
    if identity_keys is None:
        rows = FaceEmbedding.query.filter(*base_filters).order_by(*order_cols).all()
    else:
        keys_list = [str(k) for k in identity_keys if k is not None]
        if not keys_list:
            return {}
        chunk_size = 2000
        for i in range(0, len(keys_list), chunk_size):
            chunk = keys_list[i:i + chunk_size]
            rows.extend(
                FaceEmbedding.query.filter(
                    *base_filters,
                    FaceEmbedding.identity_key.in_(chunk),
                ).order_by(*order_cols).all()
            )

    grouped = {}
    for row in rows:
        key = str(row.identity_key)
        try:
            vec = decode_embedding_bytes(row.embedding_bytes)
        except Exception:
            continue

        entry = grouped.get(key)
        row_name = (row.display_name or "").strip() or None
        if entry is None:
            entry = {
                "nip": key,
                "name": row_name,
                "vectors": [],
            }
            grouped[key] = entry
        elif not entry["name"] and row_name:
            entry["name"] = row_name
        entry["vectors"].append(vec)

    missing_name_keys = [k for k, v in grouped.items() if not v["name"]]
    if missing_name_keys:
        name_map = {}
        lookup_sources = (
            (UserAsn.nip, UserAsn.nama_lengkap),
            (UserNonAsn.nik, UserNonAsn.nama_lengkap),
            (DataPegawai.nip, DataPegawai.nama_lengkap),
        )
        for key_col, name_col in lookup_sources:
            still_missing = [k for k in missing_name_keys if k not in name_map]
            if not still_missing:
                break
            for i in range(0, len(still_missing), 2000):
                chunk = still_missing[i:i + 2000]
                for id_val, nama_val in db.session.query(key_col, name_col).filter(key_col.in_(chunk)).all():
                    if id_val and nama_val:
                        name_map[str(id_val)] = nama_val
        for key in missing_name_keys:
            grouped[key]["name"] = name_map.get(key) or key

    return {k: v for k, v in grouped.items() if v["vectors"]}


def _replace_user_face_embeddings(
    identity_key,
    display_name,
    embeddings,
    photo_paths=None,
    user_id=None,
    non_asn_id=None,
    source_type='register',
    source_scope='primary',
):
    """Ganti baris face_embeddings untuk satu identitas di dalam transaksi aktif (tanpa commit)."""
    key = str(identity_key)
    FaceEmbedding.query.filter_by(
        identity_key=key,
        source_scope=source_scope,
        model_name=EMBEDDING_MODEL_NAME,
    ).delete(synchronize_session=False)

    for idx, vec in enumerate(embeddings):
        photo_path = photo_paths[idx] if (photo_paths is not None and idx < len(photo_paths)) else None
        db.session.add(FaceEmbedding(
            identity_key=key,
            display_name=display_name,
            user_id=user_id,
            non_asn_id=non_asn_id,
            source_scope=source_scope,
            pose_index=idx,
            embedding_bytes=encode_embedding_bytes(vec),
            embedding_dim=512,
            model_name=EMBEDDING_MODEL_NAME,
            source_type=source_type,
            photo_path=photo_path,
            is_active=True,
        ))
    db.session.flush()


def _remove_user_disk_face_dirs(person_id):
    """Hapus folder samples/ dan samples_embedding/ untuk satu identitas secara aman."""
    curr_dir = os.getcwd()
    key = str(person_id)
    for base_folder in ("samples", "samples_embedding"):
        shutil.rmtree(os.path.join(curr_dir, base_folder, key), ignore_errors=True)


_EMBEDDING_CACHE = get_embedding_cache(
    EMBEDDINGS_DIR,
    ADMIN_EMBEDDINGS_DIR,
    FACE_OUTLIER_MIN_COHERENCE,
    storage_mode=EMBEDDING_STORAGE_MODE,
    model_name=EMBEDDING_MODEL_NAME,
    db_loader=_db_fetch_embeddings,
)

# ==========================================
# HELPER FUNCTIONS
# ==========================================
ALLOWED_EXTENSIONS = {'png', 'jpg', 'jpeg'}

def get_wib_time():
    tz = pytz.timezone('Asia/Jakarta')
    return datetime.now(tz)

def allowed_file(filename):
    return '.' in filename and filename.rsplit('.', 1)[1].lower() in ALLOWED_EXTENSIONS

def _save_presensi_photo_webp(source_image_path, nip, tipe_absen, dt_scan):
    """
    Kompresi foto bukti presensi harian ke format WebP (lebar maks 480px, quality=70, ~25-40 KB)
    dan simpan ke folder bertingkat: /static/uploads/presensi/YYYY/MM/DD/{nip}_{tipe}_{timestamp}.webp
    Mengembalikan relative URL path untuk disimpan ke kolom presensi.foto_presensi.
    """
    try:
        from PIL import Image, ImageOps
        yyyy = dt_scan.strftime("%Y")
        mm = dt_scan.strftime("%m")
        dd = dt_scan.strftime("%d")
        ts_str = dt_scan.strftime("%H%M%S")

        rel_dir = f"/static/uploads/presensi/{yyyy}/{mm}/{dd}"
        abs_dir = os.path.join(os.getcwd(), "static", "uploads", "presensi", yyyy, mm, dd)
        os.makedirs(abs_dir, exist_ok=True)

        filename = f"{nip}_{tipe_absen}_{ts_str}.webp"
        abs_path = os.path.join(abs_dir, filename)

        with Image.open(source_image_path) as pil_img:
            pil_img = ImageOps.exif_transpose(pil_img)
            if pil_img.mode not in ("RGB", "RGBA"):
                pil_img = pil_img.convert("RGB")
            max_width = 480
            if pil_img.width > max_width:
                ratio = max_width / float(pil_img.width)
                new_height = max(1, int(pil_img.height * ratio))
                resample_filter = getattr(Image, 'Resampling', Image).LANCZOS
                pil_img = pil_img.resize((max_width, new_height), resample_filter)
            pil_img.save(abs_path, format="WEBP", quality=70, method=4)

        return f"{rel_dir}/{filename}"
    except Exception as err:
        print(f"⚠️ [FotoPresensi] Gagal kompresi/simpan WebP untuk {nip}: {err}")
        return None

def calculate_haversine(lat1, lon1, lat2, lon2):
    """
    Hitung jarak antara dua titik koordinat menggunakan rumus Haversine.
    Input: latitude & longitude dalam derajat desimal.
    Output: jarak dalam meter.
    """
    R = 6371000  # Radius bumi dalam meter
    phi1 = math.radians(lat1)
    phi2 = math.radians(lat2)
    dphi = math.radians(lat2 - lat1)
    dlambda = math.radians(lon2 - lon1)

    a = math.sin(dphi / 2) ** 2 + \
        math.cos(phi1) * math.cos(phi2) * math.sin(dlambda / 2) ** 2
    c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a))
    return R * c

def str_to_bool(val):
    if val is None:
        return None
    if isinstance(val, bool):
        return val
    if isinstance(val, str):
        return val.lower() in ('true', '1', 't', 'y', 'yes')
    if isinstance(val, int):
        return bool(val)
    return False

def catat_audit(actor_id, action, target_table, keterangan, target_record_id="-", ip_address=None, auto_commit=True):
    from models import AuditLog
    if ip_address is None:
        try:
            ip_address = request.remote_addr
        except Exception:
            ip_address = None
    log = AuditLog(
        actor_user_id=actor_id, 
        action=action, 
        target_table=target_table, 
        target_record_id=str(target_record_id), 
        ip_address=ip_address,
        keterangan_detail=keterangan
    )
    db.session.add(log)
    if auto_commit:
        db.session.commit()

def token_required(f):
    @wraps(f)
    def decorated(*args, **kwargs):
        token = request.headers.get('Authorization')
        if not token:
            return jsonify({'message': 'Token tidak ditemukan!'}), 401
        try:
            data = jwt.decode(token.split(" ")[1], SECRET_KEY, algorithms=["HS256"])
            current_user = User.query.filter_by(nip=data['nip']).first()
        except:
            return jsonify({'message': 'Token tidak valid atau kedaluwarsa!'}), 401
        return f(current_user, *args, **kwargs)
    return decorated

# ==========================================
# 1. INISIALISASI SUPER ADMIN
# ==========================================
@api_blueprint.route('/init-super-admin', methods=['GET'])
def init_super_admin():
    from models import DataPegawai

    opd = MasterOpd.query.filter(
        db.or_(
            MasterOpd.kode_opd.in_(["OPD-001", "031700000000000"]),
            MasterOpd.nama_opd == "Dinas Komunikasi dan Informatika",
        )
    ).first()
    if not opd:
        opd = MasterOpd(
            nama_opd="Dinas Komunikasi dan Informatika",
            kode_opd="031700000000000",
            kategori_unit="OPD_INDUK",
        )
        db.session.add(opd)
        db.session.commit()

    super_admin_username = "admin001@kabtangerang.go.id"
    pegawai = DataPegawai.query.filter_by(nip=super_admin_username).first()
    if not pegawai:
        pegawai = DataPegawai(
            pin="PIN-ADMIN-01", 
            nip=super_admin_username,
            nama_lengkap="Super Admin Diskominfo"
        )
        db.session.add(pegawai)
        db.session.commit()

    admin = User.query.filter_by(nip=super_admin_username).first()
    if not admin:
        admin = User(
            nip=super_admin_username,
            pin=pegawai.pin,
            nama_lengkap="Super Admin Diskominfo",
            username=super_admin_username,
            opd_id=opd.id,
            role="super_admin",
            password_hash=generate_password_hash("adminanakmagangumn")
        )
        db.session.add(admin)
        db.session.commit()
        
        catat_audit(admin.id, "SYSTEM_INIT", "users", "Inisialisasi akun Super Admin berhasil dilakukan.")

    # Auto-register device default untuk Web Dashboard (agar predict tidak 403)
    web_device = Device.query.get("WEB_APP_01")
    if not web_device:
        web_device = Device(
            sn="WEB_APP_01",
            name="Web Dashboard",
            device_name="Browser",
            platform="Web",
            timezone="Asia/Jakarta",
            verified=True,
        )
        db.session.add(web_device)
        db.session.flush()  # Pastikan devices.sn ter-insert sebelum sn_mesin merujuk FK devices.sn
        # Pemetaan ke OPD Diskominfo
        web_mapping = SnMesin.query.get("WEB_APP_01")
        if not web_mapping:
            web_mapping = SnMesin(sn="WEB_APP_01", opd_id=opd.id, nama_lokasi="Web Dashboard")
            db.session.add(web_mapping)
        db.session.commit()

    if admin.created_at and (datetime.utcnow() - admin.created_at).total_seconds() < 10:
        return jsonify({"message": "✅ Akun Super Admin dan Instansi Diskominfo berhasil dibuat!"}), 201

    return jsonify({"message": "⚠️ Akun Super Admin sudah ada di database."}), 200

# ==========================================
# 2. LOGIN
# ==========================================
@api_blueprint.route('/login', methods=['POST'])
def login():
    auth = request.form if request.form else request.get_json()
    if not auth or not auth.get('username') or not auth.get('password'):
        return jsonify({"message": "Username dan Password wajib diisi!"}), 400

    # Login menggunakan field `username` (bukan NIP)
    user = User.query.filter_by(username=auth.get('username')).first()

    # Fallback: coba cari berdasarkan NIP (backward-compatible dengan akun lama)
    if not user:
        user = User.query.filter_by(nip=auth.get('username')).first()

    if not user:
        return jsonify({"message": "User tidak ditemukan!"}), 404
    if user.role == 'asn':
        return jsonify({"message": "Akses ditolak! ASN tidak memiliki hak akses dashboard."}), 403

    if user.check_password(auth.get('password')):
        token = jwt.encode({
            'nip': user.nip,
            'role': user.role,
            'exp': datetime.utcnow() + timedelta(minutes=15)
        }, SECRET_KEY, algorithm="HS256")

        return jsonify({
            "message": "Login Berhasil",
            "access_token": token,
            "user": {
                "nama": user.nama_lengkap,
                "role": user.role,
                "nip": user.nip,
                "username": user.username,
                "opd_id": user.opd_id,
            }
        }), 200

    return jsonify({"message": "Password salah!"}), 401

# ==========================================
# 2b. ANTI-SPOOFING CHECK (Multi-Frame Temporal)
# ==========================================
from api.anti_spoofing_utils import spoof_checker

@api_blueprint.route('/check-spoof', methods=['POST'])
def check_spoof():
    """
    Multi-frame anti-spoofing — analisis temporal dari 3+ frame berurutan.
    
    Flutter kiosk mengirim 3 snapshot yang diambil ~200ms interval.
    Server menganalisis PERUBAHAN antar frame untuk mendeteksi:
      - Foto cetak (zero motion)
      - Layar digital (screen flicker pattern)
      - Wajah asli (micro-movement alami)
    
    Request: multipart/form-data
      - device_sn: serial number perangkat (wajib)
      - frame_0, frame_1, frame_2: 3 foto berurutan (JPG)
      - ATAU: photo (single frame, backward compatible)
    
    Response 200:
      { "is_real": bool, "confidence": float, "label": str }
    """
    temp_paths = []
    
    try:
        # ── Check device-level anti-spoofing setting ──
        device_sn = request.form.get('device_sn', '')
        if device_sn:
            device = Device.query.get(device_sn)
            if device and not device.anti_spoofing_enabled:
                print(f"\n🛡️ [Anti-Spoof] BYPASS — Anti-spoofing disabled for device: {device_sn}")
                return jsonify({
                    "is_real": True,
                    "confidence": 1.0,
                    "threshold": spoof_checker.threshold,
                    "label": "REAL",
                    "frames_analyzed": 0,
                    "message": "Bypass by device config"
                }), 200

        # Mode 1: Multi-frame (preferred)
        frame_keys = sorted([k for k in request.files.keys() if k.startswith('frame_')])
        
        if len(frame_keys) >= 2:
            # Multi-frame mode
            for key in frame_keys:
                f = request.files[key]
                temp_path = os.path.join(TEMP_DIR, f"spoof_{uuid4().hex}.jpg")
                f.save(temp_path)
                temp_paths.append(temp_path)
            
            res = spoof_checker.check_liveness_multi(temp_paths)
            if len(res) == 3:
                is_real, confidence, label = res
            else:
                is_real, confidence = res
                label = "REAL" if is_real else "SPOOF"
            
        elif 'photo' in request.files:
            # Single-frame fallback
            photo = request.files['photo']
            temp_path = os.path.join(TEMP_DIR, f"spoof_{uuid4().hex}.jpg")
            photo.save(temp_path)
            temp_paths.append(temp_path)
            
            res = spoof_checker.check_liveness(temp_path)
            if len(res) == 3:
                is_real, confidence, label = res
            else:
                is_real, confidence = res
                label = "REAL" if is_real else "SPOOF"
        else:
            return jsonify({"error": "Kirim frame_0/frame_1/frame_2 atau photo"}), 400

        return jsonify({
            "is_real": is_real,
            "confidence": round(confidence, 4),
            "threshold": spoof_checker.threshold,
            "label": label,
            "frames_analyzed": len(temp_paths),
        }), 200

    except Exception as e:
        print(f"[Anti-Spoof API] Error: {e}")
        import traceback
        traceback.print_exc()
        return jsonify({
            "is_real": True, "confidence": 0.0,
            "label": "BYPASS",
            "warning": str(e),
        }), 200

    finally:
        for p in temp_paths:
            try:
                if os.path.exists(p):
                    os.remove(p)
            except Exception:
                pass


# ==========================================
# HELPER SHIFT & JAM KERJA (5 CORE SHIFT RULES)
# ==========================================
def _parse_time_val(val, fallback_h=0, fallback_m=0):
    if isinstance(val, time_type):
        return val
    try:
        parts = str(val).strip().split(':')
        return time_type(int(parts[0]), int(parts[1]), int(parts[2]) if len(parts) > 2 else 0)
    except Exception:
        return time_type(fallback_h, fallback_m)


def _add_minutes_to_time(t_val, minutes):
    dt_dummy = datetime(2026, 1, 1, t_val.hour, t_val.minute, t_val.second) + timedelta(minutes=int(minutes or 0))
    return dt_dummy.time()


def _serialize_shift_json(s):
    d = _shift_model_to_dict(s)
    for k in ('jam_masuk', 'jam_pulang', 'mulai_scan_masuk', 'akhir_scan_masuk', 'mulai_scan_pulang', 'akhir_scan_pulang', 'batas_masuk'):
        if isinstance(d.get(k), time_type):
            d[k] = d[k].strftime('%H:%M')
    return d

def _shift_model_to_dict(s, source="DEFAULT_USER", keterangan=None):
    batas_masuk = _add_minutes_to_time(s.jam_masuk, s.menit_toleransi or 0)
    return {
        "id": s.id,
        "nama_shift": s.nama_shift,
        "jam_masuk": s.jam_masuk,
        "jam_pulang": s.jam_pulang,
        "jam_masuk_str": s.jam_masuk.strftime("%H:%M"),
        "jam_pulang_str": s.jam_pulang.strftime("%H:%M"),
        "jam_baku": f"{s.jam_masuk.strftime('%H:%M')} - {s.jam_pulang.strftime('%H:%M')}",
        "mulai_scan_masuk": s.mulai_scan_masuk,
        "akhir_scan_masuk": s.akhir_scan_masuk,
        "mulai_scan_pulang": s.mulai_scan_pulang,
        "akhir_scan_pulang": s.akhir_scan_pulang,
        "mulai_scan_masuk_str": s.mulai_scan_masuk.strftime("%H:%M"),
        "akhir_scan_masuk_str": s.akhir_scan_masuk.strftime("%H:%M"),
        "mulai_scan_pulang_str": s.mulai_scan_pulang.strftime("%H:%M"),
        "akhir_scan_pulang_str": s.akhir_scan_pulang.strftime("%H:%M"),
        "menit_toleransi": int(s.menit_toleransi or 0),
        "batas_masuk": batas_masuk,
        "batas_masuk_str": batas_masuk.strftime("%H:%M"),
        "is_lintas_hari": bool(s.is_lintas_hari),
        "abaikan_libur": bool(s.abaikan_libur),
        "opd_id": s.opd_id,
        "nama_opd": s.opd.nama_opd if s.opd else "Global (Seluruh OPD)",
        "source": source,
        "keterangan": keterangan,
    }


def _get_global_fallback_shift_dict():
    """
    Fallback jika pegawai belum dipetakan ke master_jam_kerja:
    Gunakan profil 'Reguler' di master_jam_kerja (jika ada) yang disinkronkan dengan AppSetting.
    """
    jam_masuk_mulai  = _parse_time_val(AppSetting.get('JAM_MASUK_MULAI',  '06:00:00'), 6, 0)
    batas_terlambat  = _parse_time_val(AppSetting.get('BATAS_TERLAMBAT',  '08:00:00'), 8, 0)
    jam_masuk_akhir  = _parse_time_val(AppSetting.get('JAM_MASUK_AKHIR',  '12:00:00'), 12, 0)
    jam_keluar_mulai = _parse_time_val(AppSetting.get('JAM_KELUAR_MULAI', '15:00:00'), 15, 0)
    jam_keluar_akhir = _parse_time_val(AppSetting.get('JAM_KELUAR_AKHIR', '20:00:00'), 20, 0)

    first_global = MasterJamKerja.query.filter_by(opd_id=None, is_lintas_hari=False).order_by(MasterJamKerja.id.asc()).first()
    shift_id = first_global.id if first_global else None
    nama_shift = first_global.nama_shift if first_global else "Reguler ASN"
    jam_masuk_baku = first_global.jam_masuk if first_global else time_type(7, 30)
    jam_pulang_baku = first_global.jam_pulang if first_global else time_type(16, 0)

    return {
        "id": shift_id,
        "nama_shift": nama_shift,
        "jam_masuk": jam_masuk_baku,
        "jam_pulang": jam_pulang_baku,
        "jam_masuk_str": jam_masuk_baku.strftime("%H:%M"),
        "jam_pulang_str": jam_pulang_baku.strftime("%H:%M"),
        "jam_baku": f"{jam_masuk_baku.strftime('%H:%M')} - {jam_pulang_baku.strftime('%H:%M')}",
        "mulai_scan_masuk": jam_masuk_mulai,
        "akhir_scan_masuk": jam_masuk_akhir,
        "mulai_scan_pulang": jam_keluar_mulai,
        "akhir_scan_pulang": jam_keluar_akhir,
        "mulai_scan_masuk_str": jam_masuk_mulai.strftime("%H:%M"),
        "akhir_scan_masuk_str": jam_masuk_akhir.strftime("%H:%M"),
        "mulai_scan_pulang_str": jam_keluar_mulai.strftime("%H:%M"),
        "akhir_scan_pulang_str": jam_keluar_akhir.strftime("%H:%M"),
        "menit_toleransi": 0,
        "batas_masuk": batas_terlambat,
        "batas_masuk_str": batas_terlambat.strftime("%H:%M"),
        "is_lintas_hari": False,
        "abaikan_libur": False,
        "opd_id": None,
        "nama_opd": "Global (Seluruh OPD)",
        "source": "GLOBAL_DEFAULT",
        "keterangan": None,
    }


def _resolve_active_shift(user, target_date, roster_lookup=None, shifts_by_id=None, global_fallback=None):
    """
    Prioritas Penentuan Shift Pegawai pada `target_date`:
      1. Roster Jadwal Shift (`roster_jadwal_shift`) pada tanggal tersebut (user_id untuk ASN, non_asn_id untuk Non-ASN)
      2. Default Shift Pegawai (`jam_kerja_id` pada users_asn / users_non_asn)
      3. Fallback Global Default (`AppSetting` / Reguler ASN)
    """
    if user:
        is_non_asn = isinstance(user, UserNonAsn) or getattr(user, 'role', '') == 'non_asn'
        domain_key = 'non_asn' if is_non_asn else 'asn'
        if roster_lookup is not None:
            r_entry = (
                roster_lookup.get((domain_key, user.id, target_date))
                or (None if is_non_asn else roster_lookup.get((user.id, target_date)))
            )
            if r_entry:
                s_obj = shifts_by_id.get(r_entry.jam_kerja_id) if shifts_by_id else r_entry.jam_kerja
                if s_obj:
                    return _shift_model_to_dict(s_obj, source="ROSTER", keterangan=r_entry.keterangan)
        else:
            if is_non_asn:
                r_entry = RosterJadwalShift.query.filter_by(non_asn_id=user.id, tanggal=target_date).first()
            else:
                r_entry = RosterJadwalShift.query.filter_by(user_id=user.id, tanggal=target_date).first()
            if r_entry and r_entry.jam_kerja:
                return _shift_model_to_dict(r_entry.jam_kerja, source="ROSTER", keterangan=r_entry.keterangan)

        if user.jam_kerja_id:
            s_obj = shifts_by_id.get(user.jam_kerja_id) if shifts_by_id else user.jam_kerja_default
            if s_obj:
                return _shift_model_to_dict(s_obj, source="DEFAULT_USER")

    return global_fallback if global_fallback else _get_global_fallback_shift_dict()


def _check_date_holiday(target_date, id_holidays_cache=None, custom_holiday_map=None):
    """
    Mengecek apakah `target_date` adalah akhir pekan, hari libur custom, atau libur nasional.
    Returns: (is_holiday: bool, reason_code: str|None, label: str|None)
    """
    if target_date.weekday() >= 5:
        hari = "Sabtu" if target_date.weekday() == 5 else "Minggu"
        return True, "WEEKEND", f"Hari Libur Akhir Pekan ({hari})"

    if custom_holiday_map is not None:
        ket = custom_holiday_map.get(target_date)
        if ket:
            return True, "CUSTOM_HOLIDAY", ket
    else:
        libur_custom = HariLiburCustom.query.filter_by(tanggal=target_date).first()
        if libur_custom:
            return True, "CUSTOM_HOLIDAY", libur_custom.keterangan

    yr = target_date.year
    if id_holidays_cache is not None:
        if yr not in id_holidays_cache:
            id_holidays_cache[yr] = holidays.Indonesia(years=yr)
        id_hols = id_holidays_cache[yr]
    else:
        id_hols = holidays.Indonesia(years=yr)

    if target_date in id_hols:
        nama_libur = id_hols.get(target_date)
        return True, "HOLIDAY", f"Hari Libur Nasional — {nama_libur}"

    return False, None, None


def _get_opd_candidate_ids(opd_id):
    """Mengembalikan himpunan NIP/NIK user yang terasosiasi ke OPD tertentu."""
    candidate_ids = set()
    if opd_id is None:
        return candidate_ids

    for u in UserAsn.query.filter_by(opd_id=opd_id).all():
        if u.nip:
            candidate_ids.add(u.nip)
    for akses in UserAksesOpd.query.filter_by(opd_id=opd_id, approval_status='approved').all():
        if akses.user_nip:
            candidate_ids.add(akses.user_nip)
    for na in UserNonAsn.query.filter_by(opd_id=opd_id).all():
        if na.nik:
            candidate_ids.add(na.nik)
    return candidate_ids


def _match_face_multi_gate(
    test_embedding,
    candidate_ids=None,
    centroid_threshold=THRESHOLD,
    mean_threshold=FACE_MEAN_THRESHOLD,
    margin_gap=FACE_MARGIN_GAP,
    require_margin=True,
    allow_admin_dir_fallback=False,
):
    """
    Pencocokan wajah Multi-Gate (Centroid + Mean + Margin Gap Top1 vs Top2)
    menggunakan In-Memory Embedding Cache (NumPy).
    Mengembalikan dict hasil evaluasi beserta detail top1/top2 untuk logging.
    """
    return _EMBEDDING_CACHE.match_multi_gate(
        test_embedding=test_embedding,
        candidate_ids=candidate_ids,
        centroid_threshold=centroid_threshold,
        mean_threshold=mean_threshold,
        margin_gap=margin_gap,
        require_margin=require_margin,
        allow_admin_dir_fallback=allow_admin_dir_fallback,
    )


def _elapsed_ms(start_perf):
    """Mengembalikan durasi elapsed sejak start_perf dalam milidetik (2 desimal)."""
    return round((time.perf_counter() - start_perf) * 1000.0, 2)


def _fmt_timing_ms(embed_ms=None, match_ms=None, total_ms=None):
    """Format metrik kecepatan pencocokan wajah ke string log server (ms)."""
    parts = []
    if embed_ms is not None:
        parts.append(f"Embed: {embed_ms:.2f} ms")
    if match_ms is not None:
        parts.append(f"Match: {match_ms:.2f} ms")
    if total_ms is not None:
        parts.append(f"Total: {total_ms:.2f} ms")
    return " | ".join(parts)


def _extract_score_pcts(match_res):
    """Ekstrak persentase Centroid, Mean, Max, dan Margin Gap dari hasil multi-gate."""
    top1 = match_res.get("top1")
    cent_pct = float(round(top1["centroid"] * 100, 1)) if top1 else 0.0
    mean_pct = float(round(top1["mean"] * 100, 1)) if top1 else 0.0
    max_pct = float(round(top1["max"] * 100, 1)) if top1 else 0.0
    gap_pct = float(round(match_res.get("margin_gap", 0.0) * 100, 1))
    return cent_pct, mean_pct, max_pct, gap_pct


def _lookup_identity_info(cand):
    """Melengkapi hasil skor pencocokan dengan identitas & OPD (read-only)."""
    if not cand:
        return None

    cand_nip = cand["nip"]
    nama_lengkap = cand.get("name") or cand_nip
    opd_id = None
    nama_opd = None
    tipe_pegawai = "UNREGISTERED"

    user_asn = UserAsn.query.filter_by(nip=cand_nip).first()
    if user_asn:
        nama_lengkap = user_asn.nama_lengkap or nama_lengkap
        opd_id = user_asn.opd_id
        tipe_pegawai = "ASN"
    else:
        user_na = UserNonAsn.query.filter_by(nik=cand_nip).first()
        if user_na:
            nama_lengkap = user_na.nama_lengkap or nama_lengkap
            opd_id = user_na.opd_id
            tipe_pegawai = "NON_ASN"
        else:
            peg = DataPegawai.query.filter_by(nip=cand_nip).first()
            if peg:
                nama_lengkap = peg.nama_lengkap or nama_lengkap
                opd_id = peg.opd_id

    if opd_id is not None:
        opd_obj = MasterOpd.query.get(opd_id)
        if opd_obj:
            nama_opd = opd_obj.nama_opd

    centroid_val = float(cand["centroid"])
    return {
        "nip": cand_nip,
        "nama_lengkap": nama_lengkap,
        "opd_id": opd_id,
        "nama_opd": nama_opd,
        "tipe_pegawai": tipe_pegawai,
        "centroid": round(centroid_val, 4),
        "mean": round(float(cand["mean"]), 4),
        "max": round(float(cand["max"]), 4),
        "similarity_pct": float(round(centroid_val * 100, 1)),
        "sample_count": cand.get("sample_count", 0),
    }


def _handle_predict_identify_test():
    """
    Mode diagnostik read-only untuk pengujian pengenalan wajah oleh Super Admin.
    Tidak mencatat presensi, tidak menyentuh device/SPOT, dan dikendalikan flag .env.
    """
    # Lapis 1: Feature Flag (.env)
    if os.environ.get("ENABLE_FACE_IDENTIFY_TEST", "false").lower() not in ("1", "true", "yes"):
        return jsonify({
            "error": "FEATURE_DISABLED",
            "message": "Mode pengujian identifikasi wajah sedang dinonaktifkan (ENABLE_FACE_IDENTIFY_TEST=false).",
        }), 403

    # Lapis 2: Otorisasi ketat JWT Super Admin
    auth_header = (request.headers.get("Authorization") or "").strip()
    parts = auth_header.split()
    if len(parts) != 2 or parts[0].lower() != "bearer":
        return jsonify({"error": "UNAUTHORIZED", "message": "Token Super Admin wajib disertakan."}), 401

    try:
        data = jwt.decode(parts[1], SECRET_KEY, algorithms=["HS256"])
        current_user = User.query.filter_by(nip=data.get("nip")).first()
    except Exception:
        return jsonify({"error": "UNAUTHORIZED", "message": "Token tidak valid atau kedaluwarsa!"}), 401

    if not current_user or current_user.role != "super_admin":
        return jsonify({
            "error": "FORBIDDEN",
            "message": "Mode pengujian identifikasi hanya dapat diakses oleh Super Admin.",
        }), 403

    # Validasi & ekstraksi foto
    if "photo" not in request.files:
        return jsonify({"error": "Image file is required"}), 400

    photo = request.files["photo"]
    if not photo or not photo.filename or not allowed_file(photo.filename):
        return jsonify({"error": "File type not allowed."}), 400

    image_path = os.path.join(TEMP_DIR, f"identify_{uuid4().hex}.jpg")
    t_req = time.perf_counter()
    photo.save(image_path)
    t_emb = time.perf_counter()
    try:
        test_embedding = get_embedding(image_path, allow_fallback=False)
    finally:
        try:
            if os.path.exists(image_path):
                os.remove(image_path)
        except Exception:
            pass
    embed_ms = _elapsed_ms(t_emb)

    if test_embedding is None:
        total_ms = _elapsed_ms(t_req)
        print(
            f"\n🔴 [IDENTIFY-TEST] [MODE:{EMBEDDING_STORAGE_MODE}] NO_FACE_DETECTED | "
            f"Kecepatan: {_fmt_timing_ms(embed_ms=embed_ms, total_ms=total_ms)}\n"
        )
        return jsonify({
            "error": "NO_FACE_DETECTED",
            "message": "Wajah tidak terdeteksi dengan jelas.",
        }), 400

    # Scope kandidat: global (default) atau per-OPD bila opd_id diberikan
    opd_id_raw = request.args.get("opd_id") or request.form.get("opd_id")
    if opd_id_raw is not None and str(opd_id_raw).strip() != "":
        try:
            opd_id = int(opd_id_raw)
        except ValueError:
            return jsonify({"error": "INVALID_OPD_ID", "message": "Parameter opd_id harus berupa angka."}), 400
        candidate_ids = _get_opd_candidate_ids(opd_id)
        scope = f"opd:{opd_id}"
    else:
        candidate_ids = None
        scope = "global"

    t0 = time.perf_counter()
    match_res = _match_face_multi_gate(
        test_embedding,
        candidate_ids=candidate_ids,
        centroid_threshold=THRESHOLD,
        mean_threshold=FACE_MEAN_THRESHOLD,
        margin_gap=FACE_MARGIN_GAP,
        require_margin=True,
    )
    match_ms = _elapsed_ms(t0)

    top1_info = _lookup_identity_info(match_res["top1"])
    top2_info = _lookup_identity_info(match_res["top2"])
    best_nip = top1_info["nip"] if top1_info else "unknown"
    top1_pct = top1_info["similarity_pct"] if top1_info else 0.0

    # Lapis 3: Catat ke audit_logs tanpa menyentuh presensi_asn / devices / SPOT
    catat_audit(
        current_user.id,
        "TEST_FACE_IDENTIFY",
        "face_identify_test",
        f"Uji identifikasi wajah ({scope}): matched={match_res['matched']}, reason={match_res['reason']}, top1={best_nip} ({top1_pct}%)",
        target_record_id=best_nip,
    )
    total_ms = _elapsed_ms(t_req)

    gap_val = round(float(match_res["margin_gap"]), 4)
    gap_pct = round(gap_val * 100, 2)
    min_gap_pct = round(FACE_MARGIN_GAP * 100, 1)

    if top1_info:
        status_label = "COCOK" if match_res["matched"] else f"DITOLAK ({match_res['reason']})"
        opd_label = top1_info["nama_opd"] or "-"
        ringkasan = (
            f"{status_label}: {top1_info['nama_lengkap']} ({top1_info['nip']}) | "
            f"{opd_label} | Kemiripan {top1_pct}% | Gap {gap_pct}% (min {min_gap_pct}%)"
        )
    else:
        ringkasan = f"DITOLAK ({match_res['reason']}): Tidak ada kandidat yang dievaluasi."

    status_icon = "🟢" if match_res["matched"] else "🔴"
    print(
        f"\n{status_icon} [IDENTIFY-TEST] [MODE:{EMBEDDING_STORAGE_MODE}] {ringkasan} | "
        f"Evaluated: {match_res['evaluated']} ({scope})\n"
        f"   ↳ Kecepatan: {_fmt_timing_ms(embed_ms=embed_ms, match_ms=match_ms, total_ms=total_ms)}\n"
    )

    payload = {
        "status": "COCOK" if match_res["matched"] else "DITOLAK",
        "ringkasan": ringkasan,
        "matched": match_res["matched"],
        "reason": match_res["reason"],
        "mode": "identify_test",
        "storage_mode": EMBEDDING_STORAGE_MODE,
        "read_only": True,
        "scope": scope,
        "evaluated": match_res["evaluated"],
        "embed_ms": embed_ms,
        "match_ms": match_ms,
        "total_ms": total_ms,
        "margin_gap": gap_val,
        "thresholds": {
            "centroid": THRESHOLD,
            "mean": FACE_MEAN_THRESHOLD,
            "margin_gap": FACE_MARGIN_GAP,
        },
        "top1": top1_info,
        "top2": top2_info,
    }

    out_fmt = (request.args.get("format") or request.form.get("format") or "json").strip().lower()
    if out_fmt == "text":
        def _fmt_cand(label, info):
            if not info:
                return f"[{label}] -"
            return (
                f"[{label}] {info['nama_lengkap']} ({info['nip']})\n"
                f"        OPD      : {info['nama_opd'] or '-'} (opd_id={info['opd_id']}, {info['tipe_pegawai']})\n"
                f"        Skor     : {info['similarity_pct']}% (centroid={info['centroid']}, mean={info['mean']}, max={info['max']}, sampel={info['sample_count']})"
            )

        lines = [
            "============================================================",
            "HASIL UJI IDENTIFIKASI WAJAH (READ-ONLY)",
            "============================================================",
            f"Status     : {payload['status']} ({payload['reason']}) [Mode: {EMBEDDING_STORAGE_MODE}]",
            f"Ringkasan  : {ringkasan}",
            f"Scope      : {scope} ({payload['evaluated']} kandidat)",
            f"Kecepatan  : {_fmt_timing_ms(embed_ms=embed_ms, match_ms=match_ms, total_ms=total_ms)}",
            f"Margin Gap : {gap_pct}% (min {min_gap_pct}% | threshold centroid={THRESHOLD}, mean={FACE_MEAN_THRESHOLD})",
            "------------------------------------------------------------",
            _fmt_cand("TOP 1", top1_info),
            _fmt_cand("TOP 2", top2_info),
            "============================================================",
        ]
        return Response("\n".join(lines) + "\n", status=200, mimetype="text/plain; charset=utf-8")

    return Response(
        json.dumps(payload, indent=2, ensure_ascii=False) + "\n",
        status=200,
        mimetype="application/json; charset=utf-8",
    )


# ==========================================
# 3. PREDICT Wajah (Multi-Shift & 5 Core Shift Rules)
# ==========================================
@api_blueprint.route('/predict', methods=['POST'])
def predict():
    mode = (request.args.get("mode") or request.form.get("mode") or "").strip().lower()
    if mode == "identify":
        return _handle_predict_identify_test()

    if 'photo' not in request.files:
        return jsonify({"error": "Image file is required"}), 400

    t_req = time.perf_counter()

    # ── GLOBAL DEVICE INTERCEPTOR ── (di awal fungsi)
    device_klien_sn = request.form.get("device_sn", "WEB_APP_01")
    device = Device.query.get(device_klien_sn)
    if not device or not device.verified or device.opd_id is None:
        return jsonify({
            "error": "DeviceUnbound",
            "message": "Perangkat telah diputus aksesnya oleh server. Silakan aktivasi ulang."
        }), 403

    photo = request.files['photo']
    if not allowed_file(photo.filename):
        return jsonify({"error": "File type not allowed."}), 400

    temp_filename = f"{uuid4().hex}.jpg"
    image_path = os.path.join(TEMP_DIR, temp_filename)
    photo.save(image_path)

    t_emb = time.perf_counter()
    test_embedding = get_embedding(image_path, allow_fallback=False)
    embed_ms = _elapsed_ms(t_emb)

    if test_embedding is None:
        try:
            if os.path.exists(image_path):
                os.remove(image_path)
        except Exception:
            pass
        total_ms = _elapsed_ms(t_req)
        print(
            f"\n🔴 [FACE-AI] [MODE:{EMBEDDING_STORAGE_MODE}] NO_FACE_DETECTED | Device: {device_klien_sn} | "
            f"Kecepatan: {_fmt_timing_ms(embed_ms=embed_ms, total_ms=total_ms)}\n"
        )
        return jsonify({
            "error": "NO_FACE_DETECTED",
            "message": "Wajah tidak terdeteksi dengan jelas. Posisikan wajah tegak menghadap kamera."
        }), 400

    candidate_ids = _get_opd_candidate_ids(device.opd_id)
    t_match = time.perf_counter()
    match_res = _match_face_multi_gate(
        test_embedding,
        candidate_ids=candidate_ids,
        centroid_threshold=THRESHOLD,
        mean_threshold=FACE_MEAN_THRESHOLD,
        margin_gap=FACE_MARGIN_GAP,
        require_margin=True,
    )
    match_ms = _elapsed_ms(t_match)
    top1 = match_res["top1"]
    top2 = match_res["top2"]
    best_nip = top1["nip"] if top1 else "unknown"
    best_name = top1["name"] if top1 else "unknown"
    best_similarity = top1["centroid"] if top1 else 0.0
    similarity_pct, mean_pct, max_pct, gap_pct = _extract_score_pcts(match_res)

    if match_res["matched"] and best_nip != "unknown":
        user = UserAsn.query.filter_by(nip=best_nip).first() or UserNonAsn.query.filter_by(nik=best_nip).first()
        if user:
            is_non_asn_user = isinstance(user, UserNonAsn)
            # ── Cek Approval Status ──
            if user.approval_status == 'pending':
                try:
                    if os.path.exists(image_path): os.remove(image_path)
                except Exception: pass
                total_ms = _elapsed_ms(t_req)
                print(
                    f"\n🟡 [FACE-AI] [MODE:{EMBEDDING_STORAGE_MODE}] PENDING: {user.nama_lengkap} (ID: {best_nip}) | "
                    f"Centroid: {similarity_pct}% | Mean: {mean_pct}% | Max: {max_pct}% | Gap: {gap_pct}% | "
                    f"Kecepatan: {_fmt_timing_ms(embed_ms, match_ms, total_ms)}\n"
                )
                return jsonify({"error": "Akun Anda sedang menunggu persetujuan Admin."}), 403
            if user.approval_status == 'rejected':
                try:
                    if os.path.exists(image_path): os.remove(image_path)
                except Exception: pass
                total_ms = _elapsed_ms(t_req)
                print(
                    f"\n🔴 [FACE-AI] [MODE:{EMBEDDING_STORAGE_MODE}] REJECTED: {user.nama_lengkap} (ID: {best_nip}) | "
                    f"Centroid: {similarity_pct}% | Mean: {mean_pct}% | Max: {max_pct}% | "
                    f"Kecepatan: {_fmt_timing_ms(embed_ms, match_ms, total_ms)}\n"
                )
                return jsonify({"error": "Registrasi Anda telah ditolak oleh Admin."}), 403

            # Isolasi OPD untuk Non-ASN (Non-ASN hanya boleh absen di perangkat OPD-nya sendiri)
            if is_non_asn_user and device.opd_id and user.opd_id != device.opd_id:
                try:
                    if os.path.exists(image_path): os.remove(image_path)
                except Exception: pass
                total_ms = _elapsed_ms(t_req)
                print(
                    f"\n🟡 [FACE-AI] [MODE:{EMBEDDING_STORAGE_MODE}] OPD_MISMATCH: {user.nama_lengkap} (ID: {best_nip}) | "
                    f"Centroid: {similarity_pct}% | Device: {device_klien_sn} | "
                    f"Kecepatan: {_fmt_timing_ms(embed_ms, match_ms, total_ms)}\n"
                )
                return jsonify({
                    "error": "OPDMismatch",
                    "message": "Tenaga Non-ASN hanya dapat melakukan presensi pada perangkat Kiosk instansinya sendiri."
                }), 403

            # Update statistik device
            device.last_activity = get_wib_time()
            device.transaction_count = (device.transaction_count or 0) + 1

            # ── OFFLINE-READY: Accept local_timestamp from Store-and-Forward ──
            is_offline_sync = False
            local_ts_raw = request.form.get('local_timestamp')
            if local_ts_raw:
                try:
                    parsed_ts = datetime.fromisoformat(local_ts_raw.replace('Z', '+00:00'))
                    wib = pytz.timezone('Asia/Jakarta')
                    if parsed_ts.tzinfo is None:
                        now = wib.localize(parsed_ts)
                    else:
                        now = parsed_ts.astimezone(wib)
                    is_offline_sync = True
                    print(f"📶 [OFFLINE-SYNC] Using local_timestamp: {now.strftime('%Y-%m-%d %H:%M:%S')} (from kiosk)")
                except Exception as ts_err:
                    print(f"⚠️ [OFFLINE-SYNC] Invalid local_timestamp '{local_ts_raw}': {ts_err} — fallback to server time")
                    now = get_wib_time()
            else:
                now = get_wib_time()

            today = now.date()
            yesterday = today - timedelta(days=1)
            ct = now.time()
            attendance_id = best_nip
            status_absen = None
            tanggal_tugas = today
            active_shift = None
            TargetPresensiModel = PresensiNonAsn if is_non_asn_user else PresensiAsn
            identity_col = PresensiNonAsn.nik if is_non_asn_user else PresensiAsn.nip

            # ── RULE 2: OVERNIGHT PARADOX (Cek Shift Lintas Hari Kemarin Terlebih Dahulu) ──
            shift_yesterday = _resolve_active_shift(user, yesterday)
            if shift_yesterday.get("is_lintas_hari") and (
                shift_yesterday["mulai_scan_pulang"] <= ct <= shift_yesterday["akhir_scan_pulang"]
            ):
                in_yesterday = TargetPresensiModel.query.filter(
                    identity_col == attendance_id,
                    TargetPresensiModel.tipe_absen == "IN",
                    TargetPresensiModel.tanggal_tugas == yesterday
                ).first()
                if in_yesterday or shift_yesterday.get("source") == "ROSTER":
                    status_absen = "OUT"
                    tanggal_tugas = yesterday
                    active_shift = shift_yesterday

            # ── Evaluasi Shift Hari Ini jika bukan kepulangan shift malam kemarin ──
            if status_absen is None:
                active_shift = _resolve_active_shift(user, today)
                tanggal_tugas = today

                # ── RULE 5: RELOKASI VALIDASI HARI LIBUR SETELAH WAJAH & SHIFT DIKETAHUI ──
                is_hol, hol_reason, hol_label = _check_date_holiday(today)
                if is_hol and not active_shift.get("abaikan_libur", False):
                    try:
                        if os.path.exists(image_path): os.remove(image_path)
                    except Exception: pass
                    total_ms = _elapsed_ms(t_req)
                    print(
                        f"\n🚫 [PREDICT] [MODE:{EMBEDDING_STORAGE_MODE}] DITOLAK — {hol_label} | "
                        f"Pegawai: {user.nama_lengkap} (ID: {best_nip}) | Centroid: {similarity_pct}% | "
                        f"Shift: {active_shift['nama_shift']} (abaikan_libur=False) | "
                        f"Kecepatan: {_fmt_timing_ms(embed_ms, match_ms, total_ms)}\n"
                    )
                    return jsonify({
                        "error": f"Presensi ditolak: {hol_label}.",
                        "reason": hol_reason,
                        "holiday_name": hol_label
                    }), 403

                # Evaluasi Jendela Scan Masuk vs Pulang pada Shift Aktif
                if active_shift["mulai_scan_masuk"] <= ct <= active_shift["akhir_scan_masuk"]:
                    status_absen = "IN"
                elif (not active_shift.get("is_lintas_hari")) and (
                    active_shift["mulai_scan_pulang"] <= ct <= active_shift["akhir_scan_pulang"]
                ):
                    status_absen = "OUT"
                else:
                    try:
                        if os.path.exists(image_path): os.remove(image_path)
                    except Exception: pass
                    total_ms = _elapsed_ms(t_req)
                    print(
                        f"\n🟡 [FACE-AI] [MODE:{EMBEDDING_STORAGE_MODE}] OUT OF HOURS: {user.nama_lengkap} (ID: {best_nip}) | "
                        f"Centroid: {similarity_pct}% | Shift: {active_shift['nama_shift']} | Waktu: {now.strftime('%H:%M:%S')} | "
                        f"Kecepatan: {_fmt_timing_ms(embed_ms, match_ms, total_ms)}\n"
                    )
                    return jsonify({
                        "message": (
                            f"Maaf {user.nama_lengkap}, sekarang di luar jam presensi {active_shift['nama_shift']} "
                            f"(Scan Masuk: {active_shift['mulai_scan_masuk_str']}-{active_shift['akhir_scan_masuk_str']}, "
                            f"Scan Pulang: {active_shift['mulai_scan_pulang_str']}-{active_shift['akhir_scan_pulang_str']})."
                        )
                    }), 403

            # 2. Validasi Duplikat berdasarkan (nip/nik, tanggal_tugas, tipe_absen)
            existing_log = TargetPresensiModel.query.filter(
                identity_col == attendance_id,
                TargetPresensiModel.tipe_absen == status_absen,
                TargetPresensiModel.tanggal_tugas == tanggal_tugas
            ).first()

            if existing_log:
                try:
                    if os.path.exists(image_path): os.remove(image_path)
                except Exception: pass
                status_label = "Masuk" if status_absen == "IN" else "Pulang"
                waktu_sebelumnya = existing_log.waktu_scan.strftime("%H:%M:%S") if existing_log.waktu_scan else "-"
                tgl_str = tanggal_tugas.strftime("%d-%m-%Y")
                total_ms = _elapsed_ms(t_req)
                print(
                    f"\n🟡 [FACE-AI] [MODE:{EMBEDDING_STORAGE_MODE}] DUPLICATE: {user.nama_lengkap} (ID: {best_nip}) | "
                    f"Centroid: {similarity_pct}% | Mean: {mean_pct}% | Max: {max_pct}% | Sudah {status_absen} untuk {tanggal_tugas}\n"
                    f"   ↳ Kecepatan: {_fmt_timing_ms(embed_ms, match_ms, total_ms)}\n"
                )
                return jsonify({
                    "error": "DUPLICATE_ATTENDANCE",
                    "is_duplicate": True,
                    "nip": best_nip,
                    "name": user.nama_lengkap,
                    "tipe_absen": status_absen,
                    "status": f"Presensi {status_absen} Sudah Tercatat",
                    "waktu": waktu_sebelumnya,
                    "tanggal_tugas": tgl_str,
                    "message": f"{user.nama_lengkap} sudah melakukan presensi {status_label} pada pukul {waktu_sebelumnya} ({tgl_str}).",
                }), 400

            # 3. RULE 3: Hitung Keterlambatan Terpusat (Grace Period = jam_masuk + menit_toleransi)
            status_kehadiran = "ON_TIME"
            keterlambatan_menit = 0

            if status_absen == "IN":
                batas_t = active_shift["batas_masuk"]
                batas_dt = now.replace(hour=batas_t.hour, minute=batas_t.minute, second=batas_t.second, microsecond=0)
                if now > batas_dt:
                    status_kehadiran = "LATE"
                    delta = now - batas_dt
                    keterlambatan_menit = int(delta.total_seconds() // 60)

            # 4. Kompresi Foto Bukti Presensi (WebP ~30 KB) & Simpan ke Tabel Spesifik (presensi_asn vs presensi_non_asn)
            foto_url = _save_presensi_photo_webp(image_path, attendance_id, status_absen, now)
            try:
                if os.path.exists(image_path):
                    os.remove(image_path)
            except Exception:
                pass

            if is_non_asn_user:
                new_log = PresensiNonAsn(
                    non_asn_id=user.id,
                    nik=user.nik,
                    nama_lengkap=user.nama_lengkap,
                    opd_id=user.opd_id,
                    jam_kerja_id=active_shift.get("id"),
                    tanggal_tugas=tanggal_tugas,
                    waktu_scan=now,
                    tipe_absen=status_absen,
                    status_kehadiran=status_kehadiran,
                    keterlambatan_menit=keterlambatan_menit,
                    device_sn=device_klien_sn,
                    foto_presensi=foto_url,
                )
            else:
                new_log = PresensiAsn(
                    user_id=user.id,
                    nip=user.nip,
                    user_pin=user.pin,
                    nama_lengkap=user.nama_lengkap,
                    opd_id=user.opd_id or device.opd_id,
                    jam_kerja_id=active_shift.get("id"),
                    tanggal_tugas=tanggal_tugas,
                    waktu_scan=now,
                    tipe_absen=status_absen,
                    status_kehadiran=status_kehadiran,
                    keterlambatan_menit=keterlambatan_menit,
                    device_sn=device_klien_sn,
                    foto_presensi=foto_url,
                    spot_sync_status='pending',
                )
            db.session.add(new_log)
            db.session.commit()

            # Trigger non-blocking SPOT push for ASN attendance if configured
            if not is_non_asn_user:
                try:
                    from api.spot_sync import push_attlog_to_spot_safe
                    push_attlog_to_spot_safe(new_log)
                except Exception as spot_err:
                    print(f"⚠️ [SPOT-SYNC] Peringatan sinkronisasi SPOT: {spot_err}")

            late_info = f" | Terlambat: {keterlambatan_menit} menit" if status_kehadiran == "LATE" else ""
            sync_tag = " [OFFLINE-SYNC]" if is_offline_sync else ""
            total_ms = _elapsed_ms(t_req)
            print(
                f"\n🟢 [FACE-AI]{sync_tag} [MODE:{EMBEDDING_STORAGE_MODE}] MATCH: {best_name} (NIP: {best_nip}) | "
                f"Shift: {active_shift['nama_shift']} (Tugas: {tanggal_tugas}) | "
                f"Centroid: {similarity_pct}% | Mean: {mean_pct}% | Max: {max_pct}% | Gap: {gap_pct}% | "
                f"Evaluated: {match_res['evaluated']} | Status: {status_absen} | {status_kehadiran}{late_info}\n"
                f"   ↳ Kecepatan: {_fmt_timing_ms(embed_ms, match_ms, total_ms)} | Waktu: {now.strftime('%H:%M:%S')} | Device: {device_klien_sn} | AttendanceID: {attendance_id} | Foto: {foto_url or '-'}\n"
            )
            
            return jsonify({
                "nip": best_nip,
                "name": best_name,
                "status": f"Presensi {status_absen} Berhasil",
                "status_kehadiran": status_kehadiran,
                "keterlambatan_menit": keterlambatan_menit,
                "waktu": now.strftime("%H:%M:%S"),
                "tanggal_tugas": tanggal_tugas.strftime("%Y-%m-%d"),
                "nama_shift": active_shift["nama_shift"],
                "foto_presensi": foto_url,
                "is_offline_sync": is_offline_sync
            }), 200

    # ── STRICT REJECTION: Wajah tidak dikenali atau gagal multi-gate ──
    try:
        if os.path.exists(image_path):
            os.remove(image_path)
    except Exception:
        pass
    total_ms = _elapsed_ms(t_req)
    print(
        f"\n🔴 [FACE-AI] [MODE:{EMBEDDING_STORAGE_MODE}] UNKNOWN FACE ({match_res['reason']}) | "
        f"Centroid: {similarity_pct}% (Min: {round(THRESHOLD * 100, 1)}%) | "
        f"Mean: {mean_pct}% (Min: {round(FACE_MEAN_THRESHOLD * 100, 1)}%) | Max: {max_pct}% | "
        f"Gap: {gap_pct}% (Min: {round(FACE_MARGIN_GAP * 100, 1)}%) | Evaluated: {match_res['evaluated']}\n"
        f"   ↳ Kecepatan: {_fmt_timing_ms(embed_ms, match_ms, total_ms)}"
    )
    if top1:
        print(f"   ↳ Top1: {top1['name']} ({top1['nip']})")
    if top2:
        print(f"   ↳ Top2: {top2['name']} ({top2['nip']}) | Centroid: {round(top2['centroid'] * 100, 1)}%\n")
    else:
        print("   ↳ Tidak ada kandidat kedua atau database OPD kosong\n")

    return jsonify({
        "error": "UNKNOWN_FACE",
        "message": "Wajah tidak dikenali atau di bawah ambang batas kemiripan. Silakan coba lagi.",
        "similarity": similarity_pct,
    }), 401

# ==========================================
# 3b. BIOMETRIC ADMIN UNLOCK (Face-based Kiosk Unlock)
# ==========================================
@api_blueprint.route('/predict/unlock', methods=['POST'])
def predict_unlock():
    """
    Biometric Admin Verification — Admin scan wajah untuk unlock menu kiosk.
    
    Flow:
      1. Admin scan wajah di kiosk
      2. Server identifikasi wajah (MTCNN + FaceNet)
      3. Cek apakah user adalah admin (super_admin atau admin_opd)
      4. Jika admin_opd, cek apakah OPD admin cocok dengan OPD device
      5. Return unlock=true jika semua validasi pass
    
    Request: multipart/form-data
      - photo: file foto wajah
      - device_sn: serial number device kiosk
    """
    if 'photo' not in request.files:
        return jsonify({"error": "Foto wajah wajib disertakan."}), 400

    t_req = time.perf_counter()

    device_sn = request.form.get('device_sn', '')
    if not device_sn:
        return jsonify({"error": "Device SN wajib disertakan."}), 400

    # --- Validasi Device (DeviceUnbound check) ---
    device = Device.query.get(device_sn)
    if not device or not device.verified or device.opd_id is None:
        return jsonify({
            "error": "DeviceUnbound",
            "message": "Perangkat telah diputus aksesnya oleh server. Silakan aktivasi ulang."
        }), 403

    # --- Face Recognition Pipeline ---
    photo = request.files['photo']
    if not allowed_file(photo.filename):
        return jsonify({"error": "Format file tidak valid."}), 400

    temp_filename = f"{uuid4().hex}.jpg"
    image_path = os.path.join(TEMP_DIR, temp_filename)
    photo.save(image_path)

    t_emb = time.perf_counter()
    test_embedding = get_embedding(image_path, allow_fallback=False)
    embed_ms = _elapsed_ms(t_emb)
    try:
        if os.path.exists(image_path):
            os.remove(image_path)
    except Exception:
        pass

    if test_embedding is None:
        total_ms = _elapsed_ms(t_req)
        print(
            f"\n🔴 [UNLOCK] [MODE:{EMBEDDING_STORAGE_MODE}] NO_FACE_DETECTED | Device: {device_sn} | "
            f"Kecepatan: {_fmt_timing_ms(embed_ms=embed_ms, total_ms=total_ms)}\n"
        )
        return jsonify({"error": "Wajah tidak terdeteksi. Pastikan wajah terlihat jelas."}), 400

    # --- Cari kecocokan HANYA di antara Admin yang berhak meng-unlock device ini ---
    admin_query = User.query.filter(User.role.in_(['super_admin', 'admin_opd']))
    if device.opd_id:
        admin_query = admin_query.filter(
            (User.role == 'super_admin') | (User.opd_id == device.opd_id)
        )
    eligible_admins = {u.nip: u for u in admin_query.all() if u.nip}

    t_match = time.perf_counter()
    match_res = _match_face_multi_gate(
        test_embedding,
        candidate_ids=list(eligible_admins.keys()),
        centroid_threshold=THRESHOLD,
        mean_threshold=0.70,
        margin_gap=FACE_MARGIN_GAP,
        require_margin=False,
        allow_admin_dir_fallback=True,
    )
    match_ms = _elapsed_ms(t_match)
    top1 = match_res["top1"]
    best_nip = top1["nip"] if top1 else "unknown"
    best_name = eligible_admins[best_nip].nama_lengkap if best_nip in eligible_admins else "unknown"
    similarity_pct, mean_pct, max_pct, _gap_pct = _extract_score_pcts(match_res)
    total_ms = _elapsed_ms(t_req)

    # --- Threshold Check ---
    if not match_res["matched"] or best_nip not in eligible_admins:
        print(
            f"\n🔒 [UNLOCK] [MODE:{EMBEDDING_STORAGE_MODE}] GAGAL ({match_res['reason']}) | "
            f"Centroid: {similarity_pct}% | Mean: {mean_pct}% | Max: {max_pct}% | "
            f"Closest: {best_name} ({best_nip}) | Evaluated: {match_res['evaluated']}/{len(eligible_admins)} | "
            f"Device: {device_sn} (OPD: {device.opd_id})\n"
            f"   ↳ Kecepatan: {_fmt_timing_ms(embed_ms, match_ms, total_ms)}\n"
        )
        return jsonify({"unlock": False, "error": "Wajah Admin tidak dikenali atau di bawah batas kemiripan."}), 401

    # User sudah dipastikan eligible admin dari query di atas
    user = eligible_admins[best_nip]
    if user.role == 'super_admin':
        print(
            f"\n🔓 [UNLOCK] [MODE:{EMBEDDING_STORAGE_MODE}] OK - Super Admin: {user.nama_lengkap} ({user.nip}) | "
            f"Centroid: {similarity_pct}% | Mean: {mean_pct}% | Max: {max_pct}% | Device: {device_sn}\n"
            f"   ↳ Kecepatan: {_fmt_timing_ms(embed_ms, match_ms, total_ms)}\n"
        )
        return jsonify({
            "unlock": True,
            "role": "super_admin",
            "name": user.nama_lengkap,
            "nip": user.nip,
            "similarity": similarity_pct,
        }), 200

    if user.role == 'admin_opd':
        opd_name = user.opd.nama_opd if user.opd else "-"
        print(
            f"\n🔓 [UNLOCK] [MODE:{EMBEDDING_STORAGE_MODE}] OK - Admin OPD: {user.nama_lengkap} ({user.nip} | {opd_name}) | "
            f"Centroid: {similarity_pct}% | Mean: {mean_pct}% | Max: {max_pct}% | Device: {device_sn}\n"
            f"   ↳ Kecepatan: {_fmt_timing_ms(embed_ms, match_ms, total_ms)}\n"
        )
        return jsonify({
            "unlock": True,
            "role": "admin_opd",
            "name": user.nama_lengkap,
            "nip": user.nip,
            "opd_id": user.opd_id,
            "similarity": similarity_pct,
        }), 200

    print(
        f"\n🔒 [UNLOCK] [MODE:{EMBEDDING_STORAGE_MODE}] DITOLAK - {user.nama_lengkap} ({user.nip}) bukan Admin | "
        f"Device: {device_sn} | Kecepatan: {_fmt_timing_ms(embed_ms, match_ms, total_ms)}\n"
    )
    return jsonify({"unlock": False, "error": "Akses khusus Admin."}), 403

# ==========================================
# 4. DASHBOARD & MANAGE ASN (PERBAIKAN user_pin)
# ==========================================
def _is_employee_account(u):
    """Exclude pure web-operator login accounts (e.g. email in user_nip without face registration)."""
    if u is None:
        return False
    nip_val = (u.nip or '').strip()
    if '@' in nip_val and not u.is_face_registered:
        return False
    return True


@api_blueprint.route('/report', methods=['GET'])
@token_required
def get_report(current_user):
    from models import DataPegawai, HariLiburCustom

    # --- Query Parameters ---
    start_date_str = request.args.get('start_date')
    end_date_str = request.args.get('end_date')
    page = request.args.get('page', 1, type=int)
    limit = request.args.get('limit', 20, type=int)
    search_query = request.args.get('search_name', '', type=str).strip()
    status_filter = request.args.get('status_filter', '', type=str).strip().upper()
    kegiatan_id_filter = request.args.get('kegiatan_id', type=int)
    role_filter = request.args.get('role', '', type=str).lower()
    opd_id_filter = request.args.get('opd_id', type=int)
    jam_kerja_id_filter = request.args.get('jam_kerja_id', type=int)

    if role_filter == 'asn':
        target_roles = ['asn', 'admin_opd', 'super_admin']
    elif role_filter == 'non_asn':
        target_roles = ['non_asn']
    elif role_filter:
        target_roles = [role_filter]
    else:
        target_roles = None

    effective_opd_id = current_user.opd_id if current_user.role == 'admin_opd' else opd_id_filter

    now_wib = get_wib_time()
    today = now_wib.date()
    now_time = now_wib.time()
    try:
        start_date = datetime.strptime(start_date_str, '%Y-%m-%d').date() if start_date_str else today
        end_date = datetime.strptime(end_date_str, '%Y-%m-%d').date() if end_date_str else today
    except ValueError:
        return jsonify({"error": "Format tanggal tidak valid. Gunakan YYYY-MM-DD."}), 400

    if start_date > end_date:
        return jsonify({"error": "start_date tidak boleh lebih besar dari end_date."}), 400
    if (end_date - start_date).days > 93:
        return jsonify({"error": "Rentang tanggal maksimum 93 hari."}), 400

    # Pre-load shifts & roster in date range for O(1) lookup
    shifts_by_id = {s.id: s for s in MasterJamKerja.query.all()}
    global_fallback_shift = _get_global_fallback_shift_dict()

    roster_rows = RosterJadwalShift.query.filter(
        RosterJadwalShift.tanggal >= start_date,
        RosterJadwalShift.tanggal <= end_date
    ).all()
    roster_lookup = {}
    for r in roster_rows:
        if r.user_id is not None:
            roster_lookup[('asn', r.user_id, r.tanggal)] = r
            roster_lookup[(r.user_id, r.tanggal)] = r
        if r.non_asn_id is not None:
            roster_lookup[('non_asn', r.non_asn_id, r.tanggal)] = r

    # RULE 4: Pre-load PresensiKegiatan (Dinas Luar Override) in date range
    kegiatan_logs = db.session.query(PresensiKegiatan, JadwalKegiatan).join(
        JadwalKegiatan, PresensiKegiatan.kegiatan_id == JadwalKegiatan.id
    ).filter(
        db.func.date(PresensiKegiatan.waktu_scan) >= start_date,
        db.func.date(PresensiKegiatan.waktu_scan) <= end_date,
    ).all()
    dinas_luar_lookup = {}
    for pk, kg in kegiatan_logs:
        d_key = (pk.nip, pk.waktu_scan.date())
        if d_key not in dinas_luar_lookup:
            dinas_luar_lookup[d_key] = (pk, kg)

    include_asn = role_filter != 'non_asn'
    include_non_asn = role_filter in ('', 'non_asn')

    # Pre-load populasi pegawai ASN & Non-ASN untuk lookup O(1) dan pembuatan baris virtual
    asn_q = UserAsn.query
    non_asn_q = UserNonAsn.query
    if effective_opd_id:
        asn_q = asn_q.filter_by(opd_id=effective_opd_id)
        non_asn_q = non_asn_q.filter_by(opd_id=effective_opd_id)
    if target_roles and role_filter not in ('asn', 'non_asn'):
        asn_q = asn_q.filter(UserAsn.role.in_(target_roles))

    known_asn_users = [u for u in asn_q.all() if _is_employee_account(u)] if include_asn else []
    known_non_asn_users = list(non_asn_q.all()) if include_non_asn else []
    known_users = known_asn_users + known_non_asn_users

    user_by_identity = {}
    for u in known_asn_users:
        user_by_identity[u.nip] = u
        if u.pin:
            user_by_identity[u.pin] = u
    for u in known_non_asn_users:
        user_by_identity[u.nik] = u

    # ────────────────────────────────────────────────────────
    # STEP 1: Ambil log presensi dari presensi_asn dan/atau presensi_non_asn
    # ────────────────────────────────────────────────────────
    all_logs = []
    if include_asn:
        pa_q = PresensiAsn.query.filter(
            PresensiAsn.tanggal_tugas >= start_date,
            PresensiAsn.tanggal_tugas <= end_date,
        )
        if effective_opd_id:
            pa_q = pa_q.filter(PresensiAsn.opd_id == effective_opd_id)
        all_logs.extend(pa_q.all())

    if include_non_asn:
        pna_q = PresensiNonAsn.query.filter(
            PresensiNonAsn.tanggal_tugas >= start_date,
            PresensiNonAsn.tanggal_tugas <= end_date,
        )
        if effective_opd_id:
            pna_q = pna_q.filter(PresensiNonAsn.opd_id == effective_opd_id)
        all_logs.extend(pna_q.all())

    opds_by_id = {o.id: o.nama_opd for o in MasterOpd.query.all()}
    mesin_by_sn = {m.sn: m.nama_lokasi for m in SnMesin.query.all()}

    # ────────────────────────────────────────────────────────
    # STEP 2 & 3: Index logs by (identity_nip_or_nik, tanggal_tugas) and group IN/OUT
    # ────────────────────────────────────────────────────────
    logs_index = {}
    for log in all_logs:
        log_id_str = log.nik if isinstance(log, PresensiNonAsn) else log.nip
        log_duty_date = log.tanggal_tugas if log.tanggal_tugas else log.waktu_scan.date()
        key = (log_id_str, log_duty_date)
        logs_index.setdefault(key, []).append(log)

    existing_keys = set(logs_index.keys())
    report_data = []
    for (ident_key, log_date), logs in logs_index.items():
        sample_log = logs[0]
        is_na_log = isinstance(sample_log, PresensiNonAsn)
        user_obj = user_by_identity.get(ident_key)
        if not user_obj:
            user_obj = (
                UserNonAsn.query.filter_by(nik=ident_key).first()
                if is_na_log
                else UserAsn.query.filter_by(nip=ident_key).first()
            )
            if user_obj:
                user_by_identity[ident_key] = user_obj

        if user_obj and getattr(user_obj, 'pin', None):
            existing_keys.add((user_obj.pin, log_date))

        row_role = 'non_asn' if is_na_log else (user_obj.role if user_obj else 'asn')
        row_opd_id = sample_log.opd_id or (user_obj.opd_id if user_obj else None)
        row_opd_nama = opds_by_id.get(row_opd_id)
        row_nama = sample_log.nama_lengkap or (user_obj.nama_lengkap if user_obj else ident_key)

        in_logs = [l for l in logs if l.tipe_absen == 'IN']
        out_logs = [l for l in logs if l.tipe_absen == 'OUT']

        earliest_in = min(in_logs, key=lambda l: l.waktu_scan) if in_logs else None
        latest_out = max(out_logs, key=lambda l: l.waktu_scan) if out_logs else None

        recorded_shift_id = (
            (earliest_in.jam_kerja_id if earliest_in and earliest_in.jam_kerja_id else None)
            or (latest_out.jam_kerja_id if latest_out and latest_out.jam_kerja_id else None)
        )
        if recorded_shift_id and recorded_shift_id in shifts_by_id:
            active_shift = _shift_model_to_dict(shifts_by_id[recorded_shift_id], source="RECORDED")
        else:
            active_shift = _resolve_active_shift(
                user_obj, log_date, roster_lookup=roster_lookup,
                shifts_by_id=shifts_by_id, global_fallback=global_fallback_shift
            )

        # RULE 1: Cut-Off Lupa Absen Pulang (MISSING_OUT vs WORKING)
        if latest_out:
            status_keluar = "CHECKED_OUT"
        else:
            if log_date < today:
                if active_shift["is_lintas_hari"] and log_date == (today - timedelta(days=1)) and now_time <= active_shift["akhir_scan_pulang"]:
                    status_keluar = "WORKING"
                else:
                    status_keluar = "MISSING_OUT"
            elif log_date == today:
                if not active_shift["is_lintas_hari"] and now_time > active_shift["akhir_scan_pulang"]:
                    status_keluar = "MISSING_OUT"
                else:
                    status_keluar = "WORKING"
            else:
                status_keluar = "MISSING"

        active_sn = earliest_in.device_sn if earliest_in else (latest_out.device_sn if latest_out else None)
        lokasi = mesin_by_sn.get(active_sn) if active_sn else None

        foto_masuk_url = getattr(earliest_in, 'foto_presensi', None) if earliest_in else None
        foto_keluar_url = getattr(latest_out, 'foto_presensi', None) if latest_out else None
        primary_foto_url = foto_masuk_url or foto_keluar_url

        primary_spot_row = latest_out or earliest_in
        spot_synced_dt = getattr(primary_spot_row, "spot_synced_at", None) if not is_na_log else None

        report_data.append({
            "nip": ident_key,
            "nama": row_nama,
            "role": row_role,
            "opd_id": row_opd_id,
            "nama_opd": row_opd_nama,
            "tanggal": log_date.strftime("%Y-%m-%d"),
            "jam_masuk": earliest_in.waktu_scan.strftime("%H:%M:%S") if earliest_in else None,
            "status_masuk": earliest_in.status_kehadiran if earliest_in else "ON_TIME",
            "keterlambatan_menit": (earliest_in.keterlambatan_menit or 0) if earliest_in else 0,
            "jam_keluar": latest_out.waktu_scan.strftime("%H:%M:%S") if latest_out else None,
            "status_keluar": status_keluar,
            "device_sn": active_sn,
            "nama_lokasi": lokasi,
            "foto_presensi": primary_foto_url,
            "foto_masuk": foto_masuk_url,
            "foto_keluar": foto_keluar_url,
            "jam_kerja_id": active_shift["id"],
            "nama_shift": active_shift["nama_shift"],
            "jam_baku": active_shift["jam_baku"],
            "is_lintas_hari": active_shift["is_lintas_hari"],
            "abaikan_libur": active_shift["abaikan_libur"],
            "sumber_jadwal": active_shift["source"],
            "is_dinas_luar": False,
            "nama_kegiatan": None,
            "spot_sync_status": None if is_na_log else getattr(primary_spot_row, "spot_sync_status", "pending"),
            "spot_synced_at": spot_synced_dt.strftime("%Y-%m-%d %H:%M:%S") if spot_synced_dt else None,
            "spot_response": None if is_na_log else getattr(primary_spot_row, "spot_response", None),
        })

    # ────────────────────────────────────────────────────────
    # STEP 4: Generate virtual rows (Dinas Luar Override or ABSENT) for ALL real employees
    # ────────────────────────────────────────────────────────
    id_holidays_cache = {}
    custom_holidays_in_range = HariLiburCustom.query.filter(
        HariLiburCustom.tanggal >= start_date,
        HariLiburCustom.tanggal <= end_date
    ).all()
    custom_holiday_map = {h.tanggal: h.keterangan for h in custom_holidays_in_range}

    current_date = start_date
    while current_date <= end_date:
        is_holiday, _, _ = _check_date_holiday(
            current_date, id_holidays_cache=id_holidays_cache, custom_holiday_map=custom_holiday_map
        )

        if current_date <= today:
            for u in known_users:
                attendance_id = u.nip
                if not attendance_id:
                    continue
                already_logged = (
                    (attendance_id, current_date) in existing_keys
                    or (u.pin and (u.pin, current_date) in existing_keys)
                )
                if already_logged:
                    continue

                active_shift = _resolve_active_shift(
                    u, current_date, roster_lookup=roster_lookup,
                    shifts_by_id=shifts_by_id, global_fallback=global_fallback_shift
                )

                # RULE 4: Hierarki Dinas Luar (Jadwal Kegiatan Override)
                dl_match = dinas_luar_lookup.get((u.nip, current_date))
                if dl_match:
                    pk, kg = dl_match
                    report_data.append({
                        "nip": u.nip,
                        "nama": u.nama_lengkap,
                        "role": u.role,
                        "opd_id": u.opd_id,
                        "nama_opd": opds_by_id.get(u.opd_id),
                        "tanggal": current_date.strftime("%Y-%m-%d"),
                        "jam_masuk": pk.waktu_scan.strftime("%H:%M:%S"),
                        "status_masuk": "ON_TIME",
                        "keterlambatan_menit": 0,
                        "jam_keluar": None,
                        "status_keluar": "DINAS_LUAR",
                        "device_sn": pk.device_sn,
                        "nama_lokasi": f"Dinas Luar: {kg.nama_kegiatan}",
                        "foto_presensi": None,
                        "foto_masuk": None,
                        "foto_keluar": None,
                        "jam_kerja_id": active_shift["id"],
                        "nama_shift": active_shift["nama_shift"],
                        "jam_baku": active_shift["jam_baku"],
                        "is_lintas_hari": active_shift["is_lintas_hari"],
                        "abaikan_libur": active_shift["abaikan_libur"],
                        "sumber_jadwal": "KEGIATAN",
                        "is_dinas_luar": True,
                        "nama_kegiatan": kg.nama_kegiatan,
                    })
                    continue

                should_work_today = (not is_holiday) or (
                    active_shift["abaikan_libur"] and active_shift["source"] == "ROSTER"
                )
                if should_work_today:
                    report_data.append({
                        "nip": u.nip,
                        "nama": u.nama_lengkap,
                        "role": u.role,
                        "opd_id": u.opd_id,
                        "nama_opd": opds_by_id.get(u.opd_id),
                        "tanggal": current_date.strftime("%Y-%m-%d"),
                        "jam_masuk": None,
                        "status_masuk": "ABSENT",
                        "keterlambatan_menit": 0,
                        "jam_keluar": None,
                        "status_keluar": "MISSING",
                        "device_sn": None,
                        "nama_lokasi": None,
                        "foto_presensi": None,
                        "foto_masuk": None,
                        "foto_keluar": None,
                        "jam_kerja_id": active_shift["id"],
                        "nama_shift": active_shift["nama_shift"],
                        "jam_baku": active_shift["jam_baku"],
                        "is_lintas_hari": active_shift["is_lintas_hari"],
                        "abaikan_libur": active_shift["abaikan_libur"],
                        "sumber_jadwal": active_shift["source"],
                        "is_dinas_luar": False,
                        "nama_kegiatan": None,
                    })
        current_date += timedelta(days=1)

    # ────────────────────────────────────────────────────────
    # STEP 5: Search & Shift filter
    # ────────────────────────────────────────────────────────
    if search_query:
        sq = search_query.lower()
        report_data = [
            r for r in report_data
            if sq in r['nama'].lower()
            or sq in str(r['nip']).lower()
            or sq in (r.get('nama_shift') or '').lower()
        ]

    if jam_kerja_id_filter:
        report_data = [r for r in report_data if r.get("jam_kerja_id") == jam_kerja_id_filter]

    # ────────────────────────────────────────────────────────
    # STEP 5.5: Global Summary Counts (across ALL matching records, BEFORE pagination & status_filter)
    # ────────────────────────────────────────────────────────
    summary = {
        "total": len(report_data),
        "on_time": sum(1 for r in report_data if r.get("status_masuk") == "ON_TIME"),
        "late": sum(1 for r in report_data if r.get("status_masuk") == "LATE"),
        "absent": sum(1 for r in report_data if r.get("status_masuk") == "ABSENT"),
        "checked_out": sum(1 for r in report_data if bool(r.get("jam_keluar")) or r.get("is_dinas_luar")),
        "missing_out": sum(1 for r in report_data if r.get("status_keluar") == "MISSING_OUT"),
    }

    # ────────────────────────────────────────────────────────
    # STEP 6: Status filter
    # ────────────────────────────────────────────────────────
    if status_filter:
        valid_statuses = ['ON_TIME', 'LATE', 'ABSENT', 'MISSING_OUT']
        if status_filter not in valid_statuses:
            return jsonify({"error": f"status_filter tidak valid. Gunakan: {', '.join(valid_statuses)}"}), 400
        if status_filter == 'MISSING_OUT':
            report_data = [r for r in report_data if r.get('status_keluar') == 'MISSING_OUT']
        else:
            report_data = [r for r in report_data if r['status_masuk'] == status_filter]

    # ────────────────────────────────────────────────────────
    # STEP 7: Sorting (tanggal desc, nama asc)
    # ────────────────────────────────────────────────────────
    report_data.sort(key=lambda x: x['nama'])
    report_data.sort(key=lambda x: x['tanggal'], reverse=True)

    # ────────────────────────────────────────────────────────
    # STEP 8: Pagination
    # ────────────────────────────────────────────────────────
    total_records = len(report_data)
    total_pages = math.ceil(total_records / limit) if total_records > 0 else 1
    page = max(1, min(page, total_pages))
    start_idx = (page - 1) * limit
    end_idx = start_idx + limit
    paginated_data = report_data[start_idx:end_idx]

    return jsonify({
        "data": paginated_data,
        "total_pages": total_pages,
        "current_page": page,
        "total_records": total_records,
        "summary": summary,
        "period": {
            "start_date": start_date.strftime("%Y-%m-%d"),
            "end_date": end_date.strftime("%Y-%m-%d"),
        }
    }), 200


@api_blueprint.route('/manage-asn', methods=['GET'])
@token_required
def get_manage_asn(current_user):
    today = get_wib_time().date()
    role_filter = request.args.get('role', '', type=str).lower()

    include_asn = role_filter != 'non_asn'
    include_non_asn = role_filter in ('', 'non_asn')

    users = []
    if include_asn:
        if current_user.role == 'super_admin':
            asn_users = [u for u in UserAsn.query.all() if _is_employee_account(u)]
        else:
            primary_users = UserAsn.query.filter_by(opd_id=current_user.opd_id).all()
            cross_nips = [a.user_nip for a in UserAksesOpd.query.filter_by(
                opd_id=current_user.opd_id, approval_status='approved'
            ).all()]
            cross_users = UserAsn.query.filter(
                UserAsn.nip.in_(cross_nips)
            ).all() if cross_nips else []

            seen_ids = set()
            asn_users = []
            for u in primary_users + cross_users:
                if u.id not in seen_ids and _is_employee_account(u):
                    seen_ids.add(u.id)
                    asn_users.append(u)

        if role_filter and role_filter not in ('asn', 'non_asn'):
            asn_users = [u for u in asn_users if u.role == role_filter]
        users.extend(asn_users)

    if include_non_asn:
        if current_user.role == 'super_admin':
            non_asn_users = UserNonAsn.query.all()
        else:
            non_asn_users = UserNonAsn.query.filter_by(opd_id=current_user.opd_id).all()
        users.extend(non_asn_users)

    shifts_by_id = {s.id: s for s in MasterJamKerja.query.all()}
    global_fallback_shift = _get_global_fallback_shift_dict()

    data_asn = []
    for user in users:
        is_na = isinstance(user, UserNonAsn)
        if is_na:
            logs_today = PresensiNonAsn.query.filter(
                PresensiNonAsn.nik == user.nik,
                PresensiNonAsn.tanggal_tugas == today
            ).all()
        else:
            logs_today = PresensiAsn.query.filter(
                PresensiAsn.nip == user.nip,
                PresensiAsn.tanggal_tugas == today
            ).all()

        status_hari_ini = "Belum Hadir"
        if logs_today:
            has_out = any(log.tipe_absen == 'OUT' for log in logs_today)
            has_in = any(log.tipe_absen == 'IN' for log in logs_today)
            if has_out:
                status_hari_ini = "Sudah Keluar"
            elif has_in:
                status_hari_ini = "Hadir"

        cross_opd_list = []
        if not is_na and user.nip:
            akses_records = UserAksesOpd.query.filter_by(user_nip=user.nip).all()
            for akses in akses_records:
                opd_target = MasterOpd.query.get(akses.opd_id)
                cross_opd_list.append({
                    "akses_id": akses.id,
                    "opd_id": akses.opd_id,
                    "opd_nama": opd_target.nama_opd if opd_target else "-",
                    "approval_status": akses.approval_status or "approved",
                })

        if current_user.role == 'super_admin':
            is_manageable = True
        else:
            is_manageable = (user.role in ('asn', 'non_asn') or (not is_na and user.id == current_user.id))

        default_shift = (
            _shift_model_to_dict(shifts_by_id[user.jam_kerja_id], source="DEFAULT_USER")
            if (user.jam_kerja_id and user.jam_kerja_id in shifts_by_id)
            else global_fallback_shift
        )

        data_asn.append({
            "id": user.id,
            "nip": user.nip,
            "nama": user.nama_lengkap,
            "role": user.role,
            "opd": user.opd.nama_opd if user.opd else "-",
            "opd_id": user.opd_id,
            "status_hari_ini": status_hari_ini,
            "is_face_registered": user.is_face_registered,
            "is_manageable": is_manageable,
            "cross_opd_privileges": cross_opd_list,
            "jam_kerja_id": user.jam_kerja_id,
            "nama_shift": default_shift["nama_shift"],
            "jam_baku": default_shift["jam_baku"],
            "is_lintas_hari": default_shift["is_lintas_hari"],
            "abaikan_libur": default_shift["abaikan_libur"],
        })

    return jsonify(data_asn), 200


@api_blueprint.route('/users/akses-opd/<int:akses_id>', methods=['DELETE'])
@token_required
def revoke_cross_opd(current_user, akses_id):
    """Revoke a cross-OPD access privilege by its ID."""
    if current_user.role not in ['admin_opd', 'super_admin']:
        return jsonify({"error": "Akses ditolak."}), 403

    akses = UserAksesOpd.query.get(akses_id)
    if not akses:
        return jsonify({"error": "Record akses OPD tidak ditemukan."}), 404

    # admin_opd hanya bisa revoke akses untuk OPD miliknya
    if current_user.role == 'admin_opd' and akses.opd_id != current_user.opd_id:
        return jsonify({"error": "Anda tidak berhak mencabut akses OPD ini."}), 403

    opd_target = MasterOpd.query.get(akses.opd_id)
    opd_nama = opd_target.nama_opd if opd_target else akses.opd_id
    user_nip = akses.user_nip

    db.session.delete(akses)
    catat_audit(
        current_user.id, "REVOKE_CROSS_OPD", "user_akses_opd",
        f"Mencabut akses OPD '{opd_nama}' dari NIP {user_nip}",
        target_record_id=str(akses_id)
    )

    return jsonify({"message": f"Akses OPD '{opd_nama}' untuk NIP {user_nip} berhasil dicabut."}), 200

# ==========================================
# 4b. SYSTEM SETTINGS & CUSTOM HOLIDAYS (Super Admin)
# ==========================================
@api_blueprint.route('/settings', methods=['GET'])
@token_required
def get_settings(current_user):
    if current_user.role != 'super_admin':
        return jsonify({"error": "Hanya Super Admin yang dapat mengakses pengaturan."}), 403

    defaults = {
        'JAM_MASUK_MULAI': ('06:00:00', 'Kiosk mulai menerima scan masuk'),
        'BATAS_TERLAMBAT': ('08:00:00', 'Lewat jam ini dianggap TERLAMBAT'),
        'JAM_MASUK_AKHIR': ('12:00:00', 'Kiosk berhenti menerima scan masuk'),
        'JAM_KELUAR_MULAI': ('15:00:00', 'Kiosk mulai menerima scan pulang'),
        'JAM_KELUAR_AKHIR': ('20:00:00', 'Kiosk berhenti menerima scan pulang'),
    }

    # Auto-seed missing default keys
    for k, (val, desc) in defaults.items():
        if not AppSetting.query.get(k):
            db.session.add(AppSetting(setting_key=k, setting_value=val, description=desc))
    db.session.commit()

    rows = AppSetting.query.all()
    return jsonify([{
        "key": r.setting_key,
        "value": r.setting_value,
        "description": r.description,
        "updated_at": r.updated_at.strftime("%Y-%m-%d %H:%M:%S") if r.updated_at else None
    } for r in rows]), 200

@api_blueprint.route('/settings', methods=['PUT'])
@token_required
def update_settings(current_user):
    if current_user.role != 'super_admin':
        return jsonify({"error": "Hanya Super Admin yang dapat mengubah pengaturan."}), 403
    data = request.get_json()
    if not data or not isinstance(data, dict):
        return jsonify({"error": "Body harus berupa JSON object {key: value, ...}"}), 400

    updated = []
    for key, value in data.items():
        row = AppSetting.query.get(key)
        if row:
            row.setting_value = str(value)
        else:
            row = AppSetting(setting_key=key, setting_value=str(value))
            db.session.add(row)
        updated.append(key)
    db.session.commit()
    return jsonify({"message": f"{len(updated)} pengaturan berhasil diperbarui.", "updated_keys": updated}), 200

@api_blueprint.route('/holidays', methods=['GET'])
@token_required
def get_holidays(current_user):
    if current_user.role != 'super_admin':
        return jsonify({"error": "Akses ditolak."}), 403
    rows = HariLiburCustom.query.order_by(HariLiburCustom.tanggal.desc()).all()
    return jsonify([{
        "id": r.id, "tanggal": r.tanggal.strftime("%Y-%m-%d"),
        "keterangan": r.keterangan,
        "created_at": r.created_at.strftime("%Y-%m-%d %H:%M:%S") if r.created_at else None
    } for r in rows]), 200

@api_blueprint.route('/holidays', methods=['POST'])
@token_required
def add_holiday(current_user):
    if current_user.role != 'super_admin':
        return jsonify({"error": "Akses ditolak."}), 403
    data = request.get_json()
    tanggal_str = data.get('tanggal')
    keterangan = data.get('keterangan', '').strip()
    if not tanggal_str or not keterangan:
        return jsonify({"error": "Field 'tanggal' dan 'keterangan' wajib diisi."}), 400
    try:
        tgl = datetime.strptime(tanggal_str, '%Y-%m-%d').date()
    except ValueError:
        return jsonify({"error": "Format tanggal tidak valid. Gunakan YYYY-MM-DD."}), 400

    existing = HariLiburCustom.query.filter_by(tanggal=tgl).first()
    if existing:
        return jsonify({"error": f"Tanggal {tanggal_str} sudah terdaftar sebagai hari libur."}), 409

    new_holiday = HariLiburCustom(tanggal=tgl, keterangan=keterangan)
    db.session.add(new_holiday)
    db.session.commit()
    return jsonify({"message": f"Hari libur '{keterangan}' pada {tanggal_str} berhasil ditambahkan.", "id": new_holiday.id}), 201

@api_blueprint.route('/holidays/<int:holiday_id>', methods=['DELETE'])
@token_required
def delete_holiday(current_user, holiday_id):
    if current_user.role != 'super_admin':
        return jsonify({"error": "Akses ditolak."}), 403
    h = HariLiburCustom.query.get(holiday_id)
    if not h:
        return jsonify({"error": "Data hari libur tidak ditemukan."}), 404
    keterangan = h.keterangan
    db.session.delete(h)
    db.session.commit()
    return jsonify({"message": f"Hari libur '{keterangan}' berhasil dihapus."}), 200

@api_blueprint.route('/users/<int:id>', methods=['DELETE'])
@token_required
def delete_user(current_user, id):
    if current_user.role not in ['admin_opd', 'super_admin']:
        return jsonify({"message": "Akses ditolak!"}), 403

    role_hint = request.args.get('role', '', type=str).lower()
    if role_hint == 'non_asn':
        user_to_delete = UserNonAsn.query.get(id)
    elif role_hint == 'asn':
        user_to_delete = UserAsn.query.get(id)
    else:
        user_to_delete = UserAsn.query.get(id) or UserNonAsn.query.get(id)

    if not user_to_delete:
        return jsonify({"message": "User tidak ditemukan!"}), 404
    if current_user.role == 'admin_opd' and current_user.opd_id != user_to_delete.opd_id:
        return jsonify({"message": "Akses ditolak! Pegawai ini bukan dari instansi Anda."}), 403

    is_na = isinstance(user_to_delete, UserNonAsn)
    nama_pegawai = user_to_delete.nama_lengkap
    identitas = user_to_delete.nik if is_na else user_to_delete.nip
    target_tbl = "users_non_asn" if is_na else "users_asn"
    label = "Non-ASN" if is_na else "ASN"

    FaceEmbedding.query.filter_by(identity_key=str(identitas)).delete(synchronize_session=False)
    db.session.delete(user_to_delete)
    catat_audit(
        current_user.id,
        "DELETE_USER",
        target_tbl,
        f"Menghapus {label} {nama_pegawai} ({identitas})",
        target_record_id=str(identitas),
        auto_commit=False,
    )
    db.session.commit()
    _remove_user_disk_face_dirs(str(identitas))
    invalidate_embedding_cache(str(identitas))

    return jsonify({"message": f"{label} {nama_pegawai} berhasil dihapus!"}), 200

# ==========================================
# 5. REGISTER Wajah (Cross-OPD + Mobile Support)
# ==========================================

# ==========================================
# BIOMETRIC RE-REGISTRATION HANDLER
# ==========================================
def _handle_biometric_reregistration(existing_user, target_opd, files, actor_id, source):
    """
    Menangani Re-Registrasi Wajah untuk pengguna yang sudah terdaftar di OPD yang sama.
    Tahap 1: Verifikasi biometrik bahwa wajah baru cocok (>= 70%) dengan wajah terdaftar.
             Jika cocok, minta konfirmasi dari pengguna (needs_confirmation: True).
    Tahap 2: Jika konfirmasi diberikan (confirm_reregister: True), perbarui data sample & embedding.
             Status approval langsung 'approved' (langsung aktif untuk presensi).
    """
    person_nip = existing_user.nip
    is_na = isinstance(existing_user, UserNonAsn)
    user_id_val = None if is_na else existing_user.id
    non_asn_id_val = existing_user.id if is_na else None
    write_disk = (EMBEDDING_STORAGE_MODE in ('disk', 'dual'))
    confirm_reregister = request.form.get('confirm_reregister', '').lower() in ('true', '1')

    known_embeddings = _EMBEDDING_CACHE.get_user_embeddings(person_nip)

    # Jika embedding belum ada sama sekali di sistem (misal data diimpor tanpa foto)
    if not known_embeddings:
        result, status = register_user_and_generate_embeddings(
            person_nip,
            existing_user.nama_lengkap,
            files,
            write_disk=write_disk,
        )
        if status != 200:
            return jsonify(result), status
        existing_user.is_face_registered = True
        existing_user.approval_status = 'approved'
        if EMBEDDING_STORAGE_MODE in ('dual', 'db'):
            _replace_user_face_embeddings(
                identity_key=person_nip,
                display_name=existing_user.nama_lengkap,
                embeddings=result['embeddings'],
                photo_paths=result.get('photo_paths'),
                user_id=user_id_val,
                non_asn_id=non_asn_id_val,
                source_type=f'reregister_{source}',
                source_scope='primary',
            )
        catat_audit(
            existing_user.id or actor_id or 1, "ENROLL_FACE_FIRST", "users",
            f"Perekaman wajah perdana {existing_user.nama_lengkap} (NIP: {person_nip}) via {source}",
            target_record_id=person_nip,
            auto_commit=False,
        )
        db.session.commit()
        invalidate_embedding_cache(person_nip)
        return jsonify({
            "message": f"Wajah perdana berhasil direkam untuk {existing_user.nama_lengkap} dan langsung aktif!",
            "nip": person_nip,
            "role": existing_user.role,
            "primary_opd": target_opd.nama_opd,
            "approval_status": "approved"
        }), 200

    # 1. Ekstrak embedding dari foto pertama yang diunggah untuk verifikasi kemiripan
    temp_filename = f"verify_{uuid4().hex}.jpg"
    temp_path = os.path.join(TEMP_DIR, temp_filename)
    files[0].save(temp_path)
    test_emb, candidates = get_embeddings(temp_path)
    if os.path.exists(temp_path):
        os.remove(temp_path)
    files[0].stream.seek(0)  # PENTING: reset stream agar foto bisa disimpan ulang

    if test_emb is None:
        return jsonify({"error": "Wajah tidak terdeteksi pada foto pendaftaran. Pastikan wajah terlihat jelas dan tegak."}), 400

    # Ambang batas verifikasi identitas re-registrasi: 0.70 (70.0%)
    similarity = compare_faces(test_emb, known_embeddings, 0.70, candidates)
    similarity_pct = float(round(similarity * 100, 1))

    # Wajah tidak cocok (< 70%): Tolak demi mencegah penimpaan wajah oleh orang lain
    if similarity < 0.70:
        print(f"⚠️ [RE-REGISTER] DITOLAK: NIP {person_nip} wajah tidak cocok (sim: {similarity_pct}%)")
        return jsonify({
            "error": f"Verifikasi Biometrik Gagal: Wajah yang dideteksi tidak cocok dengan data biometrik pemilik NIP ini (kemiripan: {similarity_pct}%). Pembaruan wajah ditolak demi keamanan akun."
        }), 403

    # TAHAP 1: Belum ada konfirmasi dari pengguna -> Tampilkan Reminder / Dialog Konfirmasi di Kiosk
    if not confirm_reregister:
        return jsonify({
            "needs_confirmation": True,
            "nip": person_nip,
            "name": existing_user.nama_lengkap,
            "similarity_pct": similarity_pct,
            "message": f"NIP {person_nip} sudah terdaftar atas nama {existing_user.nama_lengkap}. Wajah Anda terverifikasi cocok ({similarity_pct}%). Apakah Anda ingin memperbarui data sampel wajah Anda?"
        }), 200

    # TAHAP 2: Pengguna sudah konfirmasi -> Eksekusi pembaruan sampel & embedding
    _remove_user_disk_face_dirs(person_nip)

    result, status = register_user_and_generate_embeddings(
        person_nip,
        existing_user.nama_lengkap,
        files,
        write_disk=write_disk,
    )
    if status != 200:
        return jsonify(result), status

    existing_user.is_face_registered = True
    existing_user.approval_status = 'approved'  # Langsung aktif
    if EMBEDDING_STORAGE_MODE in ('dual', 'db'):
        _replace_user_face_embeddings(
            identity_key=person_nip,
            display_name=existing_user.nama_lengkap,
            embeddings=result['embeddings'],
            photo_paths=result.get('photo_paths'),
            user_id=user_id_val,
            non_asn_id=non_asn_id_val,
            source_type=f'reregister_{source}',
            source_scope='primary',
        )

    catat_audit(
        existing_user.id or actor_id or 1, "RE_REGISTER_FACE_KIOSK", "users",
        f"Re-registrasi wajah {existing_user.nama_lengkap} (NIP: {person_nip}) via {source} (kemiripan terverifikasi: {similarity_pct}%)",
        target_record_id=person_nip,
        auto_commit=False,
    )
    db.session.commit()
    invalidate_embedding_cache(person_nip)

    print(f"✅ [RE-REGISTER] SUKSES: Wajah {existing_user.nama_lengkap} ({person_nip}) diperbarui via {source} & langsung aktif.")
    return jsonify({
        "message": f"Data sampel wajah {existing_user.nama_lengkap} berhasil diperbarui dan langsung aktif untuk presensi!",
        "nip": person_nip,
        "role": existing_user.role,
        "primary_opd": target_opd.nama_opd,
        "approval_status": "approved",
        "is_reregister": True,
        "similarity_pct": similarity_pct
    }), 200


def _cleanup_orphan_face_files(person_id):
    """Hapus folder samples/ dan samples_embedding/ jika insert user baru ke DB gagal."""
    _remove_user_disk_face_dirs(person_id)
    invalidate_embedding_cache(str(person_id))


def _process_registration(person_nip, person_name, files, target_opd_id, source, actor_id=None, role='ASN'):
    """
    Logika inti registrasi wajah. Dipanggil oleh register_web (JWT) dan register_mobile (Device SN).
    
    Mendukung 2 mode:
      - ASN: Validasi NIP (18 digit) terhadap data_pegawai. Support cross-OPD.
      - NON_ASN: Bypass validasi master. NIK (16 digit) disimpan di kolom nip. Tanpa cross-OPD.
    
    3 Kondisi (ASN):
      A) User Baru -> Buat user + embedding + akses OPD
      B) User Ada, OPD Sama -> Tolak (sudah terdaftar)
      C) User Ada, OPD Beda -> Tambah akses lintas instansi (TANPA duplikat user/embedding)
    """
    initial_approval = 'approved' if source in ('web', 'kiosk') else 'pending'
    is_non_asn = (role.upper() == 'NON_ASN')

    # --- Validasi Target OPD ---
    target_opd = MasterOpd.query.get(target_opd_id)
    if not target_opd:
        return jsonify({"error": "Gagal: Instansi (OPD) tujuan tidak ditemukan."}), 404

    # =============================================
    # NON-ASN MODE: Disimpan di tabel spesifik users_non_asn
    # =============================================
    if is_non_asn:
        # Cek duplikat: apakah NIK sudah terdaftar di users_non_asn?
        existing_user = UserNonAsn.query.filter_by(nik=person_nip).first()
        if existing_user:
            if existing_user.opd_id == target_opd_id:
                return _handle_biometric_reregistration(existing_user, target_opd, files, actor_id, source)
            else:
                return jsonify({"error": "Gagal: NIK ini sudah terdaftar di instansi lain."}), 400

        # Generate face embeddings
        write_disk = (EMBEDDING_STORAGE_MODE in ('disk', 'dual'))
        result, status = register_user_and_generate_embeddings(
            person_nip,
            person_name,
            files,
            write_disk=write_disk,
        )
        if status != 200:
            return jsonify(result), status

        try:
            new_user = UserNonAsn(
                nik=person_nip,
                nama_lengkap=person_name,
                opd_id=target_opd_id,
                is_face_registered=True,
                approval_status=initial_approval
            )
            db.session.add(new_user)
            db.session.flush()

            if EMBEDDING_STORAGE_MODE in ('dual', 'db'):
                _replace_user_face_embeddings(
                    identity_key=person_nip,
                    display_name=person_name,
                    embeddings=result['embeddings'],
                    photo_paths=result.get('photo_paths'),
                    user_id=None,
                    non_asn_id=new_user.id,
                    source_type=f'register_{source}',
                    source_scope='primary',
                )

            if actor_id:
                catat_audit(
                    actor_id, "REGISTER_NON_ASN", "users_non_asn",
                    f"Mendaftarkan Non-ASN: {person_name} (NIK: {person_nip}) untuk OPD {target_opd.nama_opd} (source: {source})",
                    target_record_id=person_nip,
                    auto_commit=False
                )
            db.session.commit()
            invalidate_embedding_cache(person_nip)
        except IntegrityError as e:
            db.session.rollback()
            _cleanup_orphan_face_files(person_nip)
            print(f"❌ [NON-ASN] IntegrityError saat registrasi NIK {person_nip}: {e}")
            return jsonify({"error": "Gagal menyimpan data Non-ASN (konflik atau duplikasi data database)."}), 409
        except Exception as e:
            db.session.rollback()
            _cleanup_orphan_face_files(person_nip)
            print(f"❌ [NON-ASN] Error saat registrasi NIK {person_nip}: {e}")
            return jsonify({"error": "Terjadi kesalahan saat menyimpan data Non-ASN ke database."}), 500

        print(f"   ✅ [NON-ASN] {person_name} (NIK: {person_nip}) → {target_opd.nama_opd}")
        return jsonify({
            "message": f"Registrasi Non-ASN berhasil! {person_name} terdaftar di {target_opd.nama_opd}.",
            "nip": person_nip,
            "role": "non_asn",
            "primary_opd": target_opd.nama_opd,
            "approval_status": initial_approval
        }), 200

    # =============================================
    # ASN MODE: Strict validation against data_pegawai (disimpan di users_asn)
    # =============================================
    pegawai = DataPegawai.query.filter_by(nip=person_nip).first()
    if not pegawai:
        return jsonify({"error": "Gagal: NIP tidak ditemukan di Data Induk Pegawai. Sinkronkan data dari SPOT terlebih dahulu."}), 400

    # --- Cek apakah user ASN sudah ada di users_asn ---
    existing_user = UserAsn.query.filter_by(nip=person_nip).first()

    # =============================================
    # CONDITION A: User Baru (Belum ada di tabel users_asn)
    # =============================================
    if not existing_user:
        write_disk = (EMBEDDING_STORAGE_MODE in ('disk', 'dual'))
        result, status = register_user_and_generate_embeddings(
            person_nip,
            person_name,
            files,
            write_disk=write_disk,
        )
        if status != 200:
            return jsonify(result), status

        try:
            new_user = UserAsn(
                nip=person_nip,
                pin=pegawai.pin,
                nama_lengkap=person_name,
                role='asn',
                opd_id=target_opd_id,
                is_face_registered=True,
                approval_status=initial_approval
            )
            db.session.add(new_user)
            db.session.flush()  # Pastikan row users_asn sudah ter-insert sebelum UserAksesOpd & FaceEmbedding merujuk FK users_asn.user_id

            akses_baru = UserAksesOpd(
                user_nip=new_user.nip,
                opd_id=target_opd_id,
                approval_status=initial_approval
            )
            db.session.add(akses_baru)

            if EMBEDDING_STORAGE_MODE in ('dual', 'db'):
                _replace_user_face_embeddings(
                    identity_key=person_nip,
                    display_name=person_name,
                    embeddings=result['embeddings'],
                    photo_paths=result.get('photo_paths'),
                    user_id=new_user.id,
                    non_asn_id=None,
                    source_type=f'register_{source}',
                    source_scope='primary',
                )

            if actor_id:
                catat_audit(
                    actor_id, "REGISTER_ASN", "users_asn",
                    f"Mendaftarkan wajah ASN baru: {person_name} untuk OPD {target_opd.nama_opd} (source: {source})",
                    target_record_id=person_nip,
                    auto_commit=False
                )
            db.session.commit()
            invalidate_embedding_cache(person_nip)
        except IntegrityError as e:
            db.session.rollback()
            _cleanup_orphan_face_files(person_nip)
            print(f"❌ [ASN] IntegrityError saat registrasi NIP {person_nip}: {e}")
            return jsonify({"error": "Gagal menyimpan registrasi ASN karena konflik integritas database."}), 409
        except Exception as e:
            db.session.rollback()
            _cleanup_orphan_face_files(person_nip)
            print(f"❌ [ASN] Error saat registrasi NIP {person_nip}: {e}")
            return jsonify({"error": "Terjadi kesalahan saat menyimpan data registrasi ASN ke database."}), 500

        msg = f"Registrasi berhasil! {person_name} terdaftar di {target_opd.nama_opd}."
        if initial_approval == 'pending':
            msg += " Akun menunggu persetujuan Admin sebelum bisa digunakan untuk presensi."

        return jsonify({
            "message": msg,
            "nip": person_nip,
            "role": "asn",
            "primary_opd": target_opd.nama_opd,
            "approval_status": initial_approval
        }), 200

    # =============================================
    # CONDITION B: User Sudah Ada, OPD Sama → Biometric Re-Registration
    # =============================================
    if existing_user.opd_id == target_opd_id:
        return _handle_biometric_reregistration(existing_user, target_opd, files, actor_id, source)

    # Cek juga di tabel akses lintas instansi
    existing_akses = UserAksesOpd.query.filter_by(
        user_nip=person_nip,
        opd_id=target_opd_id
    ).first()

    if existing_akses:
        return jsonify({
            "error": "Gagal: Akses lintas instansi sudah terdaftar di OPD ini."
        }), 400

    # =============================================
    # CONDITION C: User Ada, OPD Beda → Cross-OPD Access
    # (TIDAK membuat user baru, TIDAK re-generate embedding)
    # =============================================
    akses_lintas = UserAksesOpd(
        user_nip=person_nip,
        opd_id=target_opd_id,
        approval_status=initial_approval
    )
    db.session.add(akses_lintas)

    primary_opd = MasterOpd.query.get(existing_user.opd_id)
    primary_opd_name = primary_opd.nama_opd if primary_opd else "-"

    if actor_id:
        catat_audit(
            actor_id, "CROSS_OPD_REGISTER", "user_akses_opd",
            f"ASN {person_name} menambahkan akses lintas instansi ke {target_opd.nama_opd} (source: {source})",
            auto_commit=False
        )
    db.session.commit()

    msg = f"Akses lintas instansi berhasil ditambahkan ke {target_opd.nama_opd}. Instansi utama tetap {primary_opd_name}."
    if initial_approval == 'pending':
        msg += " Akses menunggu persetujuan Admin."

    return jsonify({
        "message": msg,
        "nip": person_nip,
        "primary_opd": primary_opd_name,
        "new_access_opd": target_opd.nama_opd,
        "approval_status": initial_approval
    }), 200


# --- Route A: Registrasi dari Web Dashboard (JWT Required) ---
@api_blueprint.route('/register', methods=['POST'])
@token_required
def register_web(current_user):
    if 'nip' not in request.form or 'name' not in request.form:
        return jsonify({"error": "NIP/NIK dan Nama wajib diisi"}), 400

    person_nip = request.form['nip'].strip()
    person_name = request.form['name'].strip()
    role = request.form.get('role', 'ASN').upper()
    files = request.files.getlist('photos')
    target_opd_id = request.form.get('opd_id', type=int) or current_user.opd_id

    # Digit length validation based on role
    if role == 'NON_ASN':
        if len(person_nip) != 16 or not person_nip.isdigit():
            return jsonify({"error": "NIK harus 16 digit angka."}), 400
    else:
        if len(person_nip) != 18 or not person_nip.isdigit():
            return jsonify({"error": "NIP harus 18 digit angka."}), 400

    if len(files) < 5:
        return jsonify({"error": "Minimal 5 foto wajah diperlukan."}), 400
    for file in files:
        if not allowed_file(file.filename) or not is_valid_image(file):
            return jsonify({"error": "File tidak valid. Gunakan format PNG/JPG/JPEG."}), 400

    return _process_registration(person_nip, person_name, files, target_opd_id, 'web', actor_id=current_user.id, role=role)


# --- Route B: Registrasi dari Mobile Kiosk (Device SN Auth, Tanpa JWT) ---
@api_blueprint.route('/register/mobile', methods=['POST'])
def register_mobile():
    """
    Endpoint khusus registrasi dari Flutter Kiosk.
    
    Keamanan:
      - Validasi device_sn yang sudah terdaftar, verified, dan terikat ke OPD.
      - OPD otomatis diambil dari device.opd_id (hasil binding oleh Admin).
      - Tidak perlu opd_id dari client -> mencegah manipulasi.
      - Status langsung 'approved' karena Admin sudah unlock kiosk.
    """
    # --- Security: Validasi Device SN ---
    device_sn = request.form.get('device_sn', '').strip()
    if not device_sn:
        return jsonify({"error": "Device SN wajib disertakan."}), 400

    device = Device.query.get(device_sn)
    if not device:
        return jsonify({"error": f"Perangkat '{device_sn}' tidak terdaftar di sistem."}), 403
    if not device.verified:
        return jsonify({"error": f"Perangkat '{device_sn}' belum diverifikasi oleh Admin."}), 403
    if not device.opd_id:
        return jsonify({"error": f"Perangkat '{device_sn}' belum terikat ke instansi manapun. Minta Admin untuk melakukan binding terlebih dahulu."}), 403

    # OPD diambil dari device binding, BUKAN dari client
    target_opd_id = device.opd_id

    # --- Validasi Input ---
    if 'nip' not in request.form or 'name' not in request.form:
        return jsonify({"error": "NIP/NIK dan Nama wajib diisi."}), 400

    person_nip = request.form['nip'].strip()
    person_name = request.form['name'].strip()
    role = request.form.get('role', 'ASN').upper()
    files = request.files.getlist('photos')

    # Digit length validation based on role
    if role == 'NON_ASN':
        if len(person_nip) != 16 or not person_nip.isdigit():
            return jsonify({"error": "NIK harus 16 digit angka."}), 400
    else:
        if len(person_nip) != 18 or not person_nip.isdigit():
            return jsonify({"error": "NIP harus 18 digit angka."}), 400

    if len(files) < 5:
        return jsonify({"error": "Minimal 5 foto wajah diperlukan."}), 400
    for file in files:
        if not allowed_file(file.filename) or not is_valid_image(file):
            return jsonify({"error": "File tidak valid. Gunakan format PNG/JPG/JPEG."}), 400

    return _process_registration(person_nip, person_name, files, target_opd_id, 'kiosk', role=role)

# ==========================================
# 5b. UPDATE PROFIL ASN + RE-REGISTRASI WAJAH
# ==========================================
@api_blueprint.route('/users/update/<string:nip>', methods=['PUT'])
@token_required
def update_user_profile(current_user, nip):
    """Update data ASN / Non-ASN (nama, opd) dan opsional re-register wajah dengan foto baru."""
    if current_user.role not in ('super_admin', 'admin_opd'):
        return jsonify({"message": "Akses Ditolak!"}), 403

    user = UserAsn.query.filter_by(nip=nip).first() or UserNonAsn.query.filter_by(nik=nip).first()
    if not user:
        return jsonify({"error": f"Pegawai dengan NIP/NIK '{nip}' tidak ditemukan."}), 404

    is_na = isinstance(user, UserNonAsn)
    target_tbl = "users_non_asn" if is_na else "users_asn"

    # Scope check: Admin OPD hanya boleh edit pegawai dari OPD-nya sendiri
    if current_user.role == 'admin_opd' and user.opd_id != current_user.opd_id:
        return jsonify({"error": "Anda hanya dapat mengedit pegawai dari instansi Anda."}), 403

    changes = []

    # --- Update Nama ---
    new_name = request.form.get('name')
    if new_name and new_name != user.nama_lengkap:
        old_name = user.nama_lengkap
        user.nama_lengkap = new_name
        changes.append(f"Nama: '{old_name}' → '{new_name}'")

        if not is_na:
            pegawai = DataPegawai.query.filter_by(nip=nip).first()
            if pegawai:
                pegawai.nama_lengkap = new_name

        FaceEmbedding.query.filter_by(identity_key=nip).update(
            {'display_name': new_name},
            synchronize_session=False,
        )

    # --- Update OPD ---
    new_opd_id = request.form.get('opd_id', type=int)
    if new_opd_id and new_opd_id != user.opd_id:
        new_opd = MasterOpd.query.get(new_opd_id)
        if not new_opd:
            return jsonify({"error": "OPD tujuan tidak ditemukan."}), 404
        old_opd = user.opd.nama_opd if user.opd else '-'
        old_opd_id = user.opd_id
        user.opd_id = new_opd_id
        changes.append(f"OPD: '{old_opd}' → '{new_opd.nama_opd}'")

        if not is_na:
            akses = UserAksesOpd.query.filter_by(user_nip=nip, opd_id=old_opd_id).first()
            if akses:
                akses.opd_id = new_opd_id

    # --- Re-Register Wajah (Opsional) ---
    files = request.files.getlist('photos')
    if files and len(files) >= 5:
        for file in files:
            if not allowed_file(file.filename) or not is_valid_image(file):
                return jsonify({"error": "File foto tidak valid. Gunakan format PNG/JPG/JPEG."}), 400

        _remove_user_disk_face_dirs(nip)

        display_name = new_name or user.nama_lengkap
        write_disk = (EMBEDDING_STORAGE_MODE in ('disk', 'dual'))
        result, status = register_user_and_generate_embeddings(
            nip,
            display_name,
            files,
            write_disk=write_disk,
        )
        if status != 200:
            return jsonify(result), status

        user.is_face_registered = True
        if EMBEDDING_STORAGE_MODE in ('dual', 'db'):
            _replace_user_face_embeddings(
                identity_key=nip,
                display_name=display_name,
                embeddings=result['embeddings'],
                photo_paths=result.get('photo_paths'),
                user_id=None if is_na else user.id,
                non_asn_id=user.id if is_na else None,
                source_type='reregister_web',
                source_scope='primary',
            )
        changes.append(f"Wajah di-registrasi ulang ({len(files)} foto baru)")

        catat_audit(
            current_user.id, "RE_REGISTER_FACE", target_tbl,
            f"Re-registrasi wajah {user.nama_lengkap} ({nip}) dengan {len(files)} foto baru",
            target_record_id=nip,
            auto_commit=False,
        )
    elif files and len(files) < 5:
        return jsonify({"error": "Minimal 5 foto wajah diperlukan untuk re-registrasi."}), 400

    # --- Commit & Audit ---
    if changes:
        catat_audit(
            current_user.id, "UPDATE_USER", target_tbl,
            f"Update profil {user.nama_lengkap}: {'; '.join(changes)}",
            target_record_id=nip,
            auto_commit=False,
        )
        db.session.commit()
        invalidate_embedding_cache(nip)
        return jsonify({"message": f"Profil {user.nama_lengkap} berhasil diperbarui.", "changes": changes}), 200
    else:
        return jsonify({"message": "Tidak ada perubahan yang dilakukan."}), 200

# ==========================================
# 5c. APPROVAL WORKFLOW (Pending → Approved/Rejected)
# ==========================================
@api_blueprint.route('/users/approve/<string:nip>', methods=['PUT'])
@token_required
def approve_user(current_user, nip):
    """Admin menyetujui atau menolak registrasi ASN / Non-ASN (primary atau cross-OPD)."""
    if current_user.role not in ('super_admin', 'admin_opd'):
        return jsonify({"message": "Akses Ditolak!"}), 403

    data = request.get_json()
    new_status = data.get('status', 'approved').lower()
    target_opd_id = data.get('opd_id')

    if new_status not in ('approved', 'rejected'):
        return jsonify({"error": "Status harus 'approved' atau 'rejected'."}), 400

    user = UserAsn.query.filter_by(nip=nip).first() or UserNonAsn.query.filter_by(nik=nip).first()
    if not user:
        return jsonify({"error": f"Pegawai dengan NIP/NIK '{nip}' tidak ditemukan."}), 404

    is_na = isinstance(user, UserNonAsn)
    target_tbl = "users_non_asn" if is_na else "users_asn"

    # --- Cek apakah ini Cross-OPD approval (Khusus ASN) ---
    if not is_na and target_opd_id and int(target_opd_id) != user.opd_id:
        akses = UserAksesOpd.query.filter_by(user_nip=nip, opd_id=int(target_opd_id)).first()
        if not akses:
            return jsonify({"error": "Akses lintas instansi tidak ditemukan."}), 404

        if current_user.role == 'admin_opd' and int(target_opd_id) != current_user.opd_id:
            return jsonify({"error": "Anda hanya dapat mengubah status akses dari instansi Anda."}), 403

        old_status = akses.approval_status
        akses.approval_status = new_status

        action_label = "APPROVE_CROSS_OPD" if new_status == 'approved' else "REJECT_CROSS_OPD"
        opd_target = MasterOpd.query.get(int(target_opd_id))
        catat_audit(
            current_user.id, action_label, "user_akses_opd",
            f"Akses lintas instansi {user.nama_lengkap} ke {opd_target.nama_opd if opd_target else 'OPD ' + str(target_opd_id)}: '{old_status}' -> '{new_status}'",
            target_record_id=nip
        )
        db.session.commit()

        status_label = "disetujui" if new_status == 'approved' else "ditolak"
        return jsonify({
            "message": f"Akses lintas instansi {user.nama_lengkap} telah {status_label}.",
            "nip": nip,
            "approval_status": new_status
        }), 200

    # --- Primary user approval ---
    if current_user.role == 'admin_opd' and user.opd_id != current_user.opd_id:
        return jsonify({"error": "Anda hanya dapat mengubah status pegawai dari instansi Anda."}), 403

    old_status = user.approval_status
    user.approval_status = new_status

    if not is_na:
        akses_primary = UserAksesOpd.query.filter_by(user_nip=nip, opd_id=user.opd_id).first()
        if akses_primary:
            akses_primary.approval_status = new_status

    action_label = "APPROVE_USER" if new_status == 'approved' else "REJECT_USER"
    catat_audit(
        current_user.id, action_label, target_tbl,
        f"Status {user.nama_lengkap} ({nip}): '{old_status}' -> '{new_status}'",
        target_record_id=nip
    )
    db.session.commit()

    status_emoji = "✅" if new_status == 'approved' else "❌"
    print(f"\n{status_emoji} [APPROVAL] {user.nama_lengkap} ({nip}): '{old_status}' -> '{new_status}' | By: {current_user.nama_lengkap}")

    status_label = "disetujui" if new_status == 'approved' else "ditolak"
    return jsonify({
        "message": f"Registrasi {user.nama_lengkap} telah {status_label}.",
        "nip": nip,
        "approval_status": new_status
    }), 200

# ==========================================
# 5d. GET PENDING REGISTRATIONS
# ==========================================
@api_blueprint.route('/users/pending', methods=['GET'])
@token_required
def get_pending_users(current_user):
    """Menampilkan daftar ASN & Non-ASN yang menunggu persetujuan."""
    if current_user.role not in ('super_admin', 'admin_opd'):
        return jsonify({"message": "Akses Ditolak!"}), 403

    q_asn = UserAsn.query.filter_by(role='asn', approval_status='pending')
    q_na = UserNonAsn.query.filter_by(approval_status='pending')

    if current_user.role == 'admin_opd':
        q_asn = q_asn.filter_by(opd_id=current_user.opd_id)
        q_na = q_na.filter_by(opd_id=current_user.opd_id)

    pending_users = list(q_asn.order_by(UserAsn.created_at.desc()).all()) + list(q_na.order_by(UserNonAsn.created_at.desc()).all())
    data = [{
        "nip": u.nip,
        "nama": u.nama_lengkap,
        "role": u.role,
        "opd": u.opd.nama_opd if u.opd else "-",
        "is_face_registered": u.is_face_registered,
        "created_at": u.created_at.strftime("%Y-%m-%d %H:%M:%S") if u.created_at else None
    } for u in pending_users]

    return jsonify(data), 200

# ==========================================
# 6. PUBLIC OPD LIST & MASTER OPD HELPERS
# ==========================================
_OPD_KATEGORI_VALID = ('OPD_INDUK', 'RSUD', 'PUSKESMAS', 'SEKOLAH')


def _opd_order_clauses():
    return (
        db.case(
            (MasterOpd.kategori_unit == 'OPD_INDUK', 0),
            (MasterOpd.kategori_unit == 'RSUD', 1),
            (MasterOpd.kategori_unit == 'PUSKESMAS', 2),
            (MasterOpd.kategori_unit == 'SEKOLAH', 3),
            else_=4,
        ),
        MasterOpd.nama_opd.asc(),
    )


def _parse_opd_geo_fields(data, default_radius=100):
    """Validasi pasangan koordinat (nullable) dan radius geofencing OPD."""
    lat_raw = data.get('latitude')
    lng_raw = data.get('longitude')
    lat = None
    lng = None
    if lat_raw not in (None, ''):
        try:
            lat = float(lat_raw)
        except (TypeError, ValueError):
            return None, None, None, "Format latitude tidak valid."
    if lng_raw not in (None, ''):
        try:
            lng = float(lng_raw)
        except (TypeError, ValueError):
            return None, None, None, "Format longitude tidak valid."

    if (lat is None) != (lng is None):
        return None, None, None, "Latitude dan Longitude harus diisi berpasangan atau dikosongkan keduanya."
    if lat is not None and not (-90.0 <= lat <= 90.0):
        return None, None, None, "Nilai latitude harus di antara -90 dan 90."
    if lng is not None and not (-180.0 <= lng <= 180.0):
        return None, None, None, "Nilai longitude harus di antara -180 dan 180."

    rad_raw = data.get('radius_meter', default_radius)
    if rad_raw in (None, ''):
        radius = int(default_radius or 100)
    else:
        try:
            radius = int(rad_raw)
        except (TypeError, ValueError):
            return None, None, None, "Radius toleransi harus berupa bilangan bulat."
    if radius < 10 or radius > 50000:
        return None, None, None, "Radius toleransi harus antara 10 hingga 50.000 meter."

    return lat, lng, radius, None


def _serialize_opd(o, parent_names=None, pegawai_counts=None, user_counts=None):
    kat = getattr(o, 'kategori_unit', None) or 'OPD_INDUK'
    pid = getattr(o, 'parent_opd_id', None)
    return {
        "id": o.id,
        "nama": o.nama_opd,
        "kode": o.kode_opd,
        "nama_opd": o.nama_opd,
        "kode_opd": o.kode_opd,
        "alamat_opd": o.alamat_opd,
        "kategori_unit": kat,
        "parent_opd_id": pid,
        "parent_opd_nama": parent_names.get(pid) if (parent_names and pid) else None,
        "latitude": getattr(o, 'latitude', None),
        "longitude": getattr(o, 'longitude', None),
        "radius_meter": getattr(o, 'radius_meter', 100) or 100,
        "jumlah_pegawai_spot": (pegawai_counts or {}).get(o.id, 0),
        "jumlah_user_aktif": (user_counts or {}).get(o.id, 0),
    }


@api_blueprint.route('/opd/list', methods=['GET'])
def public_opd_list():
    """Daftar OPD publik untuk dropdown registrasi di Kiosk App (tanpa JWT)."""
    opds = MasterOpd.query.order_by(*_opd_order_clauses()).all()
    return jsonify([{
        "id": o.id,
        "nama": o.nama_opd,
        "kode": o.kode_opd,
        "kategori_unit": getattr(o, 'kategori_unit', None) or 'OPD_INDUK',
        "latitude": getattr(o, 'latitude', None),
        "longitude": getattr(o, 'longitude', None),
        "radius_meter": getattr(o, 'radius_meter', 100) or 100,
    } for o in opds]), 200


# ==========================================
# 6b. MASTER DATA SYSTEM (SUPER ADMIN)
# ==========================================
@api_blueprint.route('/opd', methods=['GET', 'POST'])
@token_required
def manage_opd(current_user):
    if request.method == 'GET':
        scope = request.args.get('scope', '').lower()

        # scope=global: return ALL OPDs (safe fields only) for invitation dropdowns
        if scope == 'global':
            opds = MasterOpd.query.order_by(*_opd_order_clauses()).all()
            return jsonify([{
                "id": o.id,
                "nama_opd": o.nama_opd,
                "kode_opd": o.kode_opd,
                "kategori_unit": getattr(o, 'kategori_unit', None) or 'OPD_INDUK',
                "parent_opd_id": getattr(o, 'parent_opd_id', None),
            } for o in opds]), 200

        kategori_filter = request.args.get('kategori_unit', '').strip().upper()
        search_q = request.args.get('search', '').strip()

        if current_user.role == 'super_admin':
            query = MasterOpd.query
        else:
            query = MasterOpd.query.filter_by(id=current_user.opd_id)

        if kategori_filter in _OPD_KATEGORI_VALID:
            query = query.filter(MasterOpd.kategori_unit == kategori_filter)
        if search_q:
            like_term = f'%{search_q}%'
            query = query.filter(db.or_(
                MasterOpd.nama_opd.ilike(like_term),
                MasterOpd.kode_opd.ilike(like_term),
                MasterOpd.alamat_opd.ilike(like_term),
            ))

        opds = query.order_by(*_opd_order_clauses()).all()

        # Pre-agregasi jumlah pegawai & user aktif agar tidak memicu query N+1
        parent_names = {
            row[0]: row[1]
            for row in db.session.query(MasterOpd.id, MasterOpd.nama_opd).all()
        }
        pegawai_counts = {
            row[0]: row[1]
            for row in db.session.query(DataPegawai.opd_id, db.func.count(DataPegawai.id))
            .filter(DataPegawai.opd_id.isnot(None))
            .group_by(DataPegawai.opd_id)
            .all()
        }
        user_counts = {}
        for oid, cnt in (
            db.session.query(UserAsn.opd_id, db.func.count(UserAsn.id))
            .filter(UserAsn.opd_id.isnot(None))
            .group_by(UserAsn.opd_id)
            .all()
        ):
            user_counts[oid] = user_counts.get(oid, 0) + cnt
        for oid, cnt in (
            db.session.query(UserNonAsn.opd_id, db.func.count(UserNonAsn.id))
            .filter(UserNonAsn.opd_id.isnot(None))
            .group_by(UserNonAsn.opd_id)
            .all()
        ):
            user_counts[oid] = user_counts.get(oid, 0) + cnt

        return jsonify([
            _serialize_opd(o, parent_names=parent_names, pegawai_counts=pegawai_counts, user_counts=user_counts)
            for o in opds
        ]), 200

    if request.method == 'POST':
        if current_user.role != 'super_admin':
            return jsonify({"message": "Akses Ditolak"}), 403
        data = request.get_json() or {}
        nama_opd = str(data.get('nama_opd') or '').strip()
        kode_opd = str(data.get('kode_opd') or '').strip()
        if not nama_opd or not kode_opd:
            return jsonify({"error": "Nama OPD dan Kode OPD wajib diisi."}), 400
        if MasterOpd.query.filter_by(kode_opd=kode_opd).first():
            return jsonify({"error": f"Kode OPD '{kode_opd}' sudah digunakan."}), 409

        kategori_unit = str(data.get('kategori_unit') or 'OPD_INDUK').strip().upper()
        if kategori_unit not in _OPD_KATEGORI_VALID:
            return jsonify({"error": f"Kategori unit harus salah satu dari {', '.join(_OPD_KATEGORI_VALID)}."}), 400

        parent_opd_id = data.get('parent_opd_id')
        if parent_opd_id in (None, ''):
            parent_opd_id = None
        else:
            try:
                parent_opd_id = int(parent_opd_id)
            except (TypeError, ValueError):
                return jsonify({"error": "parent_opd_id tidak valid."}), 400
            if not MasterOpd.query.get(parent_opd_id):
                return jsonify({"error": "OPD Induk pembina tidak ditemukan."}), 404

        lat, lng, radius, geo_err = _parse_opd_geo_fields(data, default_radius=100)
        if geo_err:
            return jsonify({"error": geo_err}), 400

        try:
            new_opd = MasterOpd(
                nama_opd=nama_opd,
                kode_opd=kode_opd,
                alamat_opd=(data.get('alamat_opd') or '').strip() or None,
                kategori_unit=kategori_unit,
                parent_opd_id=parent_opd_id,
                latitude=lat,
                longitude=lng,
                radius_meter=radius,
            )
            db.session.add(new_opd)
            db.session.flush()

            catat_audit(
                current_user.id,
                "ADD_OPD",
                "master_opd",
                f"Menambah unit {kategori_unit}: {nama_opd} ({kode_opd})",
                target_record_id=str(new_opd.id),
                auto_commit=False,
            )
            db.session.commit()
            return jsonify({"message": "OPD berhasil ditambahkan!", "id": new_opd.id}), 201
        except Exception as e:
            db.session.rollback()
            print(f"[ADD_OPD] Error: {e}")
            return jsonify({"error": f"Gagal menambahkan OPD: {str(e)}"}), 500

@api_blueprint.route('/admin/add', methods=['POST'])
@token_required
def add_admin(current_user):
    if current_user.role != 'super_admin': 
        return jsonify({"message": "Akses Ditolak!"}), 403
        
    data = request.get_json()
    
    # Validasi input wajib
    nip = data.get('nip', '').strip()
    username = data.get('username', '').strip()
    nama = data.get('nama_lengkap', data.get('nama', '')).strip()
    password = data.get('password', '')
    opd_id = data.get('opd_id')

    if not nip or not username or not nama or not password:
        return jsonify({"message": "NIP, Username, Nama Lengkap, dan Password wajib diisi!"}), 400

    # 1. Cek apakah username sudah dipakai oleh user LAIN
    existing_username = User.query.filter_by(username=username).first()
    if existing_username:
        return jsonify({"message": f"Username '{username}' sudah digunakan!"}), 400

    from models import DataPegawai

    # 2. Cek apakah user dengan NIP ini sudah ada di tabel users (mungkin ASN yang di-elevate)
    existing_user = User.query.filter_by(nip=nip).first()

    if existing_user:
        # ASN yang sudah ada → elevate ke admin_opd
        if existing_user.role in ['admin_opd', 'super_admin']:
            return jsonify({"message": f"User dengan NIP '{nip}' sudah menjadi {existing_user.role}!"}), 400

        existing_user.username = username
        existing_user.nama_lengkap = nama
        existing_user.password_hash = generate_password_hash(password)
        existing_user.role = 'admin_opd'
        existing_user.opd_id = opd_id

        catat_audit(current_user.id, "ELEVATE_TO_ADMIN", "users",
                    f"Elevasi ASN '{nama}' (NIP: {nip}) menjadi Admin OPD",
                    target_record_id=str(existing_user.id))
        db.session.commit()

        print(f"\n👑 [ADMIN] ASN '{nama}' di-elevate ke Admin OPD | NIP: {nip} | Username: {username}")
        return jsonify({"message": f"ASN '{nama}' berhasil diangkat menjadi Admin OPD!"}), 200

    # 3. User belum ada → buat baru
    # Pastikan data_pegawai ada (karena FK constraint)
    pegawai = DataPegawai.query.filter_by(nip=nip).first()
    if not pegawai:
        new_pin = f"ADM-{uuid.uuid4().hex[:6].upper()}"
        pegawai = DataPegawai(
            pin=new_pin,
            nip=nip,
            nama_lengkap=nama
        )
        db.session.add(pegawai)
        db.session.flush()  # Agar FK constraint terpenuhi

    # 4. Buat akun Admin OPD baru
    new_admin = User(
        nip=pegawai.nip,
        pin=pegawai.pin,
        nama_lengkap=nama,
        username=username,
        password_hash=generate_password_hash(password),
        role='admin_opd',
        opd_id=opd_id,
        is_face_registered=False,
    )
    db.session.add(new_admin)
    
    catat_audit(current_user.id, "ADD_ADMIN", "users",
                f"Membuat akun Admin OPD baru: {nama} (NIP: {nip}, Username: {username})",
                target_record_id=nip)
    db.session.commit()

    print(f"\n✅ [ADMIN] Admin OPD baru: {nama} | NIP: {nip} | Username: {username}")
    return jsonify({"message": f"Admin '{nama}' berhasil ditambahkan!"}), 201

@api_blueprint.route('/admins', methods=['GET'])
@token_required
def get_admins(current_user):
    if current_user.role != 'super_admin': return jsonify({"message": "Akses Ditolak"}), 403

    # Query semua user dengan role admin_opd atau super_admin
    admins = User.query.filter(User.role.in_(['admin_opd', 'super_admin'])).all()
    data = []
    for a in admins:
        # Query SEMUA binding di tabel user_admin (1 admin bisa bind N device)
        bindings = UserAdmin.query.filter_by(user_id=a.id).all()
        bound_devices = [b.bound_device_sn for b in bindings if b.bound_device_sn]
        data.append({
            "id": a.id,
            "nip": a.nip,
            "username": a.username,
            "nama": a.nama_lengkap,
            "role": a.role,
            "opd": a.opd.nama_opd if a.opd else "-",
            "opd_id": a.opd_id,
            "is_face_registered": a.is_face_registered,
            "bound_devices": bound_devices,
        })
    return jsonify(data), 200

@api_blueprint.route('/devices', methods=['GET', 'POST'])
@token_required
def manage_devices(current_user):
    if current_user.role != 'super_admin': return jsonify({"message": "Akses Ditolak"}), 403
    if request.method == 'GET':
        # JOIN devices + sn_mesin untuk data lengkap
        devices = Device.query.all()
        data = []
        for d in devices:
            opd_name = "-"
            lokasi = "-"
            opd_id = None
            if d.pemetaan:
                opd_name = d.pemetaan.opd.nama_opd if d.pemetaan.opd else "-"
                lokasi = d.pemetaan.nama_lokasi or "-"
                opd_id = d.pemetaan.opd_id
            data.append({
                "sn": d.sn,
                "name": d.name,
                "device_name": d.device_name,
                "mac_address": d.mac_address,
                "ip_address": d.ip_address,
                "fw_version": d.fw_version,
                "platform": d.platform,
                "last_activity": d.last_activity.strftime("%Y-%m-%d %H:%M:%S") if d.last_activity else None,
                "timezone": d.timezone,
                "verified": d.verified,
                "initial_sync_completed": d.initial_sync_completed,
                "user_count": d.user_count or 0,
                "transaction_count": d.transaction_count or 0,
                "opd": opd_name,
                "opd_id": opd_id,
                "lokasi": lokasi,
                "registered_by_name": d.registered_by_user.nama_lengkap if d.registered_by_user else None,
                "anti_spoofing_enabled": d.anti_spoofing_enabled if d.anti_spoofing_enabled is not None else True,
            })
        return jsonify(data), 200

    if request.method == 'POST':
        data = request.get_json()

        # Validasi SN wajib
        if not data.get('sn'):
            return jsonify({"error": "Serial Number (sn) wajib diisi."}), 400
        if not data.get('opd_id'):
            return jsonify({"error": "OPD ID wajib diisi."}), 400

        # Cek duplikat SN
        existing = Device.query.get(data['sn'])
        if existing:
            return jsonify({"error": f"Device dengan SN '{data['sn']}' sudah terdaftar."}), 400

        # Buat record di tabel devices (dengan semua field)
        new_device = Device(
            sn=data['sn'],
            name=data.get('name', 'Mesin Absen Kios'),
            device_name=data.get('device_name'),
            mac_address=data.get('mac_address'),
            ip_address=data.get('ip_address'),
            fw_version=data.get('fw_version'),
            platform=data.get('platform'),
            timezone=data.get('timezone', 'Asia/Jakarta'),
            verified=str_to_bool(data.get('verified', True)),
        )
        db.session.add(new_device)
        db.session.flush()  # Flush agar FK di sn_mesin bisa merujuk ke devices.sn

        # Buat record pemetaan di tabel sn_mesin
        new_mapping = SnMesin(
            sn=data['sn'],
            opd_id=data['opd_id'],
            nama_lokasi=data.get('nama_lokasi', '-')
        )
        db.session.add(new_mapping)

        catat_audit(current_user.id, "ADD_DEVICE", "devices",
                    f"Daftar Mesin SN {data['sn']} (IP: {data.get('ip_address', '-')}) ke OPD ID {data['opd_id']}",
                    target_record_id=data['sn'])
        db.session.commit()
        return jsonify({"message": "Mesin berhasil didaftarkan!", "sn": data['sn']}), 201

# ==========================================
# 7. DEVICE BINDING (One-Time Provisioning dari Admin)
# ==========================================
@api_blueprint.route('/devices/bind', methods=['POST'])
@token_required
def bind_device(current_user):
    """
    One-Time Binding: Admin mengikat device kiosk ke OPD-nya.
    
    device_sn, device_name, platform, dll dikirim otomatis oleh mobile app
    (via device_info_plus), BUKAN input manual dari user.
    
    Upsert logic:
      - Jika device_sn sudah ada → update info + bind ke OPD admin
      - Jika device_sn belum ada → insert baru + bind ke OPD admin
    
    Juga upsert tabel user_admin untuk mencatat relasi admin ↔ device.
    
    Request JSON (dari mobile app otomatis):
      { "device_sn": "ABC123XYZ", "device_name": "Samsung SM-T295", 
        "platform": "Android 14", "ip_address": "192.168.1.50",
        "nama_lokasi": "Lobby Gedung A" }
    """
    if current_user.role not in ('super_admin', 'admin_opd'):
        return jsonify({"message": "Akses Ditolak! Hanya Admin yang bisa binding device."}), 403

    data = request.get_json()
    if not data or not data.get('device_sn'):
        return jsonify({"error": "device_sn wajib diisi (dikirim otomatis oleh aplikasi)."}), 400

    device_sn = data['device_sn'].strip()

    # --- Upsert Device ---
    device = Device.query.get(device_sn)
    is_new = device is None

    if is_new:
        device = Device(sn=device_sn)
        db.session.add(device)

    # Update device info dari payload (otomatis dari mobile app)
    device.name = data.get('name', device.name if not is_new else 'Mesin Kiosk')
    device.device_name = data.get('device_name', device.device_name)
    device.platform = data.get('platform', device.platform)
    device.ip_address = data.get('ip_address', device.ip_address)
    device.mac_address = data.get('mac_address', device.mac_address)
    device.fw_version = data.get('fw_version', device.fw_version)
    device.timezone = data.get('timezone', device.timezone or 'Asia/Jakarta')

    # --- Crucial Binding: Link device -> OPD admin ---
    device.opd_id = current_user.opd_id
    device.registered_by = current_user.id
    device.verified = True
    device.last_activity = get_wib_time()

    if is_new:
        db.session.flush()  # Pastikan devices.sn ter-insert sebelum sn_mesin dan user_admin merujuk FK devices.sn

    # --- Upsert pemetaan sn_mesin ---
    mapping = SnMesin.query.get(device_sn)
    if not mapping:
        mapping = SnMesin(sn=device_sn, opd_id=current_user.opd_id)
        db.session.add(mapping)
    else:
        mapping.opd_id = current_user.opd_id
    mapping.nama_lokasi = data.get('nama_lokasi', mapping.nama_lokasi or '-')

    # --- Upsert user_admin: Link admin <-> device (1-to-N) ---
    admin_record = UserAdmin.query.filter_by(
        user_id=current_user.id,
        bound_device_sn=device_sn
    ).first()
    if not admin_record:
        admin_record = UserAdmin(
            user_id=current_user.id,
            bound_device_sn=device_sn
        )
        db.session.add(admin_record)

    # --- Audit Trail ---
    opd_name = current_user.opd.nama_opd if current_user.opd else f"OPD ID {current_user.opd_id}"
    action_detail = f"{'Registrasi baru' if is_new else 'Re-bind'} device SN {device_sn} ke {opd_name} oleh {current_user.nama_lengkap}"
    catat_audit(current_user.id, "BIND_DEVICE", "devices", action_detail, target_record_id=device_sn, auto_commit=False)

    db.session.commit()

    print(f"\n🔗 [BIND] Device '{device_sn}' → {opd_name} | By: {current_user.nama_lengkap} | {'NEW' if is_new else 'UPDATE'}")

    return jsonify({
        "message": "Device bound successfully.",
        "sn": device.sn,
        "opd_id": device.opd_id,
        "opd_name": opd_name,
        "verified": device.verified,
        "is_new_device": is_new,
        "admin_binding_id": admin_record.id,
    }), 200

# ==========================================
# 7b. DEVICE HEARTBEAT (Auto-report dari Kiosk)
# ==========================================
@api_blueprint.route('/devices/heartbeat', methods=['POST'])
def device_heartbeat():
    """
    Endpoint untuk Flutter Kiosk melaporkan info device-nya secara otomatis.
    Tidak butuh JWT — cukup kirim SN yang sudah terdaftar.
    """
    data = request.get_json()
    if not data or not data.get('sn'):
        return jsonify({"error": "Serial Number (sn) wajib diisi."}), 400

    device = Device.query.get(data['sn'])
    if not device:
        return jsonify({"error": f"Device SN '{data['sn']}' tidak terdaftar di sistem."}), 404

    # Update info device dari data yang dikirim kiosk
    if data.get('ip_address'):
        device.ip_address = data['ip_address']
    if data.get('mac_address'):
        device.mac_address = data['mac_address']
    if data.get('device_name'):
        device.device_name = data['device_name']
    if data.get('platform'):
        device.platform = data['platform']
    if data.get('fw_version'):
        device.fw_version = data['fw_version']
    if data.get('timezone'):
        device.timezone = data['timezone']

    device.last_activity = get_wib_time()
    db.session.commit()

    return jsonify({
        "message": "Heartbeat diterima.",
        "sn": device.sn,
        "verified": device.verified,
        "anti_spoofing_enabled": device.anti_spoofing_enabled if device.anti_spoofing_enabled is not None else True,
    }), 200

# ==========================================
# 8. CRUD OPD (Update & Delete)
# ==========================================
@api_blueprint.route('/opd/<int:id>', methods=['PUT', 'DELETE'])
@token_required
def manage_opd_detail(current_user, id):
    if current_user.role != 'super_admin':
        return jsonify({"message": "Akses Ditolak!"}), 403

    opd = MasterOpd.query.get(id)
    if not opd:
        return jsonify({"error": "OPD tidak ditemukan."}), 404

    if request.method == 'PUT':
        data = request.get_json() or {}
        nama_opd = str(data.get('nama_opd', opd.nama_opd) or '').strip()
        kode_opd = str(data.get('kode_opd', opd.kode_opd) or '').strip()
        if not nama_opd or not kode_opd:
            return jsonify({"error": "Nama OPD dan Kode OPD wajib diisi."}), 400

        dup = MasterOpd.query.filter(MasterOpd.kode_opd == kode_opd, MasterOpd.id != id).first()
        if dup:
            return jsonify({"error": f"Kode OPD '{kode_opd}' sudah digunakan oleh unit lain."}), 409

        kategori_unit = str(data.get('kategori_unit', opd.kategori_unit or 'OPD_INDUK')).strip().upper()
        if kategori_unit not in _OPD_KATEGORI_VALID:
            return jsonify({"error": f"Kategori unit harus salah satu dari {', '.join(_OPD_KATEGORI_VALID)}."}), 400

        parent_opd_id = opd.parent_opd_id
        if 'parent_opd_id' in data:
            raw_pid = data.get('parent_opd_id')
            if raw_pid in (None, ''):
                parent_opd_id = None
            else:
                try:
                    parent_opd_id = int(raw_pid)
                except (TypeError, ValueError):
                    return jsonify({"error": "parent_opd_id tidak valid."}), 400
                if parent_opd_id == id:
                    return jsonify({"error": "OPD tidak dapat menjadi induk bagi dirinya sendiri."}), 400
                if not MasterOpd.query.get(parent_opd_id):
                    return jsonify({"error": "OPD Induk pembina tidak ditemukan."}), 404

        geo_payload = {
            'latitude': data['latitude'] if 'latitude' in data else opd.latitude,
            'longitude': data['longitude'] if 'longitude' in data else opd.longitude,
            'radius_meter': data['radius_meter'] if 'radius_meter' in data else (opd.radius_meter or 100),
        }
        lat, lng, radius, geo_err = _parse_opd_geo_fields(geo_payload, default_radius=opd.radius_meter or 100)
        if geo_err:
            return jsonify({"error": geo_err}), 400

        try:
            old_name = opd.nama_opd
            opd.nama_opd = nama_opd
            opd.kode_opd = kode_opd
            opd.kategori_unit = kategori_unit
            opd.parent_opd_id = parent_opd_id
            opd.latitude = lat
            opd.longitude = lng
            opd.radius_meter = radius
            if 'alamat_opd' in data:
                opd.alamat_opd = (data.get('alamat_opd') or '').strip() or None

            catat_audit(
                current_user.id,
                "UPDATE_OPD",
                "master_opd",
                f"Mengubah OPD '{old_name}' menjadi '{opd.nama_opd}' (Kode: {opd.kode_opd})",
                target_record_id=str(id),
                auto_commit=False,
            )
            db.session.commit()
            return jsonify({"message": f"OPD '{opd.nama_opd}' berhasil diperbarui!"}), 200
        except Exception as e:
            db.session.rollback()
            return jsonify({"error": f"Gagal memperbarui OPD: {str(e)}"}), 500

    if request.method == 'DELETE':
        user_count = UserAsn.query.filter_by(opd_id=id).count() + UserNonAsn.query.filter_by(opd_id=id).count()
        if user_count > 0:
            return jsonify({"error": f"Tidak bisa menghapus OPD ini karena masih memiliki {user_count} user terdaftar."}), 400

        pegawai_count = DataPegawai.query.filter_by(opd_id=id).count()
        if pegawai_count > 0:
            return jsonify({"error": f"Tidak bisa menghapus OPD ini karena masih terhubung ke {pegawai_count} data pegawai SPOT."}), 400

        mesin_count = SnMesin.query.filter_by(opd_id=id).count()
        if mesin_count > 0:
            return jsonify({"error": f"Tidak bisa menghapus OPD ini karena masih memiliki {mesin_count} perangkat terdaftar."}), 400

        child_count = MasterOpd.query.filter_by(parent_opd_id=id).count()
        if child_count > 0:
            return jsonify({"error": f"Tidak bisa menghapus OPD ini karena menjadi pembina bagi {child_count} unit lain."}), 400

        try:
            nama_opd = opd.nama_opd
            db.session.delete(opd)
            catat_audit(
                current_user.id,
                "DELETE_OPD",
                "master_opd",
                f"Menghapus OPD: {nama_opd}",
                target_record_id=str(id),
                auto_commit=False,
            )
            db.session.commit()
            return jsonify({"message": f"OPD '{nama_opd}' berhasil dihapus!"}), 200
        except Exception as e:
            db.session.rollback()
            return jsonify({"error": f"Gagal menghapus OPD: {str(e)}"}), 500

# ==========================================
# 9. CRUD ADMIN OPD (Update & Delete)
# ==========================================
@api_blueprint.route('/admins/<int:id>', methods=['PUT', 'DELETE'])
@token_required
def manage_admin_detail(current_user, id):
    if current_user.role != 'super_admin':
        return jsonify({"message": "Akses Ditolak!"}), 403

    admin = User.query.get(id)
    if not admin:
        return jsonify({"error": "Admin tidak ditemukan."}), 404
    if admin.role != 'admin_opd':
        return jsonify({"error": "User ini bukan Admin OPD."}), 400

    if request.method == 'PUT':
        data = request.get_json()
        old_name = admin.nama_lengkap
        admin.nama_lengkap = data.get('nama', admin.nama_lengkap)
        if data.get('opd_id'):
            admin.opd_id = data['opd_id']
        if data.get('password'):
            admin.password_hash = generate_password_hash(data['password'])

        catat_audit(current_user.id, "UPDATE_ADMIN", "users",
                    f"Mengubah data Admin OPD: {old_name} → {admin.nama_lengkap}",
                    target_record_id=str(id))
        db.session.commit()
        return jsonify({"message": f"Admin '{admin.nama_lengkap}' berhasil diperbarui!"}), 200

    if request.method == 'DELETE':
        nama_admin = admin.nama_lengkap
        admin_nip = str(admin.nip) if admin.nip else None
        if admin_nip:
            FaceEmbedding.query.filter_by(identity_key=admin_nip).delete(synchronize_session=False)
        db.session.delete(admin)
        catat_audit(
            current_user.id,
            "DELETE_ADMIN",
            "users",
            f"Menghapus Admin OPD: {nama_admin} (NIP: {admin.nip})",
            target_record_id=str(id),
            auto_commit=False,
        )
        db.session.commit()
        if admin_nip:
            _remove_user_disk_face_dirs(admin_nip)
            invalidate_embedding_cache(admin_nip)
        return jsonify({"message": f"Admin '{nama_admin}' berhasil dihapus!"}), 200

# ==========================================
# 10. CRUD DEVICE (Update & Delete)
# ==========================================
@api_blueprint.route('/devices/<string:sn>', methods=['PUT', 'DELETE'])
@token_required
def manage_device_detail(current_user, sn):
    if current_user.role != 'super_admin':
        return jsonify({"message": "Akses Ditolak!"}), 403

    device = Device.query.get(sn)
    if not device:
        return jsonify({"error": "Device tidak ditemukan."}), 404

    if request.method == 'PUT':
        data = request.get_json()

        # ── Capture old state for change detection ──
        old_anti_spoof = device.anti_spoofing_enabled if device.anti_spoofing_enabled is not None else True

        try:
            device.name = data.get('name', device.name)
            device.device_name = data.get('device_name', device.device_name)
            device.ip_address = data.get('ip_address', device.ip_address)
            device.mac_address = data.get('mac_address', device.mac_address)
            device.platform = data.get('platform', device.platform)
            device.fw_version = data.get('fw_version', device.fw_version)
            device.timezone = data.get('timezone', device.timezone)
            verified_val = data.get('verified')
            if verified_val is not None:
                device.verified = str_to_bool(verified_val)
                
            anti_spoof_val = data.get('anti_spoofing_enabled')
            if anti_spoof_val is not None:
                device.anti_spoofing_enabled = str_to_bool(anti_spoof_val)

            # Update pemetaan sn_mesin jika opd_id atau lokasi berubah
            if data.get('opd_id') or data.get('nama_lokasi'):
                mapping = SnMesin.query.get(sn)
                if mapping:
                    if data.get('opd_id'):
                        mapping.opd_id = data['opd_id']
                    if data.get('nama_lokasi'):
                        mapping.nama_lokasi = data['nama_lokasi']

            # ── Audit: general device update ──
            catat_audit(current_user.id, "UPDATE_DEVICE", "devices",
                        f"Memperbarui info Device SN {sn}",
                        target_record_id=sn, auto_commit=False)

            # ── Audit: anti-spoofing toggle (only if state actually changed) ──
            new_anti_spoof = device.anti_spoofing_enabled
            if new_anti_spoof != old_anti_spoof:
                device_label = device.device_name or device.name or sn
                if new_anti_spoof:
                    detail = f"Mengaktifkan kembali fitur Anti-Spoofing pada perangkat {device_label} (SN: {sn})"
                else:
                    detail = f"Menonaktifkan fitur Anti-Spoofing pada perangkat {device_label} (SN: {sn})"
                
                catat_audit(
                    current_user.id, "TOGGLE_ANTI_SPOOFING", "devices",
                    detail, target_record_id=sn, auto_commit=False
                )
                print(f"\n🛡️ [SECURITY] {detail} | By: {current_user.nama_lengkap} | IP: {request.remote_addr}")

            db.session.commit()
            return jsonify({"message": f"Device '{sn}' berhasil diperbarui!"}), 200

        except Exception as e:
            db.session.rollback()
            print(f"[UPDATE_DEVICE] Error: {e}")
            return jsonify({"error": f"Gagal memperbarui device: {str(e)}"}), 500

    if request.method == 'DELETE':
        # Hapus pemetaan sn_mesin dulu (karena FK ON DELETE CASCADE, tapi aman jika manual)
        mapping = SnMesin.query.get(sn)
        if mapping:
            db.session.delete(mapping)
        db.session.delete(device)
        catat_audit(current_user.id, "DELETE_DEVICE", "devices",
                    f"Menghapus Device SN: {sn} (IP: {device.ip_address or '-'})",
                    target_record_id=sn)
        return jsonify({"message": f"Device '{sn}' berhasil dihapus!"}), 200

# ==========================================
# 10b. UNBIND DEVICE (Super Admin / Admin OPD yang memiliki)
# ==========================================
@api_blueprint.route('/devices/<string:sn>/unbind', methods=['PUT'])
@token_required
def unbind_device(current_user, sn):
    """
    Putuskan ikatan perangkat dari instansi.
    
    Akses:
      - super_admin: bisa unbind semua perangkat
      - admin_opd: hanya bisa unbind perangkat milik OPD-nya sendiri
    
    Efek:
      - verified = False
      - opd_id = None
      - registered_by = None
      - Perangkat masih ada di database, tapi tidak bisa dipakai presensi
    """
    device = Device.query.get(sn)
    if not device:
        return jsonify({"error": "Device tidak ditemukan."}), 404

    # RBAC: super_admin = all, admin_opd = own OPD only
    if current_user.role == 'admin_opd':
        if device.opd_id != current_user.opd_id:
            return jsonify({"error": "Anda hanya dapat melepas perangkat milik instansi Anda."}), 403
    elif current_user.role != 'super_admin':
        return jsonify({"error": "Akses Ditolak!"}), 403

    old_opd_id = device.opd_id
    old_opd_name = "-"
    if old_opd_id:
        old_opd = MasterOpd.query.get(old_opd_id)
        old_opd_name = old_opd.nama_opd if old_opd else f"OPD #{old_opd_id}"

    # Unbind: putuskan ikatan
    device.verified = False
    device.opd_id = None
    device.registered_by = None

    # Hapus juga UserAdmin binding yang terkait
    UserAdmin.query.filter_by(device_sn=sn).delete()

    # Audit Trail
    catat_audit(
        current_user.id, "UNBIND_DEVICE", "devices",
        f"Melepas ikatan Device SN: {sn} dari instansi: {old_opd_name} (OPD #{old_opd_id})",
        target_record_id=sn
    )
    db.session.commit()

    print(f"\n🔓 [UNBIND] Device {sn} dilepas dari {old_opd_name} oleh {current_user.nama_lengkap}")
    return jsonify({
        "message": f"Perangkat '{sn}' berhasil dilepas dari instansi {old_opd_name}.",
        "sn": sn
    }), 200

# ==========================================
# 11. AUDIT TRAIL (Read Only — Tidak bisa diubah/dihapus)
# ==========================================
@api_blueprint.route('/audit-logs', methods=['GET'])
@token_required
def get_audit_logs(current_user):
    if current_user.role != 'super_admin': 
        return jsonify({"message": "Akses Ditolak"}), 403
    
    # Ambil 100 log terakhir, urutkan dari yang paling baru
    logs = AuditLog.query.order_by(AuditLog.created_at.desc()).limit(100).all()
    data = []
    for log in logs:
        # Resolve actor name
        actor_name = None
        if log.actor_user_id:
            actor = User.query.get(log.actor_user_id)
            actor_name = actor.nama_lengkap if actor else f"User #{log.actor_user_id}"
        data.append({
            "log_id": log.log_id,
            "actor_id": log.actor_user_id,
            "actor_name": actor_name,
            "action": log.action,
            "target": log.target_table,
            "detail": log.keterangan_detail,
            "waktu": log.created_at.strftime("%Y-%m-%d %H:%M:%S")
        })
    
    return jsonify(data), 200

# ==========================================
# JADWAL KEGIATAN — CRUD + Presensi Endpoints
# ==========================================

@api_blueprint.route('/kegiatan', methods=['POST'])
@token_required
def create_kegiatan(current_user):
    """Buat kegiatan baru dengan undangan per-OPD dan pemastian OPD pembuat."""
    if current_user.role not in ('admin_opd', 'super_admin'):
        return jsonify({"error": "Akses Ditolak."}), 403
    try:
        data = request.get_json()
        if not data:
            return jsonify({"error": "Payload JSON wajib diisi."}), 400

        required = ['nama_kegiatan', 'tanggal_mulai', 'tanggal_selesai']
        for field in required:
            if field not in data or data[field] is None:
                return jsonify({"error": f"Field '{field}' wajib diisi."}), 400

        try:
            tgl_mulai = datetime.strptime(data['tanggal_mulai'], '%Y-%m-%d').date()
            tgl_selesai = datetime.strptime(data['tanggal_selesai'], '%Y-%m-%d').date()
        except ValueError:
            return jsonify({"error": "Format tanggal harus YYYY-MM-DD."}), 400
        if tgl_selesai < tgl_mulai:
            return jsonify({"error": "tanggal_selesai tidak boleh sebelum tanggal_mulai."}), 400

        is_global = bool(data.get('is_global', False)) if current_user.role == 'super_admin' else False
        target_opd_id = None if current_user.role == 'super_admin' else current_user.opd_id

        jam_mulai, jam_selesai = None, None
        if data.get('jam_mulai'):
            try: jam_mulai = datetime.strptime(data['jam_mulai'], '%H:%M').time()
            except ValueError: return jsonify({"error": "Format jam_mulai harus HH:MM."}), 400
        if data.get('jam_selesai'):
            try: jam_selesai = datetime.strptime(data['jam_selesai'], '%H:%M').time()
            except ValueError: return jsonify({"error": "Format jam_selesai harus HH:MM."}), 400
        if jam_mulai and jam_selesai and jam_selesai <= jam_mulai:
            return jsonify({"error": "Jam selesai harus lebih besar dari jam mulai."}), 400

        invited_set = set()
        if not is_global:
            raw_ids = data.get('invited_opd_ids') or []
            for oid in raw_ids:
                if oid is not None and str(oid).strip() != '':
                    invited_set.add(int(oid))
            if target_opd_id is not None:
                invited_set.add(int(target_opd_id))
            if not invited_set:
                return jsonify({"error": "Pilih minimal satu instansi OPD yang diundang."}), 400

        lat = data.get('latitude_target')
        lng = data.get('longitude_target')

        kegiatan = JadwalKegiatan(
            nama_kegiatan=str(data['nama_kegiatan']).strip(), keterangan=data.get('keterangan', ''),
            alamat_lokasi=data.get('alamat_lokasi', ''),
            latitude_target=float(lat) if lat else None,
            longitude_target=float(lng) if lng else None,
            radius_toleransi=int(data.get('radius_toleransi', 100)),
            tanggal_mulai=tgl_mulai, tanggal_selesai=tgl_selesai,
            jam_mulai=jam_mulai, jam_selesai=jam_selesai,
            is_global=is_global, opd_id=target_opd_id, created_by=current_user.id
        )
        db.session.add(kegiatan)
        db.session.flush()

        for oid in sorted(invited_set):
            db.session.add(UndanganKegiatan(kegiatan_id=kegiatan.id, opd_id=oid))

        jumlah_opd = len(invited_set)
        catat_audit(current_user.id, 'CREATE_KEGIATAN', 'jadwal_kegiatan',
            f"Membuat kegiatan '{kegiatan.nama_kegiatan}' ({'GLOBAL' if is_global else 'INTERNAL'}) undangan {jumlah_opd} OPD",
            target_record_id=str(kegiatan.id), auto_commit=False)
        db.session.commit()

        return jsonify({"message": "Jadwal kegiatan berhasil dibuat.", "kegiatan_id": kegiatan.id,
            "is_global": is_global, "jumlah_opd_diundang": jumlah_opd}), 201
    except Exception as e:
        db.session.rollback()
        print(f"\u274c [CREATE_KEGIATAN] Error: {e}")
        return jsonify({"error": f"Gagal membuat kegiatan: {str(e)}"}), 500


@api_blueprint.route('/kegiatan', methods=['GET'])
@token_required
def get_kegiatan(current_user):
    """Daftar kegiatan. Super Admin=semua, Admin OPD=Global+diundang."""
    if current_user.role not in ('admin_opd', 'super_admin'):
        return jsonify({"error": "Akses Ditolak."}), 403
    # pyrefly: ignore [missing-import]
    from sqlalchemy import or_
    if current_user.role == 'super_admin':
        query = JadwalKegiatan.query
    else:
        invited_ids = [u.kegiatan_id for u in UndanganKegiatan.query.filter_by(opd_id=current_user.opd_id).all()]
        conditions = [JadwalKegiatan.is_global == True, JadwalKegiatan.opd_id == current_user.opd_id]
        if invited_ids:
            conditions.append(JadwalKegiatan.id.in_(invited_ids))
        query = JadwalKegiatan.query.filter(or_(*conditions))

    kegiatan_list = query.order_by(JadwalKegiatan.tanggal_mulai.desc()).all()
    result = []
    for k in kegiatan_list:
        invited_opds = [{"id": u.opd_id, "nama_opd": u.opd.nama_opd if u.opd else "?"} for u in k.undangan_opd]
        opd_pembuat_nama = (
            k.opd.nama_opd
            if k.opd
            else ("Pemerintah Daerah (Global)" if k.is_global else "Super Admin")
        )
        is_owner = (current_user.role == 'super_admin') or (
            not k.is_global and k.opd_id is not None and k.opd_id == current_user.opd_id
        )
        can_manage = bool(is_owner)

        if can_manage:
            hadir_count = PresensiKegiatan.query.filter_by(kegiatan_id=k.id).count()
        else:
            hadir_count = (
                db.session.query(PresensiKegiatan.id)
                .outerjoin(UserAsn, UserAsn.nip == PresensiKegiatan.nip)
                .outerjoin(UserNonAsn, UserNonAsn.nik == PresensiKegiatan.nip)
                .filter(
                    PresensiKegiatan.kegiatan_id == k.id,
                    or_(
                        UserAsn.opd_id == current_user.opd_id,
                        UserNonAsn.opd_id == current_user.opd_id,
                    ),
                )
                .count()
            )

        result.append({
            "id": k.id, "nama_kegiatan": k.nama_kegiatan, "keterangan": k.keterangan,
            "alamat_lokasi": k.alamat_lokasi, "latitude_target": k.latitude_target,
            "longitude_target": k.longitude_target, "radius_toleransi": k.radius_toleransi,
            "tanggal_mulai": k.tanggal_mulai.strftime('%Y-%m-%d'),
            "tanggal_selesai": k.tanggal_selesai.strftime('%Y-%m-%d'),
            "jam_mulai": k.jam_mulai.strftime('%H:%M') if k.jam_mulai else None,
            "jam_selesai": k.jam_selesai.strftime('%H:%M') if k.jam_selesai else None,
            "is_global": k.is_global, "opd_id": k.opd_id,
            "opd_pembuat_nama": opd_pembuat_nama,
            "is_owner": is_owner,
            "can_manage": can_manage,
            "invited_opds": invited_opds, "jumlah_opd_diundang": len(invited_opds),
            "jumlah_hadir": hadir_count,
            "created_at": k.created_at.strftime('%Y-%m-%d %H:%M:%S') if k.created_at else None,
        })
    return jsonify({"data": result}), 200


@api_blueprint.route('/kegiatan/<int:id>', methods=['PUT'])
@token_required
def update_kegiatan(current_user, id):
    """Perbarui jadwal kegiatan dan daftar undangan OPD (khusus pemilik atau Super Admin)."""
    if current_user.role not in ('admin_opd', 'super_admin'):
        return jsonify({"error": "Akses Ditolak."}), 403
    try:
        kegiatan = JadwalKegiatan.query.get(id)
        if not kegiatan:
            return jsonify({"error": "Kegiatan tidak ditemukan."}), 404

        if current_user.role == 'admin_opd':
            if kegiatan.is_global:
                return jsonify({"error": "Kegiatan Global hanya bisa diubah oleh Super Admin."}), 403
            if kegiatan.opd_id != current_user.opd_id:
                return jsonify({"error": "Anda tidak memiliki izin mengubah kegiatan milik OPD lain."}), 403

        data = request.get_json()
        if not data:
            return jsonify({"error": "Payload JSON wajib diisi."}), 400

        nama_kegiatan = str(data.get('nama_kegiatan') or '').strip()
        if not nama_kegiatan:
            return jsonify({"error": "Nama kegiatan wajib diisi."}), 400

        if not data.get('tanggal_mulai') or not data.get('tanggal_selesai'):
            return jsonify({"error": "tanggal_mulai dan tanggal_selesai wajib diisi."}), 400

        try:
            tgl_mulai = datetime.strptime(data['tanggal_mulai'], '%Y-%m-%d').date()
            tgl_selesai = datetime.strptime(data['tanggal_selesai'], '%Y-%m-%d').date()
        except ValueError:
            return jsonify({"error": "Format tanggal harus YYYY-MM-DD."}), 400
        if tgl_selesai < tgl_mulai:
            return jsonify({"error": "tanggal_selesai tidak boleh sebelum tanggal_mulai."}), 400

        jam_mulai, jam_selesai = None, None
        if data.get('jam_mulai'):
            try:
                jam_mulai = datetime.strptime(data['jam_mulai'], '%H:%M').time()
            except ValueError:
                return jsonify({"error": "Format jam_mulai harus HH:MM."}), 400
        if data.get('jam_selesai'):
            try:
                jam_selesai = datetime.strptime(data['jam_selesai'], '%H:%M').time()
            except ValueError:
                return jsonify({"error": "Format jam_selesai harus HH:MM."}), 400
        if jam_mulai and jam_selesai and jam_selesai <= jam_mulai:
            return jsonify({"error": "Jam selesai harus lebih besar dari jam mulai."}), 400

        is_global = bool(data.get('is_global', kegiatan.is_global)) if current_user.role == 'super_admin' else False

        invited_set = set()
        if not is_global:
            raw_ids = data.get('invited_opd_ids') or []
            for oid in raw_ids:
                if oid is not None and str(oid).strip() != '':
                    invited_set.add(int(oid))
            if kegiatan.opd_id is not None:
                invited_set.add(int(kegiatan.opd_id))
            if not invited_set:
                return jsonify({"error": "Pilih minimal satu instansi OPD yang diundang."}), 400

        lat = data.get('latitude_target')
        lng = data.get('longitude_target')
        raw_radius = data.get('radius_toleransi', kegiatan.radius_toleransi or 100)
        try:
            radius_toleransi = int(raw_radius)
        except (TypeError, ValueError):
            return jsonify({"error": "Radius toleransi harus berupa angka."}), 400
        if radius_toleransi < 10:
            return jsonify({"error": "Radius toleransi minimal 10 meter."}), 400

        kegiatan.nama_kegiatan = nama_kegiatan
        kegiatan.keterangan = data.get('keterangan', '')
        kegiatan.alamat_lokasi = data.get('alamat_lokasi', '')
        kegiatan.latitude_target = float(lat) if lat not in (None, '') else None
        kegiatan.longitude_target = float(lng) if lng not in (None, '') else None
        kegiatan.radius_toleransi = radius_toleransi
        kegiatan.tanggal_mulai = tgl_mulai
        kegiatan.tanggal_selesai = tgl_selesai
        kegiatan.jam_mulai = jam_mulai
        kegiatan.jam_selesai = jam_selesai
        kegiatan.is_global = is_global

        UndanganKegiatan.query.filter_by(kegiatan_id=kegiatan.id).delete(synchronize_session=False)
        db.session.flush()
        for oid in sorted(invited_set):
            db.session.add(UndanganKegiatan(kegiatan_id=kegiatan.id, opd_id=oid))

        jumlah_opd = len(invited_set)
        catat_audit(
            current_user.id,
            'UPDATE_KEGIATAN',
            'jadwal_kegiatan',
            f"Mengubah kegiatan '{kegiatan.nama_kegiatan}' ({'GLOBAL' if is_global else 'INTERNAL'}) undangan {jumlah_opd} OPD",
            target_record_id=str(kegiatan.id),
            auto_commit=False,
        )
        db.session.commit()

        return jsonify({
            "message": "Jadwal kegiatan berhasil diperbarui.",
            "kegiatan_id": kegiatan.id,
            "is_global": is_global,
            "jumlah_opd_diundang": jumlah_opd,
        }), 200
    except Exception as e:
        db.session.rollback()
        print(f"\u274c [UPDATE_KEGIATAN] Error: {e}")
        return jsonify({"error": f"Gagal memperbarui kegiatan: {str(e)}"}), 500


@api_blueprint.route('/kegiatan/<int:id>', methods=['DELETE'])
@token_required
def delete_kegiatan(current_user, id):
    """Hapus kegiatan beserta undangan + presensi (cascade)."""
    if current_user.role not in ('admin_opd', 'super_admin'):
        return jsonify({"error": "Akses Ditolak."}), 403
    try:
        kegiatan = JadwalKegiatan.query.get(id)
        if not kegiatan:
            return jsonify({"error": "Kegiatan tidak ditemukan."}), 404
        if current_user.role == 'admin_opd':
            if kegiatan.is_global:
                return jsonify({"error": "Kegiatan Global hanya bisa dihapus Super Admin."}), 403
            if kegiatan.opd_id != current_user.opd_id:
                return jsonify({"error": "Kegiatan ini bukan milik OPD Anda."}), 403
        nama = kegiatan.nama_kegiatan
        db.session.delete(kegiatan)
        catat_audit(current_user.id, 'DELETE_KEGIATAN', 'jadwal_kegiatan',
            f"Menghapus kegiatan '{nama}'", target_record_id=str(id), auto_commit=False)
        db.session.commit()
        return jsonify({"message": f"Kegiatan '{nama}' berhasil dihapus."}), 200
    except Exception as e:
        db.session.rollback()
        return jsonify({"error": f"Gagal menghapus kegiatan: {str(e)}"}), 500


@api_blueprint.route('/kegiatan/active', methods=['GET'])
def get_active_kegiatan():
    """Kegiatan aktif hari ini - difilter berdasarkan OPD device kiosk (bila device_sn dikirim)."""
    from models import get_wib_time
    from sqlalchemy import or_

    now = get_wib_time()
    today, ct = now.date(), now.time()

    device_sn = request.args.get('device_sn', '').strip()
    device_opd_id = None
    query = JadwalKegiatan.query.filter(
        JadwalKegiatan.tanggal_mulai <= today,
        JadwalKegiatan.tanggal_selesai >= today,
    )

    if device_sn:
        device = Device.query.get(device_sn)
        if not device or not device.verified or device.opd_id is None:
            return jsonify({
                "error": "DeviceUnbound",
                "message": "Perangkat belum terikat ke instansi atau sudah diputus."
            }), 403
        device_opd_id = device.opd_id
        invited_ids = [
            u.kegiatan_id for u in UndanganKegiatan.query.filter_by(opd_id=device_opd_id).all()
        ]
        conditions = [
            JadwalKegiatan.is_global == True,
            JadwalKegiatan.opd_id == device_opd_id,
        ]
        if invited_ids:
            conditions.append(JadwalKegiatan.id.in_(invited_ids))
        query = query.filter(or_(*conditions))

    all_today = query.order_by(JadwalKegiatan.jam_mulai.asc(), JadwalKegiatan.id.asc()).all()
    result = []
    for k in all_today:
        if k.jam_mulai and ct < k.jam_mulai:
            status_waktu = "BELUM_MULAI"
            is_open_now = False
        elif k.jam_selesai and ct > k.jam_selesai:
            status_waktu = "SELESAI"
            is_open_now = False
        else:
            status_waktu = "BERLANGSUNG"
            is_open_now = True

        result.append({
            "id": k.id,
            "nama_kegiatan": k.nama_kegiatan,
            "keterangan": k.keterangan,
            "alamat_lokasi": k.alamat_lokasi,
            "is_global": k.is_global,
            "opd_id": k.opd_id,
            "tanggal_mulai": k.tanggal_mulai.strftime('%Y-%m-%d'),
            "tanggal_selesai": k.tanggal_selesai.strftime('%Y-%m-%d'),
            "jam_mulai": k.jam_mulai.strftime('%H:%M') if k.jam_mulai else None,
            "jam_selesai": k.jam_selesai.strftime('%H:%M') if k.jam_selesai else None,
            "status_waktu": status_waktu,
            "is_open_now": is_open_now,
        })

    priority_map = {"BERLANGSUNG": 0, "BELUM_MULAI": 1, "SELESAI": 2}
    result.sort(key=lambda item: (priority_map.get(item["status_waktu"], 9), item["jam_mulai"] or "", item["id"]))

    return jsonify({
        "server_date": today.strftime('%Y-%m-%d'),
        "server_time": now.strftime('%H:%M:%S'),
        "device_opd_id": device_opd_id,
        "data": result,
    }), 200


@api_blueprint.route('/predict/kegiatan', methods=['POST'])
def predict_kegiatan():
    """Presensi kegiatan via face scan + validasi device/OPD + duplicate check."""
    if 'photo' not in request.files:
        return jsonify({"error": "Image file is required"}), 400
    t_req = time.perf_counter()
    device_klien_sn = request.form.get("device_sn", "WEB_APP_01")
    device = Device.query.get(device_klien_sn)
    if not device or not device.verified or device.opd_id is None:
        return jsonify({
            "error": "DeviceUnbound",
            "message": "Perangkat telah diputus aksesnya oleh server. Silakan aktivasi ulang."
        }), 403

    kegiatan_id = request.form.get("kegiatan_id", type=int)
    if not kegiatan_id:
        return jsonify({"error": "kegiatan_id wajib diisi."}), 400

    kegiatan = JadwalKegiatan.query.get(kegiatan_id)
    if not kegiatan:
        return jsonify({"error": "Kegiatan tidak ditemukan."}), 404

    from models import get_wib_time
    now = get_wib_time()
    today = now.date()
    if not (kegiatan.tanggal_mulai <= today <= kegiatan.tanggal_selesai):
        return jsonify({"error": "Kegiatan tidak aktif hari ini."}), 403
    if kegiatan.jam_mulai and now.time() < kegiatan.jam_mulai:
        return jsonify({"error": f"Kegiatan belum dimulai (mulai {kegiatan.jam_mulai.strftime('%H:%M')})."}), 403
    if kegiatan.jam_selesai and now.time() > kegiatan.jam_selesai:
        return jsonify({"error": f"Kegiatan sudah berakhir (selesai {kegiatan.jam_selesai.strftime('%H:%M')})."}), 403

    photo = request.files['photo']
    if not allowed_file(photo.filename):
        return jsonify({"error": "File type not allowed."}), 400

    temp_filename = f"{uuid4().hex}.jpg"
    image_path = os.path.join(TEMP_DIR, temp_filename)
    photo.save(image_path)
    t_emb = time.perf_counter()
    try:
        test_embedding = get_embedding(image_path, allow_fallback=False)
    finally:
        try:
            if os.path.exists(image_path):
                os.remove(image_path)
        except Exception:
            pass
    embed_ms = _elapsed_ms(t_emb)

    if test_embedding is None:
        total_ms = _elapsed_ms(t_req)
        print(
            f"\n🔴 [KEGIATAN] [MODE:{EMBEDDING_STORAGE_MODE}] NO_FACE_DETECTED | Device: {device_klien_sn} | "
            f"Kecepatan: {_fmt_timing_ms(embed_ms=embed_ms, total_ms=total_ms)}\n"
        )
        return jsonify({
            "error": "NO_FACE_DETECTED",
            "message": "Wajah tidak terdeteksi dengan jelas."
        }), 400

    # Isolasi kandidat: hanya pegawai aktif di database (dan OPD terundang bila tidak global)
    if kegiatan.is_global:
        candidate_ids = {
            u.nip for u in UserAsn.query.filter_by(approval_status='approved').all() if u.nip
        } | {
            na.nik for na in UserNonAsn.query.filter_by(approval_status='approved').all() if na.nik
        }
    else:
        invited = {u.opd_id for u in UndanganKegiatan.query.filter_by(kegiatan_id=kegiatan_id).all()}
        if kegiatan.opd_id:
            invited.add(kegiatan.opd_id)
        candidate_ids = set()
        for oid in invited:
            candidate_ids.update(_get_opd_candidate_ids(oid))

    t_match = time.perf_counter()
    match_res = _match_face_multi_gate(
        test_embedding,
        candidate_ids=candidate_ids,
        centroid_threshold=THRESHOLD,
        mean_threshold=FACE_MEAN_THRESHOLD,
        margin_gap=FACE_MARGIN_GAP,
        require_margin=True,
    )
    match_ms = _elapsed_ms(t_match)
    top1 = match_res["top1"]
    top2 = match_res["top2"]
    best_nip = top1["nip"] if top1 else "unknown"
    best_name = top1["name"] if top1 else "unknown"
    similarity_pct, mean_pct, max_pct, gap_pct = _extract_score_pcts(match_res)

    if not match_res["matched"] or best_nip == "unknown":
        total_ms = _elapsed_ms(t_req)
        print(
            f"\n🔴 [KEGIATAN] [MODE:{EMBEDDING_STORAGE_MODE}] UNKNOWN FACE ({match_res['reason']}) | "
            f"Centroid: {similarity_pct}% | Mean: {mean_pct}% | Max: {max_pct}% | Gap: {gap_pct}% | "
            f"Evaluated: {match_res['evaluated']} | Kecepatan: {_fmt_timing_ms(embed_ms, match_ms, total_ms)}"
        )
        if top1:
            print(f"   ↳ Top1: {top1['name']} ({top1['nip']})")
        if top2:
            print(f"   ↳ Top2: {top2['name']} ({top2['nip']})")
        return jsonify({"error": "UNKNOWN_FACE", "message": "Wajah tidak dikenali."}), 401

    user = UserAsn.query.filter_by(nip=best_nip).first() or UserNonAsn.query.filter_by(nik=best_nip).first()
    if not user:
        return jsonify({"error": "User tidak ditemukan."}), 404

    if user.approval_status == 'pending':
        return jsonify({"error": "Akun Anda sedang menunggu persetujuan Admin."}), 403
    if user.approval_status == 'rejected':
        return jsonify({"error": "Registrasi Anda telah ditolak oleh Admin."}), 403

    # OPD Validation (sertakan OPD pembuat kegiatan)
    if not kegiatan.is_global:
        invited = {u.opd_id for u in UndanganKegiatan.query.filter_by(kegiatan_id=kegiatan_id).all()}
        if kegiatan.opd_id:
            invited.add(kegiatan.opd_id)
        user_invited = user.opd_id in invited
        if (not user_invited) and (not isinstance(user, UserNonAsn)):
            user_invited = UserAksesOpd.query.filter(
                UserAksesOpd.user_nip == user.nip,
                UserAksesOpd.opd_id.in_(list(invited)),
                UserAksesOpd.approval_status == 'approved'
            ).first() is not None
        if not user_invited:
            opd_name = user.opd.nama_opd if user.opd else "?"
            total_ms = _elapsed_ms(t_req)
            print(
                f"\n🟡 [KEGIATAN] [MODE:{EMBEDDING_STORAGE_MODE}] OPD DITOLAK: {user.nama_lengkap} ({best_nip} | {opd_name}) | "
                f"Centroid: {similarity_pct}% | Kecepatan: {_fmt_timing_ms(embed_ms, match_ms, total_ms)}"
            )
            return jsonify({"error": "OPD_NOT_INVITED",
                "message": f"Instansi Anda ({opd_name}) tidak diundang ke kegiatan ini."}), 403

    # Duplicate check
    existing = PresensiKegiatan.query.filter_by(kegiatan_id=kegiatan_id, nip=best_nip).first()
    if existing:
        waktu_dup = existing.waktu_scan.strftime("%H:%M:%S")
        total_ms = _elapsed_ms(t_req)
        print(
            f"\n🟡 [KEGIATAN] [MODE:{EMBEDDING_STORAGE_MODE}] DUPLIKAT: {user.nama_lengkap} ({best_nip}) | "
            f"Centroid: {similarity_pct}% | Mean: {mean_pct}% | Max: {max_pct}% | Gap: {gap_pct}% | "
            f"Kecepatan: {_fmt_timing_ms(embed_ms, match_ms, total_ms)}"
        )
        return jsonify({
            "nip": best_nip,
            "name": user.nama_lengkap,
            "status": f"{user.nama_lengkap} sudah tercatat hadir pada kegiatan ini.",
            "is_duplicate": True,
            "kegiatan": kegiatan.nama_kegiatan,
            "waktu": waktu_dup,
        }), 200

    # Insert
    lat_scan = request.form.get('latitude_scan', type=float)
    lng_scan = request.form.get('longitude_scan', type=float)
    new_record = PresensiKegiatan(kegiatan_id=kegiatan_id, nip=best_nip,
        waktu_scan=now, device_sn=device_klien_sn,
        latitude_scan=lat_scan, longitude_scan=lng_scan)
    db.session.add(new_record)
    db.session.commit()
    total_ms = _elapsed_ms(t_req)
    print(
        f"\n🟢 [KEGIATAN] [MODE:{EMBEDDING_STORAGE_MODE}] HADIR: {user.nama_lengkap} ({best_nip}) | "
        f"Kegiatan: {kegiatan.nama_kegiatan} | Centroid: {similarity_pct}% | Mean: {mean_pct}% | Max: {max_pct}% | Gap: {gap_pct}% | "
        f"Evaluated: {match_res['evaluated']} | Device: {device_klien_sn}\n"
        f"   ↳ Kecepatan: {_fmt_timing_ms(embed_ms, match_ms, total_ms)}\n"
    )
    return jsonify({"nip": best_nip, "name": user.nama_lengkap,
        "status": "Kehadiran Kegiatan Berhasil", "kegiatan": kegiatan.nama_kegiatan,
        "waktu": now.strftime("%H:%M:%S"), "is_duplicate": False}), 200


@api_blueprint.route('/report/kegiatan', methods=['GET'])
@token_required
def report_kegiatan(current_user):
    """Laporan presensi kegiatan dengan visibilitas 3 tingkat, filter lengkap, dan paginasi."""
    if current_user.role not in ('admin_opd', 'super_admin'):
        return jsonify({"error": "Akses Ditolak."}), 403

    kegiatan_id = request.args.get('kegiatan_id', type=int)
    start_date_str = request.args.get('start_date', '').strip()
    end_date_str = request.args.get('end_date', '').strip()
    opd_id_filter = request.args.get('opd_id', type=int)
    kategori_filter = request.args.get('kategori', '').strip().lower()
    cakupan_filter = request.args.get('cakupan', '').strip().lower()
    device_sn_filter = request.args.get('device_sn', '').strip()
    search = request.args.get('search', '').strip()
    sort_by = request.args.get('sort', 'newest').strip().lower()
    page = max(1, request.args.get('page', 1, type=int) or 1)
    raw_per_page = request.args.get('per_page', 20, type=int) or 20
    per_page = max(1, min(raw_per_page, 100000))

    start_date_val = None
    end_date_val = None
    if start_date_str:
        try:
            start_date_val = datetime.strptime(start_date_str, '%Y-%m-%d').date()
        except ValueError:
            return jsonify({"error": "Format start_date harus YYYY-MM-DD."}), 400
    if end_date_str:
        try:
            end_date_val = datetime.strptime(end_date_str, '%Y-%m-%d').date()
        except ValueError:
            return jsonify({"error": "Format end_date harus YYYY-MM-DD."}), 400
    if start_date_val and end_date_val and start_date_val > end_date_val:
        return jsonify({"error": "Tanggal mulai tidak boleh melebihi tanggal selesai."}), 400

    rbac_query = db.session.query(
        PresensiKegiatan, JadwalKegiatan, UserAsn, UserNonAsn, DataPegawai
    ).join(
        JadwalKegiatan, PresensiKegiatan.kegiatan_id == JadwalKegiatan.id
    ).outerjoin(
        UserAsn, UserAsn.nip == PresensiKegiatan.nip
    ).outerjoin(
        UserNonAsn, UserNonAsn.nik == PresensiKegiatan.nip
    ).outerjoin(
        DataPegawai, DataPegawai.nip == PresensiKegiatan.nip
    )

    if current_user.role == 'admin_opd':
        rbac_query = rbac_query.filter(db.or_(
            JadwalKegiatan.opd_id == current_user.opd_id,
            UserAsn.opd_id == current_user.opd_id,
            UserNonAsn.opd_id == current_user.opd_id,
        ))

    # Ekstrak opsi dropdown dari cakupan RBAC sebelum filter pengguna diterapkan
    device_rows = rbac_query.with_entities(PresensiKegiatan.device_sn).distinct().all()
    available_devices = sorted({row[0] for row in device_rows if row[0] and str(row[0]).strip()})

    if current_user.role == 'super_admin':
        opd_objs = MasterOpd.query.order_by(MasterOpd.nama_opd.asc()).all()
    else:
        opd_pairs = rbac_query.with_entities(UserAsn.opd_id, UserNonAsn.opd_id).distinct().all()
        visible_opd_ids = set()
        if current_user.opd_id is not None:
            visible_opd_ids.add(current_user.opd_id)
        for asn_oid, non_asn_oid in opd_pairs:
            if asn_oid is not None:
                visible_opd_ids.add(asn_oid)
            if non_asn_oid is not None:
                visible_opd_ids.add(non_asn_oid)
        opd_objs = (
            MasterOpd.query.filter(MasterOpd.id.in_(list(visible_opd_ids)))
            .order_by(MasterOpd.nama_opd.asc())
            .all()
            if visible_opd_ids
            else []
        )
    available_opds = [{"id": o.id, "nama_opd": o.nama_opd} for o in opd_objs]

    query = rbac_query
    if kegiatan_id:
        query = query.filter(PresensiKegiatan.kegiatan_id == kegiatan_id)
    if start_date_val:
        query = query.filter(PresensiKegiatan.waktu_scan >= datetime.combine(start_date_val, time_type.min))
    if end_date_val:
        query = query.filter(PresensiKegiatan.waktu_scan <= datetime.combine(end_date_val, time_type.max))
    if opd_id_filter:
        query = query.filter(db.or_(
            UserAsn.opd_id == opd_id_filter,
            UserNonAsn.opd_id == opd_id_filter,
        ))
    if kategori_filter in ('non_asn', 'non-asn'):
        query = query.filter(UserNonAsn.id.isnot(None))
    elif kategori_filter == 'asn':
        query = query.filter(UserNonAsn.id.is_(None))
    if cakupan_filter == 'global':
        query = query.filter(JadwalKegiatan.is_global.is_(True))
    elif cakupan_filter == 'internal':
        query = query.filter(JadwalKegiatan.is_global.is_(False))
    if device_sn_filter:
        query = query.filter(PresensiKegiatan.device_sn == device_sn_filter)
    if search:
        like_term = f'%{search}%'
        query = query.filter(db.or_(
            PresensiKegiatan.nip.ilike(like_term),
            UserAsn.nama_lengkap.ilike(like_term),
            UserNonAsn.nama_lengkap.ilike(like_term),
            DataPegawai.nama_lengkap.ilike(like_term),
            JadwalKegiatan.nama_kegiatan.ilike(like_term),
        ))

    summary_rows = query.with_entities(
        PresensiKegiatan.id,
        UserAsn.opd_id,
        UserNonAsn.id,
        UserNonAsn.opd_id,
    ).all()
    total = len(summary_rows)
    total_non_asn = sum(1 for r in summary_rows if r[2] is not None)
    total_asn = total - total_non_asn
    distinct_opds = {
        (r[3] if r[2] is not None else r[1])
        for r in summary_rows
        if (r[3] if r[2] is not None else r[1]) is not None
    }

    if sort_by == 'oldest':
        order_clauses = (PresensiKegiatan.waktu_scan.asc(), PresensiKegiatan.id.asc())
    elif sort_by == 'name_asc':
        name_expr = db.func.coalesce(
            UserNonAsn.nama_lengkap,
            UserAsn.nama_lengkap,
            DataPegawai.nama_lengkap,
            PresensiKegiatan.nip,
        )
        order_clauses = (name_expr.asc(), PresensiKegiatan.waktu_scan.desc())
    elif sort_by == 'kegiatan_asc':
        order_clauses = (JadwalKegiatan.nama_kegiatan.asc(), PresensiKegiatan.waktu_scan.desc())
    else:
        order_clauses = (PresensiKegiatan.waktu_scan.desc(), PresensiKegiatan.id.desc())

    records = query.order_by(*order_clauses).offset((page - 1) * per_page).limit(per_page).all()

    data = []
    for pk, kg, usr_asn, usr_non_asn, pegawai in records:
        if usr_non_asn:
            nama_lengkap = usr_non_asn.nama_lengkap
            opd_id_row = usr_non_asn.opd_id
            opd_name = usr_non_asn.opd.nama_opd if usr_non_asn.opd else '-'
            kategori = 'Non-ASN'
        elif usr_asn:
            nama_lengkap = usr_asn.nama_lengkap
            opd_id_row = usr_asn.opd_id
            opd_name = usr_asn.opd.nama_opd if usr_asn.opd else '-'
            kategori = 'ASN'
        else:
            nama_lengkap = pegawai.nama_lengkap if pegawai else pk.nip
            opd_id_row = None
            opd_name = '-'
            kategori = 'ASN'

        opd_pembuat_nama = (
            kg.opd.nama_opd
            if kg.opd
            else ("Pemerintah Daerah (Global)" if kg.is_global else "Super Admin")
        )
        data.append({
            "id": pk.id,
            "nip": pk.nip,
            "nama_lengkap": nama_lengkap,
            "kategori": kategori,
            "opd_id": opd_id_row,
            "opd": opd_name,
            "kegiatan_id": kg.id,
            "nama_kegiatan": kg.nama_kegiatan,
            "is_global": kg.is_global,
            "cakupan": "Global" if kg.is_global else "Internal",
            "opd_pembuat_nama": opd_pembuat_nama,
            "waktu_scan": pk.waktu_scan.strftime('%Y-%m-%d %H:%M:%S'),
            "device_sn": pk.device_sn,
        })

    return jsonify({
        "data": data,
        "total_records": total,
        "current_page": page,
        "per_page": per_page,
        "total_pages": math.ceil(total / per_page) if per_page > 0 else 1,
        "summary": {
            "total_hadir": total,
            "total_asn": total_asn,
            "total_non_asn": total_non_asn,
            "total_opd": len(distinct_opds),
        },
        "filter_options": {
            "devices": available_devices,
            "opds": available_opds,
        },
    }), 200


# ==========================================
# 12. MODUL MANAJEMEN JAM KERJA & SISTEM ROSTER SHIFT (PLAN_JAM_KERJA.md)
# ==========================================

@api_blueprint.route('/jam-kerja', methods=['GET'])
@token_required
def get_jam_kerja_list(current_user):
    """
    Mengambil daftar profil Master Jam Kerja.
    - Super Admin: dapat melihat seluruh shift (atau filter ?opd_id=).
    - Admin OPD: melihat shift Global (opd_id IS NULL) + shift khusus OPD miliknya.
    """
    opd_id_param = request.args.get('opd_id', type=int)
    query = MasterJamKerja.query

    if current_user.role == 'admin_opd':
        query = query.filter(
            db.or_(MasterJamKerja.opd_id.is_(None), MasterJamKerja.opd_id == current_user.opd_id)
        )
    elif opd_id_param is not None:
        query = query.filter(
            db.or_(MasterJamKerja.opd_id.is_(None), MasterJamKerja.opd_id == opd_id_param)
        )

    shifts = query.order_by(MasterJamKerja.opd_id.nullsfirst(), MasterJamKerja.id.asc()).all()

    result = []
    for s in shifts:
        d = _serialize_shift_json(s)
        d["jumlah_pegawai_default"] = User.query.filter_by(jam_kerja_id=s.id).count()
        d["jumlah_roster_aktif"] = RosterJadwalShift.query.filter_by(jam_kerja_id=s.id).count()
        result.append(d)

    return jsonify({"data": result}), 200


@api_blueprint.route('/jam-kerja', methods=['POST'])
@token_required
def create_jam_kerja(current_user):
    """Membuat profil Master Jam Kerja baru."""
    if current_user.role not in ('super_admin', 'admin_opd'):
        return jsonify({"error": "Akses ditolak."}), 403

    data = request.get_json() or {}
    nama_shift = (data.get('nama_shift') or '').strip()
    if not nama_shift:
        return jsonify({"error": "Nama shift wajib diisi."}), 400

    required_times = [
        'jam_masuk', 'jam_pulang',
        'mulai_scan_masuk', 'akhir_scan_masuk',
        'mulai_scan_pulang', 'akhir_scan_pulang'
    ]
    parsed_times = {}
    for field in required_times:
        val = data.get(field)
        if not val:
            return jsonify({"error": f"Field '{field}' wajib diisi (HH:MM)."}), 400
        parsed_times[field] = _parse_time_val(val)

    # Admin OPD hanya boleh membuat shift khusus instansinya sendiri
    if current_user.role == 'admin_opd':
        target_opd_id = current_user.opd_id
    else:
        raw_opd = data.get('opd_id')
        target_opd_id = int(raw_opd) if raw_opd not in (None, '', 'null', 0, '0') else None

    new_shift = MasterJamKerja(
        nama_shift=nama_shift,
        jam_masuk=parsed_times['jam_masuk'],
        jam_pulang=parsed_times['jam_pulang'],
        mulai_scan_masuk=parsed_times['mulai_scan_masuk'],
        akhir_scan_masuk=parsed_times['akhir_scan_masuk'],
        mulai_scan_pulang=parsed_times['mulai_scan_pulang'],
        akhir_scan_pulang=parsed_times['akhir_scan_pulang'],
        menit_toleransi=int(data.get('menit_toleransi') or 0),
        is_lintas_hari=bool(data.get('is_lintas_hari', False)),
        abaikan_libur=bool(data.get('abaikan_libur', False)),
        opd_id=target_opd_id,
    )
    db.session.add(new_shift)
    db.session.commit()

    catat_audit(
        current_user.id, 'CREATE_JAM_KERJA', 'master_jam_kerja',
        f"Membuat profil jam kerja '{nama_shift}' ({'Global' if target_opd_id is None else f'OPD #{target_opd_id}'})",
        target_record_id=str(new_shift.id)
    )
    return jsonify({
        "message": f"Profil jam kerja '{nama_shift}' berhasil dibuat.",
        "data": _serialize_shift_json(new_shift)
    }), 201


@api_blueprint.route('/jam-kerja/<int:shift_id>', methods=['PUT'])
@token_required
def update_jam_kerja(current_user, shift_id):
    """Memperbarui profil Master Jam Kerja."""
    if current_user.role not in ('super_admin', 'admin_opd'):
        return jsonify({"error": "Akses ditolak."}), 403

    shift = MasterJamKerja.query.get(shift_id)
    if not shift:
        return jsonify({"error": "Profil jam kerja tidak ditemukan."}), 404

    if current_user.role == 'admin_opd' and shift.opd_id != current_user.opd_id:
        return jsonify({"error": "Admin OPD hanya dapat mengubah profil jam kerja khusus instansinya sendiri."}), 403

    data = request.get_json() or {}
    if 'nama_shift' in data and str(data['nama_shift']).strip():
        shift.nama_shift = str(data['nama_shift']).strip()

    for field in ['jam_masuk', 'jam_pulang', 'mulai_scan_masuk', 'akhir_scan_masuk', 'mulai_scan_pulang', 'akhir_scan_pulang']:
        if field in data and data[field]:
            setattr(shift, field, _parse_time_val(data[field]))

    if 'menit_toleransi' in data:
        shift.menit_toleransi = max(0, int(data.get('menit_toleransi') or 0))
    if 'is_lintas_hari' in data:
        shift.is_lintas_hari = bool(data['is_lintas_hari'])
    if 'abaikan_libur' in data:
        shift.abaikan_libur = bool(data['abaikan_libur'])

    if current_user.role == 'super_admin' and 'opd_id' in data:
        raw_opd = data.get('opd_id')
        shift.opd_id = int(raw_opd) if raw_opd not in (None, '', 'null', 0, '0') else None

    db.session.commit()
    catat_audit(
        current_user.id, 'UPDATE_JAM_KERJA', 'master_jam_kerja',
        f"Memperbarui profil jam kerja '{shift.nama_shift}'",
        target_record_id=str(shift.id)
    )
    return jsonify({
        "message": f"Profil jam kerja '{shift.nama_shift}' berhasil diperbarui.",
        "data": _serialize_shift_json(shift)
    }), 200


@api_blueprint.route('/jam-kerja/<int:shift_id>', methods=['DELETE'])
@token_required
def delete_jam_kerja(current_user, shift_id):
    """Menghapus profil Master Jam Kerja (dilindungi jika masih digunakan di roster)."""
    if current_user.role not in ('super_admin', 'admin_opd'):
        return jsonify({"error": "Akses ditolak."}), 403

    shift = MasterJamKerja.query.get(shift_id)
    if not shift:
        return jsonify({"error": "Profil jam kerja tidak ditemukan."}), 404

    if current_user.role == 'admin_opd' and shift.opd_id != current_user.opd_id:
        return jsonify({"error": "Admin OPD tidak dapat menghapus profil jam kerja Global atau milik OPD lain."}), 403

    roster_count = RosterJadwalShift.query.filter_by(jam_kerja_id=shift.id).count()
    if roster_count > 0:
        return jsonify({
            "error": f"Profil '{shift.nama_shift}' sedang dipakai pada {roster_count} jadwal roster aktif. Hapus/ubah jadwal roster terlebih dahulu."
        }), 409

    # Lepas penugasan default pada users_asn & users_non_asn sebelum hapus
    UserAsn.query.filter_by(jam_kerja_id=shift.id).update({"jam_kerja_id": None})
    UserNonAsn.query.filter_by(jam_kerja_id=shift.id).update({"jam_kerja_id": None})
    nama = shift.nama_shift
    db.session.delete(shift)
    db.session.commit()

    catat_audit(
        current_user.id, 'DELETE_JAM_KERJA', 'master_jam_kerja',
        f"Menghapus profil jam kerja '{nama}'",
        target_record_id=str(shift_id)
    )
    return jsonify({"message": f"Profil jam kerja '{nama}' berhasil dihapus."}), 200


@api_blueprint.route('/users/<int:user_id>/jam-kerja', methods=['PUT'])
@token_required
def assign_user_jam_kerja(current_user, user_id):
    """Menetapkan jam kerja default seorang pegawai (ASN / Non-ASN)."""
    if current_user.role not in ('super_admin', 'admin_opd'):
        return jsonify({"error": "Akses ditolak."}), 403

    data = request.get_json() or {}
    role_hint = (data.get('role') or request.args.get('role') or '').lower()
    nip_hint = (data.get('nip') or '').strip()

    if nip_hint:
        target_user = UserAsn.query.filter_by(nip=nip_hint).first() or UserNonAsn.query.filter_by(nik=nip_hint).first()
    elif role_hint == 'non_asn':
        target_user = UserNonAsn.query.get(user_id)
    elif role_hint == 'asn':
        target_user = UserAsn.query.get(user_id)
    else:
        target_user = UserAsn.query.get(user_id) or UserNonAsn.query.get(user_id)

    if not target_user:
        return jsonify({"error": "Pegawai tidak ditemukan."}), 404

    if current_user.role == 'admin_opd' and target_user.opd_id != current_user.opd_id:
        return jsonify({"error": "Pegawai ini bukan dari instansi OPD Anda."}), 403

    raw_shift_id = data.get('jam_kerja_id')
    if raw_shift_id in (None, '', 'null', 0, '0'):
        target_user.jam_kerja_id = None
        shift_name = "Default Global"
    else:
        shift = MasterJamKerja.query.get(int(raw_shift_id))
        if not shift:
            return jsonify({"error": "Profil jam kerja tidak ditemukan."}), 404
        if shift.opd_id is not None and shift.opd_id != target_user.opd_id:
            return jsonify({"error": "Profil jam kerja tersebut khusus untuk OPD lain."}), 400
        target_user.jam_kerja_id = shift.id
        shift_name = shift.nama_shift

    target_tbl = "users_non_asn" if isinstance(target_user, UserNonAsn) else "users_asn"
    db.session.commit()
    catat_audit(
        current_user.id, 'ASSIGN_JAM_KERJA', target_tbl,
        f"Menetapkan jam kerja '{shift_name}' untuk {target_user.nama_lengkap} ({target_user.nip})",
        target_record_id=str(target_user.id)
    )
    return jsonify({
        "message": f"Jam kerja {target_user.nama_lengkap} berhasil diatur ke '{shift_name}'.",
        "user_id": target_user.id,
        "jam_kerja_id": target_user.jam_kerja_id,
        "nama_shift": shift_name
    }), 200


@api_blueprint.route('/users/bulk-jam-kerja', methods=['POST'])
@token_required
def bulk_assign_user_jam_kerja(current_user):
    """Menetapkan jam kerja default secara massal berdasarkan daftar user_ids atau nips (mendukung ASN & Non-ASN)."""
    if current_user.role not in ('super_admin', 'admin_opd'):
        return jsonify({"error": "Akses ditolak."}), 403

    data = request.get_json() or {}
    user_ids = data.get('user_ids') or []
    nips = data.get('nips') or []
    role_hint = (data.get('role') or '').lower()
    raw_shift_id = data.get('jam_kerja_id')

    if not user_ids and not nips:
        return jsonify({"error": "Pilih minimal satu pegawai (user_ids atau nips)."}), 400

    shift = None
    shift_name = "Default Global"
    if raw_shift_id not in (None, '', 'null', 0, '0'):
        shift = MasterJamKerja.query.get(int(raw_shift_id))
        if not shift:
            return jsonify({"error": "Profil jam kerja tidak ditemukan."}), 404
        shift_name = shift.nama_shift

    matched_users = []
    if nips:
        str_nips = [str(n) for n in nips]
        q_asn = UserAsn.query.filter(UserAsn.nip.in_(str_nips))
        q_na = UserNonAsn.query.filter(UserNonAsn.nik.in_(str_nips))
        if current_user.role == 'admin_opd':
            q_asn = q_asn.filter_by(opd_id=current_user.opd_id)
            q_na = q_na.filter_by(opd_id=current_user.opd_id)
        matched_users = list(q_asn.all()) + list(q_na.all())
    else:
        int_ids = [int(uid) for uid in user_ids]
        if role_hint != 'non_asn':
            q_asn = UserAsn.query.filter(UserAsn.id.in_(int_ids))
            if current_user.role == 'admin_opd':
                q_asn = q_asn.filter_by(opd_id=current_user.opd_id)
            matched_users.extend(q_asn.all())
        if role_hint in ('', 'non_asn'):
            q_na = UserNonAsn.query.filter(UserNonAsn.id.in_(int_ids))
            if current_user.role == 'admin_opd':
                q_na = q_na.filter_by(opd_id=current_user.opd_id)
            matched_users.extend(q_na.all())

    for u in matched_users:
        u.jam_kerja_id = shift.id if shift else None

    db.session.commit()
    catat_audit(
        current_user.id, 'BULK_ASSIGN_JAM_KERJA', 'users_asn/users_non_asn',
        f"Menetapkan jam kerja '{shift_name}' secara massal untuk {len(matched_users)} pegawai",
        target_record_id=str(shift.id if shift else 0)
    )
    return jsonify({
        "message": f"Berhasil menetapkan jam kerja '{shift_name}' untuk {len(matched_users)} pegawai.",
        "updated_count": len(matched_users),
        "jam_kerja_id": shift.id if shift else None,
        "nama_shift": shift_name
    }), 200


@api_blueprint.route('/roster', methods=['GET'])
@token_required
def get_roster_matrix(current_user):
    """
    Mengambil matriks jadwal shift bulanan pegawai (ASN dari users_asn, Non-ASN dari users_non_asn):
    Query params: ?opd_id=X&bulan=MM&tahun=YYYY&role=asn|non_asn
    """
    if current_user.role not in ('super_admin', 'admin_opd'):
        return jsonify({"error": "Akses ditolak."}), 403

    now_wib = get_wib_time()
    bulan = request.args.get('bulan', now_wib.month, type=int)
    tahun = request.args.get('tahun', now_wib.year, type=int)
    role_filter = request.args.get('role', '', type=str).lower()
    opd_id_param = request.args.get('opd_id', type=int)

    effective_opd_id = current_user.opd_id if current_user.role == 'admin_opd' else opd_id_param

    import calendar
    _, last_day = calendar.monthrange(tahun, bulan)
    start_dt = date_type(tahun, bulan, 1)
    end_dt = date_type(tahun, bulan, last_day)

    include_asn = role_filter != 'non_asn'
    include_non_asn = role_filter in ('', 'non_asn')

    asn_employees = []
    if include_asn:
        q_asn = UserAsn.query
        if effective_opd_id:
            q_asn = q_asn.filter_by(opd_id=effective_opd_id)
        asn_employees = [u for u in q_asn.order_by(UserAsn.nama_lengkap.asc()).all() if _is_employee_account(u)]

    non_asn_employees = []
    if include_non_asn:
        q_na = UserNonAsn.query
        if effective_opd_id:
            q_na = q_na.filter_by(opd_id=effective_opd_id)
        non_asn_employees = list(q_na.order_by(UserNonAsn.nama_lengkap.asc()).all())

    employees = asn_employees + non_asn_employees
    asn_ids = [u.id for u in asn_employees]
    na_ids = [u.id for u in non_asn_employees]

    roster_rows = []
    if asn_ids:
        roster_rows.extend(
            RosterJadwalShift.query.filter(
                RosterJadwalShift.user_id.in_(asn_ids),
                RosterJadwalShift.tanggal >= start_dt,
                RosterJadwalShift.tanggal <= end_dt
            ).all()
        )
    if na_ids:
        roster_rows.extend(
            RosterJadwalShift.query.filter(
                RosterJadwalShift.non_asn_id.in_(na_ids),
                RosterJadwalShift.tanggal >= start_dt,
                RosterJadwalShift.tanggal <= end_dt
            ).all()
        )

    shifts_by_id = {s.id: s for s in MasterJamKerja.query.all()}
    global_fallback = _get_global_fallback_shift_dict()

    roster_map = {}
    for r in roster_rows:
        target_uid = r.non_asn_id if r.non_asn_id is not None else r.user_id
        uid_str = str(target_uid)
        d_str = r.tanggal.strftime("%Y-%m-%d")
        s_obj = shifts_by_id.get(r.jam_kerja_id)
        roster_map.setdefault(uid_str, {})[d_str] = {
            "id": r.id,
            "jam_kerja_id": r.jam_kerja_id,
            "nama_shift": s_obj.nama_shift if s_obj else "-",
            "jam_baku": f"{s_obj.jam_masuk.strftime('%H:%M')}-{s_obj.jam_pulang.strftime('%H:%M')}" if s_obj else "-",
            "is_lintas_hari": bool(s_obj.is_lintas_hari) if s_obj else False,
            "abaikan_libur": bool(s_obj.abaikan_libur) if s_obj else False,
            "keterangan": r.keterangan or "",
        }

    emp_list = []
    for u in employees:
        def_s = shifts_by_id.get(u.jam_kerja_id) if u.jam_kerja_id else None
        emp_list.append({
            "user_id": u.id,
            "nip": u.nip,
            "nama": u.nama_lengkap,
            "role": u.role,
            "opd_id": u.opd_id,
            "nama_opd": u.opd.nama_opd if u.opd else "-",
            "default_jam_kerja_id": u.jam_kerja_id,
            "default_nama_shift": def_s.nama_shift if def_s else global_fallback["nama_shift"],
            "default_jam_baku": f"{def_s.jam_masuk.strftime('%H:%M')}-{def_s.jam_pulang.strftime('%H:%M')}" if def_s else global_fallback["jam_baku"],
        })

    return jsonify({
        "bulan": bulan,
        "tahun": tahun,
        "days_in_month": last_day,
        "employees": emp_list,
        "pegawai": emp_list,
        "shifts": [_serialize_shift_json(s) for s in shifts_by_id.values()],
        "roster": roster_map,
    }), 200


@api_blueprint.route('/roster/batch', methods=['POST'])
@token_required
def save_roster_batch(current_user):
    """
    Menyimpan / menghapus plotting roster untuk banyak sel sekaligus (ASN & Non-ASN).
    """
    if current_user.role not in ('super_admin', 'admin_opd'):
        return jsonify({"error": "Akses ditolak."}), 403

    data = request.get_json() or {}
    entries = data.get('entries') or []
    role_hint = (data.get('role') or '').lower()
    if not entries:
        return jsonify({"error": "Daftar entries roster tidak boleh kosong."}), 400

    upserted = 0
    deleted = 0
    for item in entries:
        uid = item.get('user_id')
        item_role = (item.get('role') or role_hint).lower()
        tgl_str = item.get('tanggal')
        raw_shift_id = item.get('jam_kerja_id')
        ket = (item.get('keterangan') or '').strip() or None

        if not uid or not tgl_str:
            continue

        if item_role == 'non_asn':
            target_user = UserNonAsn.query.get(int(uid))
        elif item_role == 'asn':
            target_user = UserAsn.query.get(int(uid))
        else:
            target_user = UserAsn.query.get(int(uid)) or UserNonAsn.query.get(int(uid))

        if not target_user:
            continue
        if current_user.role == 'admin_opd' and target_user.opd_id != current_user.opd_id:
            continue

        try:
            tgl = datetime.strptime(tgl_str, '%Y-%m-%d').date()
        except ValueError:
            continue

        is_na = isinstance(target_user, UserNonAsn)
        if is_na:
            existing = RosterJadwalShift.query.filter_by(non_asn_id=target_user.id, tanggal=tgl).first()
        else:
            existing = RosterJadwalShift.query.filter_by(user_id=target_user.id, tanggal=tgl).first()

        if raw_shift_id in (None, '', 'null', 0, '0'):
            if existing:
                db.session.delete(existing)
                deleted += 1
        else:
            shift = MasterJamKerja.query.get(int(raw_shift_id))
            if not shift:
                continue
            if existing:
                existing.jam_kerja_id = shift.id
                existing.keterangan = ket
            else:
                db.session.add(RosterJadwalShift(
                    user_id=None if is_na else target_user.id,
                    non_asn_id=target_user.id if is_na else None,
                    tanggal=tgl,
                    jam_kerja_id=shift.id,
                    keterangan=ket
                ))
            upserted += 1

    db.session.commit()
    catat_audit(
        current_user.id, 'SAVE_ROSTER_BATCH', 'roster_jadwal_shift',
        f"Menyimpan {upserted} jadwal roster & mereset {deleted} jadwal ke default",
        target_record_id=str(upserted + deleted)
    )
    return jsonify({
        "message": f"Roster berhasil diperbarui ({upserted} disimpan, {deleted} dikembalikan ke default).",
        "upserted": upserted,
        "deleted": deleted
    }), 200


@api_blueprint.route('/roster/swap', methods=['PUT'])
@token_required
def swap_roster_shift(current_user):
    """
    Menangani pertukaran jadwal jaga (Tukar Jaga) antara 2 pegawai pada tanggal tertentu.
    """
    if current_user.role not in ('super_admin', 'admin_opd'):
        return jsonify({"error": "Akses ditolak."}), 403

    data = request.get_json() or {}
    user_a_id = data.get('user_a_id')
    user_b_id = data.get('user_b_id')
    role_hint = (data.get('role') or '').lower()
    tgl_str = data.get('tanggal')
    catatan = (data.get('keterangan') or '').strip()

    if not user_a_id or not user_b_id or not tgl_str:
        return jsonify({"error": "user_a_id, user_b_id, dan tanggal wajib diisi."}), 400
    if int(user_a_id) == int(user_b_id) and role_hint != '':
        return jsonify({"error": "Pilih dua pegawai yang berbeda untuk tukar jaga."}), 400

    try:
        tgl = datetime.strptime(tgl_str, '%Y-%m-%d').date()
    except ValueError:
        return jsonify({"error": "Format tanggal harus YYYY-MM-DD."}), 400

    if role_hint == 'non_asn':
        user_a = UserNonAsn.query.get(int(user_a_id))
        user_b = UserNonAsn.query.get(int(user_b_id))
    else:
        user_a = UserAsn.query.get(int(user_a_id)) or UserNonAsn.query.get(int(user_a_id))
        user_b = UserAsn.query.get(int(user_b_id)) or UserNonAsn.query.get(int(user_b_id))

    if not user_a or not user_b:
        return jsonify({"error": "Salah satu pegawai tidak ditemukan."}), 404

    if current_user.role == 'admin_opd':
        if user_a.opd_id != current_user.opd_id or user_b.opd_id != current_user.opd_id:
            return jsonify({"error": "Kedua pegawai harus berasal dari instansi OPD Anda."}), 403

    shift_a = _resolve_active_shift(user_a, tgl)
    shift_b = _resolve_active_shift(user_b, tgl)

    if not shift_a.get("id") or not shift_b.get("id"):
        return jsonify({"error": "Pastikan kedua pegawai memiliki profil jam kerja aktif."}), 400

    ket_a = catatan or f"Tukar Jaga dengan {user_b.nama_lengkap}"
    ket_b = catatan or f"Tukar Jaga dengan {user_a.nama_lengkap}"

    is_a_na = isinstance(user_a, UserNonAsn)
    is_b_na = isinstance(user_b, UserNonAsn)

    roster_a = (
        RosterJadwalShift.query.filter_by(non_asn_id=user_a.id, tanggal=tgl).first()
        if is_a_na else RosterJadwalShift.query.filter_by(user_id=user_a.id, tanggal=tgl).first()
    )
    if roster_a:
        roster_a.jam_kerja_id = shift_b["id"]
        roster_a.keterangan = ket_a
    else:
        db.session.add(RosterJadwalShift(
            user_id=None if is_a_na else user_a.id,
            non_asn_id=user_a.id if is_a_na else None,
            tanggal=tgl, jam_kerja_id=shift_b["id"], keterangan=ket_a
        ))

    roster_b = (
        RosterJadwalShift.query.filter_by(non_asn_id=user_b.id, tanggal=tgl).first()
        if is_b_na else RosterJadwalShift.query.filter_by(user_id=user_b.id, tanggal=tgl).first()
    )
    if roster_b:
        roster_b.jam_kerja_id = shift_a["id"]
        roster_b.keterangan = ket_b
    else:
        db.session.add(RosterJadwalShift(
            user_id=None if is_b_na else user_b.id,
            non_asn_id=user_b.id if is_b_na else None,
            tanggal=tgl, jam_kerja_id=shift_a["id"], keterangan=ket_b
        ))

    db.session.commit()
    catat_audit(
        current_user.id, 'SWAP_ROSTER', 'roster_jadwal_shift',
        f"Tukar jaga tanggal {tgl_str}: {user_a.nama_lengkap} ({shift_a['nama_shift']} -> {shift_b['nama_shift']}) <-> {user_b.nama_lengkap}",
        target_record_id=f"{user_a.id}-{user_b.id}"
    )
    return jsonify({
        "message": f"Tukar jaga tanggal {tgl_str} antara {user_a.nama_lengkap} dan {user_b.nama_lengkap} berhasil disimpan."
    }), 200


# SPOT synchronization and cron management endpoints (Super Admin only for configuration & queue console)
@api_blueprint.route('/spot/status', methods=['GET'])
@token_required
def get_spot_sync_status(current_user):
    if current_user.role != 'super_admin':
        return jsonify({"error": "Akses khusus Super Admin."}), 403

    from api.spot_sync import get_spot_config

    cfg = get_spot_config()
    total_cnt = PresensiAsn.query.count()
    synced_cnt = PresensiAsn.query.filter_by(spot_sync_status='synced').count()
    pending_cnt = PresensiAsn.query.filter_by(spot_sync_status='pending').count()
    failed_cnt = PresensiAsn.query.filter_by(spot_sync_status='failed').count()

    devices = [
        {"sn": d.sn, "name": d.name or d.device_name or d.sn, "verified": bool(d.verified)}
        for d in Device.query.all()
    ]

    return jsonify({
        "config": cfg,
        "summary": {
            "total": total_cnt,
            "synced": synced_cnt,
            "pending": pending_cnt,
            "failed": failed_cnt,
        },
        "devices": devices,
    }), 200


@api_blueprint.route('/spot/config', methods=['PUT'])
@token_required
def update_spot_sync_config(current_user):
    if current_user.role != 'super_admin':
        return jsonify({"error": "Akses khusus Super Admin."}), 403

    from api.spot_sync import update_spot_config

    data = request.get_json(silent=True) or {}
    updated = update_spot_config(data)
    catat_audit(
        current_user.id,
        'UPDATE_SPOT_CONFIG',
        'app_settings',
        f"Memperbarui konfigurasi SPOT (URL: {updated['spot_base_url']}, Interval Cron: {updated['spot_cron_interval_minutes']} menit)",
        target_record_id='SPOT_CONFIG',
    )
    return jsonify({
        "message": "Konfigurasi sinkronisasi SPOT berhasil disimpan.",
        "config": updated,
    }), 200


@api_blueprint.route('/spot/logs', methods=['GET'])
@token_required
def get_spot_sync_logs(current_user):
    if current_user.role != 'super_admin':
        return jsonify({"error": "Akses khusus Super Admin."}), 403

    from api.spot_sync import get_spot_config, format_attlog_line

    cfg = get_spot_config()
    status_filter = request.args.get('status', '', type=str).strip().lower()
    start_date_str = request.args.get('start_date', '', type=str).strip()
    end_date_str = request.args.get('end_date', '', type=str).strip()
    search = request.args.get('search', '', type=str).strip()
    page = max(1, request.args.get('page', 1, type=int))
    limit = min(max(1, request.args.get('limit', 25, type=int)), 200)

    q = PresensiAsn.query
    if status_filter in ('pending', 'synced', 'failed'):
        q = q.filter(PresensiAsn.spot_sync_status == status_filter)
    if start_date_str:
        try:
            q = q.filter(PresensiAsn.tanggal_tugas >= datetime.strptime(start_date_str, '%Y-%m-%d').date())
        except ValueError:
            pass
    if end_date_str:
        try:
            q = q.filter(PresensiAsn.tanggal_tugas <= datetime.strptime(end_date_str, '%Y-%m-%d').date())
        except ValueError:
            pass
    if search:
        q = q.filter(
            db.or_(
                PresensiAsn.nama_lengkap.ilike(f'%{search}%'),
                PresensiAsn.nip.ilike(f'%{search}%'),
                PresensiAsn.user_pin.ilike(f'%{search}%'),
                PresensiAsn.device_sn.ilike(f'%{search}%'),
            )
        )

    total_records = q.count()
    total_pages = max(1, math.ceil(total_records / limit))
    safe_page = min(page, total_pages)
    rows = (
        q.order_by(PresensiAsn.waktu_scan.desc())
        .offset((safe_page - 1) * limit)
        .limit(limit)
        .all()
    )

    opds_by_id = {o.id: o.nama_opd for o in MasterOpd.query.all()}
    data = []
    for r in rows:
        data.append({
            "log_id": r.log_id,
            "nip": r.nip,
            "user_pin": r.user_pin,
            "nama_lengkap": r.nama_lengkap,
            "opd_id": r.opd_id,
            "nama_opd": opds_by_id.get(r.opd_id) or "-",
            "tanggal_tugas": r.tanggal_tugas.strftime("%Y-%m-%d") if r.tanggal_tugas else None,
            "waktu_scan": r.waktu_scan.strftime("%Y-%m-%d %H:%M:%S") if r.waktu_scan else None,
            "tipe_absen": r.tipe_absen,
            "status_kehadiran": r.status_kehadiran,
            "device_sn": r.device_sn,
            "payload": format_attlog_line(r, config=cfg),
            "spot_sync_status": r.spot_sync_status,
            "spot_synced_at": r.spot_synced_at.strftime("%Y-%m-%d %H:%M:%S") if r.spot_synced_at else None,
            "spot_response": r.spot_response,
        })

    return jsonify({
        "data": data,
        "total_records": total_records,
        "total_pages": total_pages,
        "current_page": safe_page,
    }), 200


@api_blueprint.route('/spot/handshake-devices', methods=['POST'])
@token_required
def handshake_all_spot_devices(current_user):
    if current_user.role != 'super_admin':
        return jsonify({"error": "Akses khusus Super Admin."}), 403

    from api.spot_sync import get_spot_config, handshake_spot_device

    cfg = get_spot_config()
    data = request.get_json(silent=True) or {}
    base_url = (data.get('base_url') or cfg['spot_base_url']).strip()

    sns = [d.sn for d in Device.query.all() if d.sn]
    override_sn = cfg.get('spot_override_sn')
    if override_sn and override_sn not in sns:
        sns.insert(0, override_sn)

    results = []
    success_count = 0
    failed_count = 0
    for sn in sns:
        res = handshake_spot_device(sn, base_url=base_url)
        if res.get('ok'):
            success_count += 1
        else:
            failed_count += 1
        results.append(res)

    catat_audit(
        current_user.id,
        'SPOT_HANDSHAKE_DEVICES',
        'devices',
        f"Handshake {len(sns)} perangkat Kiosk ke server SPOT ({base_url}): {success_count} berhasil, {failed_count} gagal",
        target_record_id=str(len(sns)),
    )
    return jsonify({
        "message": f"Handshake perangkat ke SPOT selesai: {success_count} berhasil, {failed_count} gagal.",
        "success_count": success_count,
        "failed_count": failed_count,
        "results": results,
    }), 200


@api_blueprint.route('/spot/sync-pending', methods=['POST'])
@token_required
def sync_pending_spot_logs(current_user):
    if current_user.role not in ('super_admin', 'admin_opd'):
        return jsonify({"error": "Akses ditolak."}), 403

    from api.spot_sync import sync_pending_batch

    data = request.get_json(silent=True) or {}
    base_url = (data.get('base_url') or '').strip() or None
    limit = min(int(data.get('limit') or 100), 500)
    include_failed = data.get('include_failed', True)
    opd_id = current_user.opd_id if current_user.role == 'admin_opd' else data.get('opd_id')

    batch_res = sync_pending_batch(
        limit=limit,
        opd_id=opd_id,
        include_failed=bool(include_failed),
        base_url=base_url,
        trigger_source='manual',
        commit=True,
    )
    if batch_res.get('locked'):
        return jsonify(batch_res), 409

    catat_audit(
        current_user.id,
        'SPOT_SYNC_BATCH',
        'presensi_asn',
        batch_res.get('summary') or batch_res.get('message'),
        target_record_id=str(batch_res.get('synced_count', 0)),
    )
    return jsonify(batch_res), 200


@api_blueprint.route('/spot/test-push', methods=['POST'])
@token_required
def test_push_spot_single(current_user):
    if current_user.role not in ('super_admin', 'admin_opd'):
        return jsonify({"error": "Akses ditolak."}), 403

    from api.spot_sync import push_attlog_to_spot, get_spot_config

    cfg = get_spot_config()
    data = request.get_json(silent=True) or {}
    log_id = data.get('log_id')
    base_url = (data.get('base_url') or cfg['spot_base_url']).strip()

    if log_id:
        row = PresensiAsn.query.get(int(log_id))
    else:
        row = PresensiAsn.query.order_by(PresensiAsn.waktu_scan.desc()).first()

    if not row:
        return jsonify({"error": "Data log presensi_asn tidak ditemukan."}), 404

    if current_user.role == 'admin_opd' and row.opd_id != current_user.opd_id:
        return jsonify({"error": "Akses ditolak untuk log instansi lain."}), 403

    res = push_attlog_to_spot(row, base_url=base_url, commit=True, config=cfg)
    return jsonify(res), 200


@api_blueprint.route('/spot/sync-pegawai-csv', methods=['POST'])
@token_required
def sync_pegawai_from_spot_csv(current_user):
    if current_user.role != 'super_admin':
        return jsonify({"error": "Akses khusus Super Admin."}), 403

    if 'file' not in request.files:
        return jsonify({"error": "File CSV data pegawai wajib diunggah."}), 400

    file_obj = request.files['file']
    filename = (file_obj.filename or '').lower()
    if not filename.endswith('.csv'):
        return jsonify({"error": "Format file harus .csv dari ekspor SPOT."}), 400

    raw_bytes = file_obj.read()
    try:
        raw_text = raw_bytes.decode('utf-8-sig')
    except UnicodeDecodeError:
        raw_text = raw_bytes.decode('latin-1', errors='replace')

    from api.spot_sync import parse_spot_pegawai_csv, sync_pegawai_records_to_db

    records = parse_spot_pegawai_csv(raw_text)
    if not records:
        return jsonify({"error": "Tidak ada baris pegawai valid (nip, nama, pin) di file CSV."}), 400

    summary = sync_pegawai_records_to_db(records)
    catat_audit(
        current_user.id,
        'SYNC_PEGAWAI_CSV',
        'data_pegawai',
        (
            f"Sinkronisasi CSV SPOT ({summary['total_csv_rows']} baris): "
            f"+{summary['inserted_data_pegawai']} pegawai baru, "
            f"{summary['updated_pins']} PIN diperbarui, "
            f"{summary['synced_users_asn']} users_asn & {summary['synced_presensi_asn']} log disinkronkan"
        ),
        target_record_id=str(summary['total_csv_rows']),
    )
    return jsonify({
        "message": (
            f"Sinkronisasi selesai: {summary['inserted_data_pegawai']} ASN baru ditambahkan, "
            f"{summary['updated_pins']} PIN diperbarui, {summary['synced_users_asn']} akun ASN & "
            f"{summary['synced_presensi_asn']} log diselaraskan."
        ),
        **summary,
    }), 200


@api_blueprint.route('/manage-asn/migrate-to-non-asn', methods=['POST'])
@token_required
def migrate_misclassified_asn_to_non_asn(current_user):
    """Pindahkan pegawai salah kamar dari users_asn ke users_non_asn beserta folder biometrik dan log-nya."""
    if current_user.role != 'super_admin':
        return jsonify({"error": "Akses khusus Super Admin."}), 403

    data = request.get_json(silent=True) or {}
    old_nip = str(data.get('nip') or '').strip()
    target_nik = str(data.get('nik') or '').strip()
    if not old_nip or len(target_nik) != 16 or not target_nik.isdigit():
        return jsonify({"error": "NIP sumber dan NIK tujuan (16 digit angka) wajib diisi."}), 400

    asn_user = UserAsn.query.filter_by(nip=old_nip).first()
    if not asn_user:
        return jsonify({"error": f"Pegawai ASN dengan NIP '{old_nip}' tidak ditemukan."}), 404
    if asn_user.role != 'asn':
        return jsonify({"error": "Akun bertipe admin/operator tidak boleh dipindahkan langsung; gunakan pemisahan akun admin."}), 400
    if UserNonAsn.query.filter_by(nik=target_nik).first():
        return jsonify({"error": f"NIK '{target_nik}' sudah terdaftar di users_non_asn."}), 409

    eff_opd_id = asn_user.opd_id or 1
    non_asn = UserNonAsn(
        nik=target_nik,
        nama_lengkap=asn_user.nama_lengkap,
        opd_id=eff_opd_id,
        jam_kerja_id=asn_user.jam_kerja_id,
        is_face_registered=asn_user.is_face_registered,
        approval_status=asn_user.approval_status,
        created_at=asn_user.created_at,
    )
    db.session.add(non_asn)
    db.session.flush()

    moved_logs = 0
    for pa in PresensiAsn.query.filter_by(user_id=asn_user.id).all():
        db.session.add(PresensiNonAsn(
            non_asn_id=non_asn.id,
            nik=target_nik,
            nama_lengkap=pa.nama_lengkap,
            opd_id=pa.opd_id or eff_opd_id,
            jam_kerja_id=pa.jam_kerja_id,
            tanggal_tugas=pa.tanggal_tugas,
            waktu_scan=pa.waktu_scan,
            tipe_absen=pa.tipe_absen,
            status_kehadiran=pa.status_kehadiran,
            keterlambatan_menit=pa.keterlambatan_menit,
            device_sn=pa.device_sn,
            foto_presensi=pa.foto_presensi,
        ))
        db.session.delete(pa)
        moved_logs += 1

    RosterJadwalShift.query.filter_by(user_id=asn_user.id).update(
        {"non_asn_id": non_asn.id, "user_id": None}
    )
    FaceEmbedding.query.filter_by(
        identity_key=old_nip,
        source_scope='primary',
    ).update(
        {
            "identity_key": target_nik,
            "user_id": None,
            "non_asn_id": non_asn.id,
            "display_name": non_asn.nama_lengkap,
        },
        synchronize_session=False,
    )
    FaceEmbedding.query.filter_by(user_id=asn_user.id).update(
        {"user_id": None},
        synchronize_session=False,
    )
    UserAksesOpd.query.filter_by(user_nip=old_nip).delete()
    db.session.delete(asn_user)
    db.session.commit()

    base_dir = os.getcwd()
    for folder in ("samples", "samples_embedding"):
        old_p = os.path.join(base_dir, folder, old_nip)
        new_p = os.path.join(base_dir, folder, target_nik)
        if os.path.exists(old_p) and not os.path.exists(new_p):
            os.rename(old_p, new_p)
            if folder == "samples_embedding":
                old_pkl = os.path.join(new_p, f"{old_nip}.pkl")
                new_pkl = os.path.join(new_p, f"{target_nik}.pkl")
                old_txt = os.path.join(new_p, f"{old_nip}.txt")
                new_txt = os.path.join(new_p, f"{target_nik}.txt")
                if os.path.exists(old_pkl) and not os.path.exists(new_pkl):
                    os.rename(old_pkl, new_pkl)
                if os.path.exists(old_txt):
                    os.remove(old_txt)
                with open(new_txt, "w", encoding="utf-8") as tf:
                    tf.write(f"[{target_nik}, {non_asn.nama_lengkap}]\n")

    invalidate_embedding_cache(old_nip)
    invalidate_embedding_cache(target_nik)

    catat_audit(
        current_user.id,
        'MIGRATE_ASN_TO_NON_ASN',
        'users_non_asn',
        f"Memindahkan '{non_asn.nama_lengkap}' ({old_nip} -> NIK {target_nik}) beserta {moved_logs} log presensi ke Non-ASN",
        target_record_id=target_nik,
    )
    return jsonify({
        "message": f"Pegawai '{non_asn.nama_lengkap}' berhasil dipindahkan ke Data Non-ASN (NIK {target_nik}) beserta {moved_logs} log presensi.",
        "non_asn_id": non_asn.id,
        "nik": target_nik,
        "moved_logs": moved_logs,
    }), 200


