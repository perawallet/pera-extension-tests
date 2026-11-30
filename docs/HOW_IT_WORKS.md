# How it works

Full strategy & roadmap: https://claude.ai/artifact/YTDMJpfpvhNzZgZKQ8GEaz

## The flow

```
1. BUILD    Build the extension once from a pera-react-native checkout:
              pnpm --filter browser bundle:e2e   ->  apps/browser/dist/
            (CI pulls this as an artifact instead of building it.)

2. LAUNCH   resources/extension.resource loads that dist/ with Browser library
            (New Persistent Context + --load-extension), opens popup.html,
            and (TODO) clears PIN/consent prompts.

3. TEST     suites/*.robot drive the popup like a user, reusing the app repo's
            fake EVM node / fake WC bridge as subprocesses for dApp/value flows.

4. REPORT   Robot log/report + Playwright trace on failure.

5. CI       .github/workflows/e2e.yml runs steps 1-4 on push and nightly.
```

## Division of labor

- **This repo (Robot):** user-journey wallet flows — onboarding, send, swap, history, settings, accounts.
- **App repo TS suite:** dApp / service-worker / offscreen / approval protocol tests (already covered there).
- **pytest hatch (here):** only the protocol flows Robot can't reach, added when first hit.

## Open verification items (finalize on the first real dist)

1. Confirm the `EXTENSION_ID` approach (pin via manifest key vs resolve at launch).
2. Confirm the `data-testid` selectors in `resources/locators.resource` against the built popup.
3. Wire the CI `dist/` source to the app repo's published artifact.
