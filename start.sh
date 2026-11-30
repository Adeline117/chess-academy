#!/usr/bin/env bash
# 启动 Blunder Tutor，读取根目录 .env 里的用户名
set -euo pipefail
cd "$(dirname "$0")"
ROOT="$(pwd)"
TRAINER="$ROOT/components/blunder-trainer"

# 把根 .env 的用户名同步进 trainer 的 .env
[ -f "$ROOT/.env" ] && set -a && . "$ROOT/.env" && set +a
if [ -f "$TRAINER/.env" ]; then
  for k in LICHESS_USERNAME CHESSCOM_USERNAME; do
    v="${!k:-}"
    [ -n "$v" ] && { /usr/bin/sed -i '' "s|^$k=.*|$k=$v|" "$TRAINER/.env" 2>/dev/null \
      || sed -i "s|^$k=.*|$k=$v|" "$TRAINER/.env" 2>/dev/null || true; }
  done
fi

PORT="${PORT:-8000}"
echo "==> 启动 http://localhost:$PORT  (Ctrl-C 停止)"
cd "$TRAINER" && make train-ui PORT="$PORT"
