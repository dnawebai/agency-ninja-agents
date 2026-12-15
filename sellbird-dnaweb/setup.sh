#!/usr/bin/env bash
# Installs Sellbird next to this folder and drops in the DNA WEB config.
# Usage: ./setup.sh [path-to-install]   (default: ~/sellbird)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
DEST="${1:-$HOME/sellbird}"
PY="$(command -v python3.13 || command -v python3.12 || command -v python3.11 || true)"
[ -n "$PY" ] || { echo "Need Python 3.11+ (macOS: brew install python@3.13)"; exit 1; }
[ -d "$DEST/.git" ] || git clone https://github.com/ethanplusai/sellbird.git "$DEST"
cd "$DEST"
"$PY" -m venv .venv
. .venv/bin/activate
pip install -q -e .
cp "$HERE/sellbird.local.yaml" sellbird.local.yaml
cp "$HERE/skills/product_knowledge.md" skills/product_knowledge.md
[ -f .env ] || cp .env.example .env
sellbird signals --confirm REVIEW_RATING,REVIEW_COUNT,UNCLAIMED_LISTING,MAPS_RANK,IN_LOCAL_PACK,CONTACT_FOUND,DECISION_MAKER_TITLE,LIKELY_OWNER,EMAIL_PATTERN,EMAIL_STATUS,CONTACT_FORM_URL,NO_SCHEMA_MARKUP
echo
echo "Installed in $DEST. Next: fill the TODOs in sellbird.local.yaml and the keys in .env (see SETUP.md)."
