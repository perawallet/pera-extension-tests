# pera-extension-tests

QA-owned end-to-end automation for the **Pera Wallet browser extension** (Manifest V3, Chrome).

**Strategy & roadmap:** https://claude.ai/artifact/YTDMJpfpvhNzZgZKQ8GEaz

## Stack

- **Robot Framework + Browser library** (Playwright under the hood) — the main driver, for user-journey wallet flows (onboarding, send, swap, history, settings, accounts).
- **pytest-playwright** (`pytest/`) — an *escape hatch* for architectural blockers only (service worker, `window.ethereum` injection, offscreen document, approval-window orchestration). Added when a real blocker is hit, not pre-built. See `pytest/README.md`.
- The hard dApp/protocol tests stay in the app repo's existing Playwright-TS suite (`pera-react-native/apps/browser/e2e`). This repo does **not** duplicate them.

## Layout

```
resources/extension.resource   Extension-launch harness (load dist, open popup, reset state)
resources/locators.resource    Shared testID locators (the contract with the app)
suites/smoke/                   Fast sanity suites (onboarding)
suites/send/                    P0 money flow (send)
pytest/                         Escape-hatch lane (conftest + how-to)
.github/workflows/e2e.yml       CI
docs/HOW_IT_WORKS.md            End-to-end mechanics
```

## Prerequisites

```sh
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
rfbrowser init          # installs the Playwright browsers Browser library drives
```

## The extension build (`dist/`)

The suite drives a **built** extension, not source. Get a `dist/` one of two ways:

- **Local:** in a `pera-react-native` checkout, run `pnpm --filter browser bundle:e2e` → `apps/browser/dist`.
- **CI:** download the built artifact the app repo publishes (wired in `.github/workflows/e2e.yml`).

Point the suite at it with `--variable EXT_DIST:/abs/path/to/apps/browser/dist`.

## Extension ID

Chrome derives an unpacked extension's ID deterministically from its folder path, so a fixed `dist/` path gives a stable `chrome-extension://<id>/popup.html`. For a bulletproof ID, pin a `key` in the manifest of the e2e build and set `--variable EXTENSION_ID:<id>`. The harness resolves it once at launch.

## Run locally

```sh
robot --variable EXT_DIST:/abs/path/to/apps/browser/dist \
      --variable EXTENSION_ID:<id> \
      --outputdir results suites/smoke
```

## Guardrails (non-negotiable)

- Assert **real values** (amounts, fees, recipient, balance deltas), not just element existence.
- **Deterministic fakes** only (fake EVM node / fake WC bridge). Never live funds.
- On-chain sends only ever between the two known test accounts. **Never** confirm an EVM transaction.
- Robot ↔ pytest split is **by whole test**, never mid-flow; pytest only for architectural blockers.
