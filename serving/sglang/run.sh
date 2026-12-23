#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/sglang.env"

docker run -d \
    --name sglang \
    --gpus all \
    --ipc=host \
    -p "127.0.0.1:${PORT}:${PORT}" \
    -v "${HF_CACHE}:/root/.cache/huggingface" \
    "${SGLANG_IMAGE}" \
    sglang serve \
    --model-path "${MODEL}" \
    --host 0.0.0.0 \
    --port "${PORT}" \
    --mem-fraction-static "${MEM_FRACTION}" \
    --enable-metrics