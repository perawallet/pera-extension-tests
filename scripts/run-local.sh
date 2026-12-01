#!/usr/bin/env bash
#
# Local run helper. Resolves the three machine-specific variables and runs Robot headless.
#   Usage: ./scripts/run-local.sh [robot args...]      (default: suites/smoke)
#   Env overrides: EXT_DIST, EXTENSION_ID, CHROMIUM_PATH
#
# Assumes pera-react-native is a sibling repo and its e2e dist is built:
#   (cd ../pera-react-native && pnpm --filter browser bundle:e2e)
# See docs/HOW_IT_WORKS.md for the macOS-26 headless + Playwright-1.61 notes.
set -eu

REPO="$(cd "$(dirname "$0")/.." && pwd)"

EXT_DIST="${EXT_DIST:-$REPO/../pera-react-native/apps/browser/dist}"
if [ ! -d "$EXT_DIST" ]; then
  echo "ERROR: EXT_DIST not found: $EXT_DIST"
  echo "       Build it: (cd ../pera-react-native && pnpm --filter browser bundle:e2e)"
  exit 1
fi

# Newest Chrome-for-Testing in the Playwright cache (bundled launcher is patched to 1.61;
# point it at an installed binary so it skips the revision check).
if [ -z "${CHROMIUM_PATH:-}" ]; then
  CHROMIUM_PATH="$(ls -d "$HOME"/Library/Caches/ms-playwright/chromium-*/chrome-mac-arm64/*.app/Contents/MacOS/* 2>/dev/null | grep -iv helper | sort | tail -1 || true)"
fi
if [ -z "$CHROMIUM_PATH" ] || [ ! -f "$CHROMIUM_PATH" ]; then
  echo "ERROR: no Chrome-for-Testing found under ~/Library/Caches/ms-playwright/"
  exit 1
fi

# The unpacked extension ID is derived from the dist path; resolve it via the app's Playwright,
# using the full Chrome-for-Testing binary (the headless-shell does not load extensions).
if [ -z "${EXTENSION_ID:-}" ]; then
  EXTENSION_ID="$(cd "$EXT_DIST/.." && node --input-type=module -e '
import { chromium } from "@playwright/test";
const dist = process.argv[1], exe = process.argv[2];
const ctx = await chromium.launchPersistentContext("", { executablePath: exe, headless: true, args: ["--disable-extensions-except="+dist, "--load-extension="+dist] });
let sw = ctx.serviceWorkers()[0] || await ctx.waitForEvent("serviceworker");
console.log(new URL(sw.url()).host); await ctx.close(); process.exit(0);
' "$EXT_DIST" "$CHROMIUM_PATH" 2>/dev/null || true)"
fi
if [ -z "$EXTENSION_ID" ]; then
  echo "ERROR: could not resolve EXTENSION_ID from $EXT_DIST"
  exit 1
fi

echo "EXT_DIST=$EXT_DIST"
echo "EXTENSION_ID=$EXTENSION_ID"
echo "CHROMIUM_PATH=$CHROMIUM_PATH"
echo

robot --variable "EXT_DIST:$EXT_DIST" \
      --variable "EXTENSION_ID:$EXTENSION_ID" \
      --variable "CHROMIUM_PATH:$CHROMIUM_PATH" \
      --variable HEADLESS:True \
      --outputdir "$REPO/results" "${@:-suites/smoke}"
