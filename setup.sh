#!/usr/bin/env bash
set -e
echo "=== Настройка окружения TaskFlow ==="
if command -v python3 >/dev/null 2>&1; then BASE_PY="python3"; else BASE_PY="python"; fi
"$BASE_PY" -m venv venv
if [ -x "venv/Scripts/python.exe" ]; then PY="venv/Scripts/python.exe"; else PY="venv/bin/python"; fi
"$PY" -m pip install flask flask-sqlalchemy python-dotenv
echo "Окружение готово"
