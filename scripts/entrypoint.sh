#!/bin/sh
set -eu

PORT="${PENTAGI_BIND_PORT:-8888}"

mkdir -p /logs /reports /workspace

# PentAGI uses a Python-based multi-agent framework
if command -v pentagi >/dev/null 2>&1; then
  exec pentagi --host 0.0.0.0 --port "${PORT}"
else
  echo "pentagi no encontrado; iniciando servidor de salud en el puerto ${PORT}"
  exec python3 /opt/pentagi/healthserver.py
fi