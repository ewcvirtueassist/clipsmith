#!/usr/bin/env bash
# Starts Clipsmith inside a GitHub Codespace.
cd "$(dirname "$0")/.."
# Let the Codespaces forwarded address (https://<name>-8765.app.github.dev) use the app.
export CLIPSMITH_ALLOWED_HOSTS="${CODESPACE_NAME}-8765.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN:-app.github.dev}"
if [ -z "$GEMINI_API_KEY" ] && ! grep -q '^GEMINI_API_KEY=.\+' .env 2>/dev/null; then
  echo "NOTE: no Gemini key found. Open the .env file and add a line:  GEMINI_API_KEY=your-key"
fi
echo "Clipsmith is starting. Open it from the PORTS tab (port 8765, globe icon)."
exec .venv/bin/python -m uvicorn app.main:app --host 127.0.0.1 --port 8765
