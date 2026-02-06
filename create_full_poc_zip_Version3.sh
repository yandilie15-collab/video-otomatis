#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="auto-video-publisher-poc"
ZIP_NAME="${PROJECT_DIR}.zip"

echo "Membuat scaffold lengkap PoC di folder: ${PROJECT_DIR}"

# Remove previous if exists
rm -rf "${PROJECT_DIR}"
mkdir -p "${PROJECT_DIR}"
cd "${PROJECT_DIR}"

# .gitignore
cat > .gitignore <<'GI'
# Temporary and secrets
tmp/
token.json
client_secrets.json
gcp_service_account.json
.env
.DS_Store
__pycache__/
GI

# README
cat > README.md <<'MD'
# Auto Video Publisher - Full PoC

Deskripsi
- FastAPI + Celery worker untuk membuat video dari teks (Google Cloud TTS primary, gTTS fallback), render multi-aspect (16:9, 9:16, 1:1), dan upload ke YouTube, TikTok, Facebook.
- S3-compatible storage optional for temporary assets.
- Docker + docker-compose untuk dev; k8s manifests + Terraform snippets untuk infra examples.

Prasyarat
- Python 3.9+
- ffmpeg di PATH
- Docker & docker-compose (opsional)
- Redis (untuk Celery)
- Google Cloud Project (Text-to-Speech) and OAuth for YouTube if testing upload
- Facebook App & Page token (for FB upload)
- TikTok app & token (Creator or Business as needed)
- AWS credentials (optional) for S3

Cara cepat (dev, local)
1. Tempatkan credentials yang diperlukan (client_secrets.json, gcp service account JSON, dsb) di folder project atau gunakan GitHub Secrets.
2. Build & run docker-compose:
   ```bash
   docker-compose up --build