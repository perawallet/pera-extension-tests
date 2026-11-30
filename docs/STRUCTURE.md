# Repo structure

```
pera-extension-tests/
├── README.md                     Front door: what it is, how to run
├── CONTRIBUTING.md               How to add a test (the recipe + quality bar)
├── requirements.txt              robotframework + robotframework-browser
│
├── resources/
│   ├── extension.resource        Launch harness: load dist, open expanded/popup, close
│   ├── common.resource           Composite entry point suites import (end-to-end setups)
│   ├── locators/                 testIDs ONLY, one file per feature
│   │   ├── common.resource         vault · terms · passkey · pin · unlock · account shell
│   │   ├── onboarding.resource     create + import entry, word inputs
│   │   └── send.resource           send entry, amount, confirm, success
│   └── keywords/                 business actions, one file per feature
│       ├── wallet.resource         shared primitives (password, terms, pin, home, unlock)
│       ├── onboarding.resource     Create New Wallet · Import Wallet With Mnemonic
│       └── send.resource           Open Send · Enter Amount · Assert Review Shows · …
│
├── suites/                       the CASES, one folder per feature
│   ├── smoke/onboarding.robot      harness proof + create-wallet-to-home
│   └── send/send.robot             P0 send with real-value assertions
│
├── data/test_data.resource       amounts, addresses, labels — NO secrets
├── pytest/                       escape hatch (service-worker / protocol blockers only)
├── docs/                         STRUCTURE · HOW_IT_WORKS · COVERAGE
└── .github/workflows/e2e.yml     CI
```

## Why 3 layers

A testID rename touches **one** locator file. A flow change touches **one** keyword file. A test case
stays readable (`Open Send` / `Assert Review Shows 0.1`). This is what keeps the suite legible at 130+ cases.

## Import graph

`suite → resources/common.resource → keywords/* → wallet.resource → extension.resource`.
Keywords and variables propagate transitively, so a suite importing `common.resource` gets the whole
vocabulary. `Library Browser` is imported in each keyword file that calls Browser keywords directly.

## The one build-time affordance

The extension ID is **pinned via a `key` in the e2e build's manifest**, giving a deterministic
`chrome-extension://<id>`. (The app's TS suite reads the ID from the service-worker URL, which Browser
library cannot reach cleanly — see `HOW_IT_WORKS.md`.)
