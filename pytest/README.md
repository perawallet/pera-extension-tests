# pytest escape-hatch lane

The Robot suite (`../suites`) is the main driver and covers every user-facing journey. This lane is
**only** for architectural blockers Robot's Browser library can't reach cleanly:

- the **service worker** — `evaluate`, force-lock, lifecycle (the vault locks in session storage)
- **`window.ethereum` / `window.pera`** injection into a dApp tab
- the **offscreen document**
- **approval** orchestration (popup vs. window)

If a flow can be driven through the UI, it belongs in the Robot suite, not here.

## One-time install (governed — run this yourself)

Package installs route through JFrog and are blocked for the agent, so run this once:

```sh
pip install pytest-playwright
playwright install chromium
```

(Same pattern as `robotframework-browser` for the Robot lane.)

## Run

```sh
./scripts/run-pytest.sh            # whole lane
./scripts/run-pytest.sh pytest/test_lock_unlock.py   # one file
```

The script resolves `EXT_DIST` (sibling app checkout), `CHROMIUM_PATH`, the right interpreter, and the
plugin-disable flags, then runs headless under `caffeinate`. What it handles, and why:

- **Headless only** — the one reliable mode on macOS 26 (headed Chromium SIGBUS-crashes decoding the
  toolbar icon; headless has no toolbar). `conftest.py` sets `headless=True`.
- **`CHROMIUM_PATH` → full Chrome for Testing, not headless-shell.** With `headless=True`, Playwright
  defaults to `chrome-headless-shell`, which **does not load extensions** (the SW never registers). The
  script points `CHROMIUM_PATH` at the newest full `chromium-NNNN` build so the extension loads.
- **Interpreter**: the `pip install` lands in user-site under **Python 3.9** (`/Applications/Xcode.app/
  .../python3`), not your shell's `python3`. The script uses it; override with `PYTHON=...`.
- **Stale global plugins disabled** (`pytest/pytest.ini`): `allure_adaptor` (ancient — crashes
  collection via a removed hook) and `myplugin` (browserstack-sdk, a mobile-suite plugin).
- The extension id is resolved from the **service worker** at runtime — no manifest-key pinning needed
  here (unlike the Robot lane), because this lane reads the SW directly.

Manual equivalent, if you don't use the script:

```sh
export EXT_DIST="$PWD/../pera-react-native/apps/browser/dist"
export CHROMIUM_PATH="$HOME/Library/Caches/ms-playwright/chromium-1228/chrome-mac-arm64/Google Chrome for Testing.app/Contents/MacOS/Google Chrome for Testing"
/Applications/Xcode.app/Contents/Developer/usr/bin/python3 -m pytest pytest/ -v
```

## Cases

| File | What it proves | Why it's a hatch (not Robot) |
|---|---|---|
| `test_lock_unlock.py` | force-lock via SW → wrong password errors → correct password unlocks | locking clears the vault key in `chrome.storage.session`, which only the SW can touch |

Shared harness is in `conftest.py` (`Extension` fixture: launch, resolve id, SW accessor,
`create_wallet`, `force_lock`).
