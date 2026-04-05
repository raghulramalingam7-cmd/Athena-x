#!/bin/bash
# ── Athena-X Startup Script ───────────────────────────────────────────────────
# Usage: bash start.sh
# Optional env vars:
#   ATHENA_ADMIN_KEY   — Admin signup code  (default: Ath3na@Gully#2026!)
#   ATHENA_PORT        — Port               (default: 5000)
#   ATHENA_DEBUG       — Debug mode (0/1)   (default: 0)

cd "$(dirname "$0")"

echo ""
echo "Installing dependencies..."
pip install -r requirements.txt -q

echo ""
python app.py
