#!/usr/bin/env bash
# Run the pytest escape-hatch lane locally (macOS). Resolves everything the Robot run-local.sh does,
# plus the one headless-extension gotcha: headless Chromium defaults to chrome-headless-shell, which
# does NOT load extensions — so we force the full Chrome for Testing via CHROMIUM_PATH.
#
# Usage: ./scripts/run-pytest.sh [pytest args...]   (default: the whole pytest/ lane)
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"

# 1. Built extension dist (sibling app checkout). Override by exporting EXT_DIST.
: "${EXT_DIST:="$REPO/../pera-react-native/apps/browser/dist"}"
if [[ ! -f "$EXT_DIST/manifest.json" ]]; then
  echo "EXT_DIST has no manifest.json: $EXT_DIST" >&2
  echo "Build it first:  (cd ../pera-react-native && pnpm --filter browser bundle:e2e)" >&2
  exit 1
fi
export EXT_DIST

# 2. Full Chrome for Testing (newest ms-playwright chromium-NNNN; NOT chromium_headless_shell).
if [[ -z "${CHROMIUM_PATH:-}" ]]; then
  CACHE="$HOME/Library/Caches/ms-playwright"
  CFT_DIR="$(ls -d "$CACHE"/chromium-[0-9]* 2>/dev/null | sort -t- -k2 -n | tail -1 || true)"
  if [[ -n "$CFT_DIR" ]]; then
    export CHROMIUM_PATH="$CFT_DIR/chrome-mac-arm64/Google Chrome for Testing.app/Contents/MacOS/Google Chrome for Testing"
  fi
fi
[[ -n "${CHROMIUM_PATH:-}" && -x "$CHROMIUM_PATH" ]] \
  && echo "CHROMIUM_PATH=$CHROMIUM_PATH" \
  || echo "CHROMIUM_PATH unset/!exec — playwright will pick its own chromium (may be headless-shell; extension won't load)" >&2

# 3. The interpreter that actually has playwright-python (install landed in user-site 3.9).
PY="${PYTHON:-/Applications/Xcode.app/Contents/Developer/usr/bin/python3}"
"$PY" -c "import playwright, pytest_playwright" 2>/dev/null \
  || { echo "playwright/pytest-playwright not importable by $PY — run: pip install pytest-playwright && playwright install chromium" >&2; exit 1; }

ARGS=("$@"); [[ ${#ARGS[@]} -eq 0 ]] && ARGS=("$REPO/pytest")
cd "$REPO"
exec caffeinate -dimsu "$PY" -m pytest -c "$REPO/pytest/pytest.ini" -v "${ARGS[@]}"
