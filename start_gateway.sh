#!/usr/bin/env bash
# OpenMask gateway launcher
# Requires the new-api binary (https://github.com/QuantumNous/new-api).
# Place new-api / new-api.exe next to this script, or put it on PATH.
set -euo pipefail
cd "$(dirname "$0")"

PORT="${OPENMASK_PORT:-3000}"
LOG_DIR="${OPENMASK_LOG_DIR:-./logs}"

BIN=""
if   [ -x "./new-api" ];       then BIN="./new-api"
elif [ -x "./new-api.exe" ];   then BIN="./new-api.exe"
elif command -v new-api >/dev/null 2>&1;    then BIN="new-api"
elif command -v new-api.exe >/dev/null 2>&1; then BIN="new-api.exe"
else
  echo "ERROR: new-api binary not found." >&2
  echo "       Download from https://github.com/QuantumNous/new-api/releases" >&2
  exit 1
fi

mkdir -p "$LOG_DIR"
echo "Starting OpenMask gateway on http://127.0.0.1:${PORT} (logs: ${LOG_DIR})"
exec "$BIN" --port "$PORT" --log-dir "$LOG_DIR"
