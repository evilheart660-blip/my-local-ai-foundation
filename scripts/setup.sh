#!/usr/bin/env bash
set -euo pipefail

MODEL="${OLLAMA_MODEL:-qwen3:8b}"
ALIAS="${OLLAMA_ALIAS:-my-ai}"

if ! command -v ollama >/dev/null 2>&1; then
  echo "Ollama is not installed."
  echo "Install it from https://ollama.com/download, then rerun this script."
  exit 1
fi

echo "Pulling model: ${MODEL}"
ollama pull "${MODEL}"

tmpfile="$(mktemp)"
trap 'rm -f "$tmpfile"' EXIT
cat > "$tmpfile" <<EOF
FROM ${MODEL}
EOF

echo "Creating local Ollama alias: ${ALIAS}"
ollama create "${ALIAS}" -f "$tmpfile"

echo
echo "Setup complete. Start chatting with:"
echo "  ollama run ${ALIAS}"
echo
echo "To choose a larger model:"
echo "  OLLAMA_MODEL=qwen3:14b ./scripts/setup.sh"
