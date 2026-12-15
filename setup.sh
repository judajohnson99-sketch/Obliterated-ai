#!/usr/bin/env bash
# Install the runtime and download an abliterated GGUF model (CPU-only).
set -euo pipefail
MODEL_DIR="${MODEL_DIR:-$HOME/models}"
REPO="${MODEL_REPO:-mradermacher/Huihui-Qwen3.5-9B-abliterated-GGUF}"
FILE="${MODEL_FILE:-Huihui-Qwen3.5-9B-abliterated.Q4_K_M.gguf}"

python3 -m venv .venv
.venv/bin/pip install -q llama-cpp-python --extra-index-url https://abetlen.github.io/llama-cpp-python/whl/cpu

mkdir -p "$MODEL_DIR"
curl -L --fail -C - -o "$MODEL_DIR/$FILE" "https://huggingface.co/$REPO/resolve/main/$FILE"
echo "Model saved to $MODEL_DIR/$FILE"
