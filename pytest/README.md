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

Point `EXT_DIST` at a built extension `dist/`, then run from the repo root:

```sh
export EXT_DIST="$PWD/../pera-react-native/apps/browser/dist"   # adjust to your checkout
pytest pytest/ -v
```

- Runs **headless** (the only reliable mode on macOS 26 — headed Chromium SIGBUS-crashes decoding the
  extension's toolbar icon; headless has no toolbar). `conftest.py` sets `headless=True`.
- The extension id is resolved from the **service worker** at runtime — no manifest-key pinning needed
  here (unlike the Robot lane), because this lane can read the SW directly.
- `CHROMIUM_PATH` is **optional**: leave it unset to use the Chromium `playwright install` fetched; set
  it only if you need a specific Chrome-for-Testing binary.

## Cases

| File | What it proves | Why it's a hatch (not Robot) |
|---|---|---|
| `test_lock_unlock.py` | force-lock via SW → wrong password errors → correct password unlocks | locking clears the vault key in `chrome.storage.session`, which only the SW can touch |

Shared harness is in `conftest.py` (`Extension` fixture: launch, resolve id, SW accessor,
`create_wallet`, `force_lock`).
