#!/usr/bin/env bash
# 启动本地服务并打开街景浏览器（macOS / Linux）
cd "$(dirname "$0")" || exit 1
PORT="${1:-8123}"
if command -v python3 >/dev/null 2>&1; then PY=python3; else PY=python; fi
echo "Serving $(pwd) on http://localhost:$PORT/"
$PY -m http.server "$PORT" &
SRV=$!
sleep 1
open "http://localhost:$PORT/" 2>/dev/null || xdg-open "http://localhost:$PORT/" 2>/dev/null || echo "打开 http://localhost:$PORT/"
wait $SRV