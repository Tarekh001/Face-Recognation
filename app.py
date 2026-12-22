import os
import warnings
from pathlib import Path

# Muat file .env secara otomatis jika tersedia di direktori root proyek
_env_path = Path(__file__).resolve().parent / ".env"
if _env_path.exists():
    for _raw in _env_path.read_text(encoding="utf-8").splitlines():
        _line = _raw.strip()
        if _line and not _line.startswith("#") and "=" in _line:
            _k, _v = _line.split("=", 1)
            os.environ.setdefault(_k.strip(), _v.strip())

from flask import Flask, request
from flask_cors import CORS
from api.routes import api_blueprint
from config.config import TEMP_DIR
from models import db

os.environ["TF_ENABLE_ONEDNN_OPTS"] = "0"
os.environ["TF_CPP_MIN_LOG_LEVEL"] = "3"
warnings.filterwarnings("ignore", category=DeprecationWarning)
os.makedirs(TEMP_DIR, exist_ok=True)

app = Flask(__name__)

# ── CORS Configuration (via environment variable CORS_ALLOWED_ORIGINS) ──
# Contoh di .env server:
#   CORS_ALLOWED_ORIGINS=https://asng-lintas.tangerangkab.my.id,http://127.0.0.1:5001,http://localhost:5001,http://127.0.0.1:5173,http://localhost:5173
# Atau kosong / "*" untuk mengizinkan semua origin (aman karena auth memakai Bearer JWT).
_raw_cors_origins = os.environ.get("CORS_ALLOWED_ORIGINS", "*").strip()
if not _raw_cors_origins or _raw_cors_origins == "*":
    _cors_origins = "*"
else:
    _cors_origins = [o.strip().rstrip("/") for o in _raw_cors_origins.split(",") if o.strip()]

CORS(
    app,
    resources={
        r"/api/*": {"origins": _cors_origins},
        r"/static/*": {"origins": _cors_origins},
    },
    methods=["GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS"],
    allow_headers=["Content-Type", "Authorization", "X-Requested-With", "Accept", "Origin"],
    expose_headers=["Content-Disposition"],
    supports_credentials=False,
    max_age=600,
)


@app.after_request
def _add_pna_and_cors_headers(response):
    # Mendukung Private Network Access (Chrome/Edge) saat frontend memanggil 127.0.0.1:5000
    if request.headers.get("Access-Control-Request-Private-Network", "").lower() == "true":
        response.headers["Access-Control-Allow-Private-Network"] = "true"
    return response

# ── PostgreSQL Connection ──
# Di server: set environment variables DB_HOST, DB_PORT, DB_NAME, DB_USER, DB_PASSWORD
# Di lokal  : nilai default di bawah ini yang akan dipakai
_db_host = os.environ.get('DB_HOST', 'localhost')
_db_port = os.environ.get('DB_PORT', '5434')          # lokal pakai 5434
_db_name = os.environ.get('DB_NAME', 'db_face_recognation_v3.0')
_db_user = os.environ.get('DB_USER', 'postgres')
_db_pass = os.environ.get('DB_PASSWORD', 'apalah123')

app.config['SQLALCHEMY_DATABASE_URI'] = (
    f'postgresql+psycopg2://{_db_user}:{_db_pass}@{_db_host}:{_db_port}/{_db_name}'
)
app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False
app.config['SQLALCHEMY_ENGINE_OPTIONS'] = {'pool_pre_ping': True}
app.config['SECRET_KEY'] = os.environ.get('SECRET_KEY', 'dev-secret-key-ganti-di-server')

db.init_app(app)

with app.app_context():
    try:
        from sqlalchemy import text
        db.session.execute(text("""
            CREATE TABLE IF NOT EXISTS master_jam_kerja (
                id SERIAL PRIMARY KEY,
                nama_shift VARCHAR(100) NOT NULL,
                jam_masuk TIME NOT NULL,
                jam_pulang TIME NOT NULL,
                mulai_scan_masuk TIME NOT NULL,
                akhir_scan_masuk TIME NOT NULL,
                mulai_scan_pulang TIME NOT NULL,
                akhir_scan_pulang TIME NOT NULL,
                menit_toleransi INTEGER DEFAULT 0,
                is_lintas_hari BOOLEAN DEFAULT FALSE,
                abaikan_libur BOOLEAN DEFAULT FALSE,
                opd_id INTEGER REFERENCES master_opd(id) ON DELETE SET NULL,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            );
        """))
        db.session.execute(text("""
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
        """))
        db.session.execute(text("""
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
        """))
        db.session.commit()

        # Auto-seed default MasterJamKerja profiles if empty
        from models import MasterJamKerja
        from datetime import time as time_type
        if MasterJamKerja.query.count() == 0:
            default_shifts = [
                MasterJamKerja(
                    nama_shift="Reguler ASN (5 Hari Kerja)",
                    jam_masuk=time_type(7, 30),
                    jam_pulang=time_type(16, 0),
                    mulai_scan_masuk=time_type(6, 0),
                    akhir_scan_masuk=time_type(12, 0),
                    mulai_scan_pulang=time_type(15, 0),
                    akhir_scan_pulang=time_type(20, 0),
                    menit_toleransi=30,
                    is_lintas_hari=False,
                    abaikan_libur=False,
                    opd_id=None,
                ),
                MasterJamKerja(
                    nama_shift="Shift Pagi Operasional",
                    jam_masuk=time_type(7, 0),
                    jam_pulang=time_type(15, 0),
                    mulai_scan_masuk=time_type(5, 30),
                    akhir_scan_masuk=time_type(10, 0),
                    mulai_scan_pulang=time_type(14, 0),
                    akhir_scan_pulang=time_type(18, 0),
                    menit_toleransi=15,
                    is_lintas_hari=False,
                    abaikan_libur=True,
                    opd_id=None,
                ),
                MasterJamKerja(
                    nama_shift="Shift Siang Operasional",
                    jam_masuk=time_type(14, 0),
                    jam_pulang=time_type(22, 0),
                    mulai_scan_masuk=time_type(12, 30),
                    akhir_scan_masuk=time_type(17, 0),
                    mulai_scan_pulang=time_type(21, 0),
                    akhir_scan_pulang=time_type(23, 59),
                    menit_toleransi=15,
                    is_lintas_hari=False,
                    abaikan_libur=True,
                    opd_id=None,
                ),
                MasterJamKerja(
                    nama_shift="Shift Malam (Lintas Hari)",
                    jam_masuk=time_type(21, 0),
                    jam_pulang=time_type(6, 0),
                    mulai_scan_masuk=time_type(19, 30),
                    akhir_scan_masuk=time_type(23, 59),
                    mulai_scan_pulang=time_type(5, 0),
                    akhir_scan_pulang=time_type(9, 0),
                    menit_toleransi=15,
                    is_lintas_hari=True,
                    abaikan_libur=True,
                    opd_id=None,
                ),
            ]
            db.session.add_all(default_shifts)
            db.session.commit()
            print("✅ [Schema] 4 Profil Master Jam Kerja default berhasil di-seed.")
    except Exception as _schema_err:
        db.session.rollback()
        print(f"⚠️ [Schema] Peringatan migrasi skema: {_schema_err}")
    try:
        from api.spot_sync import ensure_spot_settings_seeded
        ensure_spot_settings_seeded()
    except Exception:
        db.session.rollback()
    print(f"Database PostgreSQL ({_db_host}:{_db_port}/{_db_name}) berhasil terhubung")

app.register_blueprint(api_blueprint, url_prefix="/api")

if os.environ.get("SPOT_DISABLE_SCHEDULER", "").lower() not in ("1", "true"):
    from api.spot_scheduler import start_spot_cron_scheduler
    start_spot_cron_scheduler(app)

if __name__ == "__main__":
    _debug_mode = os.environ.get("FLASK_DEBUG", "0").lower() in ("1", "true", "yes")
    app.run(host="0.0.0.0", port=int(os.environ.get("PORT", "5000")), debug=_debug_mode, use_reloader=False)
