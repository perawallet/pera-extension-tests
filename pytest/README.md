# pytest hatch — architectural blockers only

Robot drives the user journeys. Use this lane **only** when a flow *architecturally* needs raw
Playwright and Robot's Browser library can't reach it cleanly:

- `window.ethereum` / `window.pera` dApp injection
- service-worker `evaluate` / lifecycle (suspend / wake)
- the offscreen document
- popup-vs-window approval orchestration

## The two rules

1. **Split by whole test**, never mid-flow — a browser context can't be handed between Robot and
   pytest. A flow is entirely Robot or entirely pytest.
2. **Architectural blocker, not ordinary friction.** A flaky locator or a timing issue is fixed in
   Robot. Only reach here when Robot *can't*, not when it's annoying. Much of this layer is already
   covered by the app repo's TS suite — check there first.

## Run

```sh
pip install pytest-playwright
pytest pytest/
```

See `conftest.py` for the extension-launch fixture (mirrors `resources/extension.resource`).
