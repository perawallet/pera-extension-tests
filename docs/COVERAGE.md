# Coverage matrix

Traceability: one row per case → status → Linear. Keep this in step with `suites/`.

Status: ✅ written & green · 🟡 written, not yet green (needs dist/installs) · ⏭️ parked (`robot:skip`) · ⬜ planned

| Area | Case | Priority | Status | Notes |
|---|---|---|---|---|
| Onboarding | Expanded page loads create-password screen | smoke | ✅ | harness proof — GREEN (macOS headless) |
| Onboarding | Create new wallet reaches Home | smoke | ✅ | full first-run happy path — GREEN |
| Send | Review shows entered amount + full recipient | P0 | 🟡 | real-value assert, no funds spent |
| Send | Send completes and shows success | P0 | ⏭️ | `funded` — spends testnet funds (KQB4→46BWX) |
| Send | Insufficient balance is blocked | P0 | ✅ | Wave I — fund-free. Over-balance ALGO → `toast_error`, stays on amount (never reaches destination). NOT `send_insufficient_balance` (that's the ARC-59 asset-inbox screen) nor `send_fee_shortfall` (EVM confirm). |
| Send | Discard exits the in-progress send | P0 | ✅ | Wave I — `send_close_button` → `send_discard_sheet` → `send_discard_confirm`; send flow closes. Fund-free. |
| Send | Cancel discard keeps editing | P0 | ✅ | Wave I — `send_discard_cancel` keeps the amount screen. Fund-free. |
| Navigation | Menu / Settings / Contacts reachable from Home | fund-free | ✅ | Wave A — 3/3 GREEN |
| Settings | Security(vault) · Notifications · Connections · Currency · Theme · Advanced open | fund-free | ✅ | Wave B — 6/6 GREEN |
| Accounts | Switcher opens · add-account options · create a 2nd account | fund-free | ✅ | Wave C — 3/3 GREEN |
| Overview | Receive QR (multichain net-pick) · Assets · History · NFTs tabs | fund-free | ✅ | Wave E — 4/4 GREEN |
| Contacts | Add-contact form fields · add contact → appears in list | fund-free | ✅ | Wave D — 2/2 GREEN |
| Security | Delete-all-data returns to onboarding | fund-free | ✅ | Wave G — 1/1 GREEN |
| Features | Swap/Fund entry + form depth (asset selectors, typed amount) | fund-free | ✅ | Wave F — 5/5 GREEN (via app PR #2742 age-gate testID) |
| Assets | Add-asset search · manage-assets (sort/hide/remove) | fund-free | ✅ | Wave H — 2/2 GREEN |
| Onboarding | Import wallet by mnemonic | P1 | 🟡 | foundation keyword (used by send) |
| Security | Force-lock (SW) → wrong password errors → unlock | P1 | ✅ | **pytest hatch** — GREEN (`./scripts/run-pytest.sh`, 1/1, ~11s); only lane that can drive the service worker |
| Swap | Insufficient balance is flagged | P0 | ✅ | Wave J — fund-free. Over-balance pay amount → `swap_insufficient_balance`. |
| Swap | Config exposes slippage + balance shortcuts | P0 | ✅ | Wave J — slippage chips 0.5/1/2/5/custom, balance chips 25/50/75/100, local-currency toggle. |
| Swap | Slippage config applies (preset + custom value) | P0 | ✅ | Wave J — 2 cases; custom slippage is a real-value assert; apply returns to form. |
| Swap | Pay-asset selector lists the holding | P1 | ✅ | Wave J — "from" picker loads own holdings (local, backend-free). |
| Swap | Source-account selector opens | P1 | ✅ | Wave J — `swap_account_pill` → account sheet. |
| Swap | Quote → review → confirm (no funds) | P0 | ⏭️ | Wave J parked — NOT a fund limit: the dev dist's swap token-list backend is unreachable (`swap_to_load_error`, 0 rows), so no receive asset/quote. testIDs captured (`swap-button`, `swap-quote-details`, `swap-confirm-*`); needs a reachable or faked swap backend. |
| History | Transaction list + detail | P0 | ⬜ | |
| Assets | Asset detail · hide/remove | P0 | ⬜ | |
| Settings | Node / currency / theme / connections | P1 | ⬜ | breadth |
| Contacts | Add / edit / view | P1 | ⬜ | |

**Not in this repo (the app's TS suite owns these):** `window.ethereum`/`window.pera` dApp flows,
WalletConnect, offscreen document, approval popup-vs-window, service-worker lifecycle.
