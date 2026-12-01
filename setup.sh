#!/usr/bin/env bash
# Personal Chess Academy — one-shot setup
# 装引擎 + 组件依赖 + 编译前端。可选 --with-puzzles 下载 Lichess 620万题库。
set -euo pipefail
cd "$(dirname "$0")"
ROOT="$(pwd)"
TRAINER="$ROOT/components/blunder-trainer"

echo "==> 1/5 确保子模块已拉取"
git submodule update --init --recursive

echo "==> 2/5 Stockfish 引擎"
if ! command -v stockfish >/dev/null 2>&1; then
  if command -v brew >/dev/null 2>&1; then brew install stockfish
  else echo "请手动安装 stockfish (apt install stockfish / 见 official-stockfish/Stockfish)"; fi
fi
SF="$(command -v stockfish || true)"
echo "    stockfish: ${SF:-未找到}"

echo "==> 3/5 Python 环境 (uv, Python 3.14)"
command -v uv >/dev/null 2>&1 || { echo "请先装 uv: https://docs.astral.sh/uv/"; exit 1; }
# 上游要求 Python ≥3.15 且用了 3.15 新增的内置 frozendict。目前 3.15 仅 alpha
# (hatchling/packaging 不兼容),所以降到 3.14 稳定版，并在装好依赖后注入 frozendict 垫片。
SED() { /usr/bin/sed -i '' "$@" 2>/dev/null || sed -i "$@" 2>/dev/null; }
SED 's/requires-python = ">=3.15"/requires-python = ">=3.14"/' "$TRAINER/pyproject.toml"
printf "3.14\n" > "$TRAINER/.python-version"
uv python install 3.14 || true
( cd "$TRAINER" && UV_PYTHON=3.14 make install-dev )
# 注入 Python 3.15 的内置 frozendict(3.14 没有)。放进 venv 的 site-packages，
# 用 .pth 在解释器启动时加载。
SP="$TRAINER/.venv/lib/python3.14/site-packages"
cat > "$SP/_frozendict_shim.py" <<'PYEOF'
import builtins
if not hasattr(builtins, "frozendict"):
    class frozendict(dict):
        __slots__ = ()
        def _ro(self, *a, **k):
            raise TypeError("frozendict is immutable")
        __setitem__ = __delitem__ = _ro
        clear = pop = popitem = setdefault = update = _ro
        def __hash__(self):
            return hash(frozenset(self.items()))
        def __or__(self, o):
            d = dict(self); d.update(o); return frozendict(d)
        def __class_getitem__(cls, i):
            return cls
    builtins.frozendict = frozendict
PYEOF
echo "import _frozendict_shim" > "$SP/aaa_frozendict_shim.pth"

echo "==> 4/5 前端依赖 + 编译"
( cd "$TRAINER" && npm ci && make build/fe )

echo "==> 5/5 .env"
[ -f "$ROOT/.env" ] || cp "$ROOT/.env.example" "$ROOT/.env"
# 把 stockfish 路径写进 trainer 自己的 .env
if [ -n "${SF:-}" ]; then
  cp "$TRAINER/.env.example" "$TRAINER/.env" 2>/dev/null || true
  /usr/bin/sed -i '' "s|^# *STOCKFISH_BINARY=.*|STOCKFISH_BINARY=$SF|" "$TRAINER/.env" 2>/dev/null \
    || sed -i "s|^# *STOCKFISH_BINARY=.*|STOCKFISH_BINARY=$SF|" "$TRAINER/.env" 2>/dev/null || true
fi

if [ "${1:-}" = "--with-puzzles" ]; then
  echo "==> 额外: 下载 Lichess 题库 (CC0, ~300MB)"
  mkdir -p "$ROOT/data"
  curl -L -o "$ROOT/data/lichess_db_puzzle.csv.zst" https://database.lichess.org/lichess_db_puzzle.csv.zst
fi

echo ""
echo "✅ 完成。编辑 .env 填入 Lichess / Chess.com 用户名，然后 ./start.sh"
