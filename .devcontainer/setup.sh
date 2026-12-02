#!/usr/bin/env bash
# Runs once when the Codespace is created.
set -e
cd "$(dirname "$0")/.."
sudo apt-get update -y && sudo apt-get install -y ffmpeg
[ -d .venv ] || python3 -m venv .venv
.venv/bin/python -m pip install --upgrade pip
.venv/bin/python -m pip install -r requirements.txt
# Use Gemini. The key itself comes from the GEMINI_API_KEY Codespaces secret, never from this file.
if [ ! -f .env ]; then
  printf 'AI_PROVIDER=gemini\nGEMINI_MODEL=gemini-3.5-flash-lite\nWHISPER_MODEL=small\n' > .env
fi
[ -n "$GEMINI_API_KEY" ] || echo "NOTE: GEMINI_API_KEY secret not set. Add it in GitHub > Settings > Codespaces, then rebuild."
echo "Setup done."
