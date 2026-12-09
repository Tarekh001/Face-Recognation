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

# Create TEMP_DIR if it doesn’t exist
if not os.path.exists(TEMP_DIR):
    os.makedirs(TEMP_DIR)