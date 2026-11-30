# Adding a test

The repo is **3 layers**. A test case never touches a raw selector — it reads like English.

```
suites/*.robot        ← CASES: what a user does + what must be true (the test)
resources/keywords/   ← ACTIONS: "Open Send", "Import Wallet With Mnemonic" (business keywords)
resources/locators/   ← testIDs ONLY: ${SEND_BUTTON}  [data-testid="send_button"]
resources/extension.resource  ← the launch harness (touch rarely)
data/test_data.resource       ← amounts, addresses, labels (NO secrets)
```

## The recipe (adding a flow, e.g. Swap)

1. **Locators** → add `resources/locators/swap.resource` with `${…}` = `[data-testid="…"]`.
   Confirm each name against the app source (`grep testID= pera-react-native/apps/mobile/src`).
2. **Keywords** → add `resources/keywords/swap.resource`: `Library Browser`, import `wallet.resource`
   + your locators, then write business keywords (`Open Swap`, `Pick Pair`, `Assert Quote Shows`).
3. **Wire it** → add `Resource keywords/swap.resource` to `resources/common.resource`.
4. **Suite** → add `suites/swap/swap.robot`, `Resource ../../resources/common.resource`, and cases.
5. **Coverage** → add a row to `docs/COVERAGE.md`.

## The quality bar (every case)

- **Assert real values** — amount, fee, recipient, balance delta — never just "element visible".
  (Use `Get Text ${loc} == ${expected}` / `contains`.)
- **Three levels per flow**: happy path · negative (rejected / insufficient / locked / flag-off) · edge
  (integrity outage / multi-account / EVM-vs-Algorand chain).
- **Deterministic fakes**, never live funds. On-chain sends only ever **KQB4 ↔ 46BWX**. Never confirm an EVM tx.
- A real send **spends testnet funds** → tag it `funded` and `robot:skip` by default.

## Conventions

- **Keywords**: Title Case, verb-first (`Open Send`, `Assert Review Shows`). Each has `[Documentation]`.
- **Tests**: a full sentence of the expectation (`Send Review Shows The Entered Amount And Full Recipient`).
- **Tags**: `smoke` · `p0`/`p1`/`p2` · the feature (`send`) · `funded` for fund-spending · `robot:skip` to park.
- **Secrets**: never in a file. Read the mnemonic from `%{SEND_TESTNET_MNEMONICS}`; mute logs around it.
- **Service-worker tricks** (force-lock, pre-seed storage) are NOT doable in Robot → put them in `pytest/`.

## Run

```sh
robot --variable EXT_DIST:/abs/apps/browser/dist --variable EXTENSION_ID:<id> \
      --outputdir results suites/smoke
```
