# pera-extension-tests

QA-owned end-to-end automation for the **Pera Wallet browser extension** (Manifest V3, Chrome).

- **Strategy & roadmap:** https://claude.ai/artifact/YTDMJpfpvhNzZgZKQ8GEaz
- **How to add a test:** [CONTRIBUTING.md](CONTRIBUTING.md)
- **Repo map:** [docs/STRUCTURE.md](docs/STRUCTURE.md) · **How it runs:** [docs/HOW_IT_WORKS.md](docs/HOW_IT_WORKS.md) · **Coverage:** [docs/COVERAGE.md](docs/COVERAGE.md)

## Stack

**Robot Framework + Browser library** (Playwright under the hood) drives user-journey wallet flows —
onboarding, send, swap, history, settings, accounts. A **`pytest/`** escape hatch exists for the few
flows that architecturally need raw Playwright (service worker, `window.ethereum`, offscreen, approval
windows); those protocol tests mostly already live in the app repo's TS suite, so this repo does not
duplicate them.

## Layout (3 layers)

```
suites/        the test CASES (read like English)
resources/
  extension.resource   launch harness
  common.resource      composite entry point suites import
  keywords/            business actions (Open Send, Import Wallet With Mnemonic)
  locators/            testIDs only ([data-testid="…"])
data/          amounts, addresses — NO secrets
pytest/        escape hatch
```

See [docs/STRUCTURE.md](docs/STRUCTURE.md) for the full map.

## Prerequisites

```sh
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
rfbrowser init            # installs the Playwright browsers Browser library drives
```

## The extension build (`dist/`) and the extension ID

The suite drives a **built** extension, not source:

- **Local:** in a `pera-react-native` checkout, `pnpm --filter browser bundle:e2e` → `apps/browser/dist`.
- **CI:** [`.github/workflows/e2e.yml`](.github/workflows/e2e.yml) checks out the app repo and builds it
  (needs an `APP_REPO_TOKEN` secret), or you can point `EXT_DIST` at a published dist artifact instead.

The **extension ID** is derived deterministically from the dist's canonical path by
[`scripts/ext_id.py`](scripts/ext_id.py) — the same hash Chromium uses for an unpacked extension — so no
manifest `key` and no throwaway browser launch are needed. `run-local.sh` and CI call it automatically.

## Run

**macOS:** do the one-time setup in [docs/MACOS_SETUP.md](docs/MACOS_SETUP.md) first (a Playwright-1.56
bug crashes Chromium on macOS 26), then just:

```sh
./scripts/run-local.sh            # suites/smoke — resolves dist, extension ID, Chromium, headless
./scripts/run-local.sh suites     # everything
```

Or the raw command (headless is the harness default):

```sh
# funded flows also need: set -a; source ../.test-secrets.env
robot --variable EXT_DIST:/abs/path/to/apps/browser/dist \
      --variable EXTENSION_ID:<pinned-id> \
      --variable CHROMIUM_PATH:"<Chrome-for-Testing binary>" \
      --variable RECIPIENT_ADDRESS:<46BWX full address> \
      --outputdir results suites/smoke
```

### pytest escape-hatch lane

For the few flows that architecturally need raw Playwright (today: service-worker force-lock → unlock):

```sh
./scripts/run-pytest.sh           # resolves dist, Chromium, interpreter, plugin flags; runs headless
```

See [pytest/README.md](pytest/README.md) for the macOS install (`pip install pytest-playwright`) and
why it needs the full Chrome-for-Testing binary.

## CI

[`.github/workflows/e2e.yml`](.github/workflows/e2e.yml) runs **both lanes** on Linux, headed under
`xvfb` (the reliable way to load an extension there), on every push and nightly. It builds the dist from
the app checkout, derives the extension ID with `scripts/ext_id.py`, runs the Robot suites and the
pytest hatch, and uploads the reports.

## Guardrails (non-negotiable)

- Assert **real values** (amount, fee, recipient, balance delta), not just element existence.
- **Deterministic fakes** only; never live funds. On-chain sends only ever **KQB4 ↔ 46BWX**. Never confirm an EVM tx.
- Robot ↔ pytest split is **by whole test**; pytest only for architectural blockers, never everyday friction.
