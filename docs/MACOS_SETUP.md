# macOS 26 local setup (one-time)

Running this suite locally on **macOS 26 (Tahoe)** needs two fixes, because
`robotframework-browser` 19.9.0 ships **Playwright 1.56**, which crashes launching Chromium with
a loaded extension on macOS 26 — `EXC_BAD_ACCESS (SIGBUS)` in `ImageIO/PNGReadPlugin` while decoding
the extension's toolbar icon. **Playwright 1.61 fixed it.** None of this applies on CI (Linux).

## 1. Upgrade the launcher to Playwright 1.61 (+ one import patch)

```sh
cd ~/Library/Python/3.9/lib/python/site-packages/Browser/wrapper
PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1 npm install playwright@1.61.1
# playwright-core 1.61 moved the CLI module; point the wrapper at the new path:
cp -n index.js index.js.orig-1.56
sed -i '' 's#playwright-core/lib/cli/program#playwright-core/lib/tools/cli-client/program#' index.js
```

- **Do NOT** re-run `rfbrowser init` afterward — it reverts playwright to 1.56.
- This edits `site-packages`, so a `pip`/`rfbrowser` reinstall undoes it — just redo these two steps.

## 2. Run headless

Headed Chromium still SIGBUS-crashes in macOS's ImageIO decoding the extension icon. **Headless has
no native toolbar, so it never hits that path** (and still loads the extension fully). The harness
defaults to `HEADLESS=True`; `scripts/run-local.sh` enforces it. Don't run headed on macOS 26.

## Run

```sh
./scripts/run-local.sh            # suites/smoke (resolves EXT_DIST, EXTENSION_ID, CHROMIUM_PATH)
./scripts/run-local.sh suites     # everything
```

Needs a built dist first: `(cd ../pera-react-native && pnpm --filter browser bundle:e2e)`.

## When this goes away

Local macOS needs none of this once `robotframework-browser` ships a release bundling Playwright
1.61+ (19.9.0 is the latest today, still on 1.56). Track it and drop the patch + the headless
constraint then.
