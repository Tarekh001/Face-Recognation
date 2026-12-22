import os

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EMBEDDINGS_DIR = os.path.join(BASE_DIR, "samples_embedding")
ADMIN_EMBEDDINGS_DIR = os.path.join(BASE_DIR, "admin_embeddings")
TEMP_DIR = os.path.join(BASE_DIR, "temp")
THRESHOLD = max(0.75, float(os.environ.get("FACE_SIMILARITY_THRESHOLD", "0.78")))
FACE_MEAN_THRESHOLD = float(os.environ.get("FACE_MEAN_THRESHOLD", "0.73"))
FACE_MARGIN_GAP = float(os.environ.get("FACE_MARGIN_GAP", "0.05"))
FACE_OUTLIER_MIN_COHERENCE = float(os.environ.get("FACE_OUTLIER_MIN_COHERENCE", "0.60"))
ENABLE_FACE_IDENTIFY_TEST = os.environ.get("ENABLE_FACE_IDENTIFY_TEST", "false").lower() in ("1", "true", "yes")
EMBEDDING_STORAGE_MODE = os.environ.get("EMBEDDING_STORAGE_MODE", "dual").strip().lower()
if EMBEDDING_STORAGE_MODE not in ("disk", "dual", "db"):
    EMBEDDING_STORAGE_MODE = "dual"
EMBEDDING_MODEL_NAME = os.environ.get("EMBEDDING_MODEL_NAME", "keras_facenet_512").strip() or "keras_facenet_512"
ENABLE_STARTUP_EMBEDDING_SYNC = os.environ.get("ENABLE_STARTUP_EMBEDDING_SYNC", "false").lower() in ("1", "true", "yes")

# Create TEMP_DIR if it doesn’t exist
if not os.path.exists(TEMP_DIR):
    os.makedirs(TEMP_DIR)