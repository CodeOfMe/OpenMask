#!/usr/bin/env bash
# OpenMask pure-Python 网关启动器
# 用法: ./start_python.sh [--config openmask.json]
set -euo pipefail
cd "$(dirname "$0")"
exec python3 openmask.py "${@:---config openmask.example.json}"
