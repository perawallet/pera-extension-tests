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
| Accounts | View recovery passphrase · reauth guard · rename · remove | P0 | ✅ | Wave P — 4/4 GREEN, fund-free. `more_button` → account options. **View recovery phrase** (the #1 gap): gated flow (`account_option_view-passphrase` → `vault-reauth` password → 4-row acknowledge → reveal) renders 24 word cells + the reach address — STRUCTURE only, no word values logged (throwaway wallet). Reauth guard: wrong password → `vault-reauth-error`, phrase never shown. Rename → Home name updates (real-value). Remove: add a 2nd account → remove current → switcher back to 1 (real-value); sheet taps need a settle or they're dropped mid-animation. |
| Overview | Receive QR (multichain net-pick) · Assets · History · NFTs tabs | fund-free | ✅ | Wave E — 4/4 GREEN |
| Contacts | Add-contact form fields · add contact → appears in list | fund-free | ✅ | Wave D — 2/2 GREEN |
| Security | Delete-all-data returns to onboarding | fund-free | ✅ | Wave G — 1/1 GREEN |
| Security | Change password (succeeds · takes effect · validation) | P0 | ✅ | Wave O — 4/4 GREEN, fund-free. Change-password flow (`vault-security-*`); real-value proof = after changing it, `lock-now` → OLD password rejected (`unlock-error`), NEW password unlocks to Home. Guards: wrong current → general `change-password-error` ("incorrect"); new/confirm mismatch → `confirm-new-password-error`. |
| Features | Swap/Fund entry + form depth (asset selectors, typed amount) | fund-free | ✅ | Wave F — 5/5 GREEN (via app PR #2742 age-gate testID) |
| Assets | Add-asset search · manage-assets (sort/hide/remove) | fund-free | ✅ | Wave H — 2/2 GREEN |
| Onboarding | Import wallet by mnemonic | P1 | 🟡 | foundation keyword (used by send) |
| Security | Force-lock (SW) → wrong password errors → unlock | P1 | ✅ | **pytest hatch** — GREEN (`./scripts/run-pytest.sh`, 1/1, ~11s); only lane that can drive the service worker |
| Swap | Insufficient balance is flagged | P0 | ✅ | Wave J — fund-free. Over-balance pay amount → `swap_insufficient_balance`. |
| Swap | Config exposes slippage + balance shortcuts | P0 | ✅ | Wave J — slippage chips 0.5/1/2/5/custom, balance chips 25/50/75/100, local-currency toggle. |
| Swap | Slippage config applies (preset + custom value) | P0 | ✅ | Wave J — 2 cases; custom slippage is a real-value assert; apply returns to form. |
| Swap | Pay-asset selector lists the holding | P1 | ✅ | Wave J — "from" picker loads own holdings (local, backend-free). |
| Swap | Source-account selector opens | P1 | ✅ | Wave J — `swap_account_pill` → account sheet. |
| Swap | Quote → review → confirm (no funds) | P0 | ✅ | **pytest hatch** — `pytest/test_swap_quote.py`, GREEN (fund-free). The dev dist's swap backend is app-integrity-gated (403 → `swap_to_load_error`), so this can't live in Robot; the hatch route-fakes the swap backend (`swap_fakes.install_swap_fakes`) + the algod balance read (`install_balance_fake`) at the network layer, drives the full quote→review→confirm, and asserts every `swap-confirm-*` row (rate `1 ALGO ≈ 0.18 USDC`, min-received, price-impact, network/pera fees) with REAL values. STOPS before `swap-confirm-slide`. Robot `Swap Quote To Confirmation` stays parked as the traceability anchor. |
| Assets | Asset detail shows holdings + actions | P0 | ✅ | Wave L — native asset detail: holdings header/amount + send/receive/swap actions. Fund-free. |
| Assets | Asset detail · hide/remove | P0 | ⏭️ | Wave L parked — applies only to ASAs; opting into an ASA raises min-balance (funded tx). Native ALGO can't be removed. Needs a funded wallet with an opted-in ASA. |
| Contacts | View a contact (detail + actions) | P1 | ✅ | Wave K — tap row → `view_contact_screen` + edit/share. |
| Contacts | Edit a contact name (persists) | P1 | ✅ | Wave K — real-value: rename reflected on the detail. |
| Contacts | Delete a contact | P1 | ✅ | Wave K — delete → `contact_delete_confirm_button` → row gone. |
| Contacts | Search filters the list | P1 | ✅ | Wave K — match keeps the row, non-match hides it. |
| Settings | Theme selection (single-select state) | P1 | ✅ | Wave M — System default, then Dark/Light each select exactly one radio (dot-count oracle). |
| Settings | Secondary crypto currency reveals its row | P1 | ✅ | Wave M — toggle reveals `settings_currency_crypto_item`. |
| Settings | Node / connections breadth | P1 | ⬜ | panels open (Wave B); deeper state has no clean testID hook (theme has the dot oracle; others lack one). |
| Navigation | Staking reachable (past age gate) · paste-link validates | P1 | ✅ | Wave Q — 2/2 GREEN, fund-free. Menu → Staking past the age-declaration gate lands on `staking-screen` (project list is backend-gated on the dev dist → error/retry state; the reach is asserted). Paste-a-link entry (WalletConnect/deeplink): an invalid link → `paste-link-error`, stays on the input (real-value guard). |
| History | Transaction list + detail | P0 | ⏭️ | Wave N parked — doubly blocked: fresh wallet has no txns AND the dev dist's indexer is unreachable (`history_network_unavailable`). Tab + filters are green in Overview (Wave E). Needs funded wallet + reachable indexer. |

**Not in this repo (the app's TS suite owns these):** `window.ethereum`/`window.pera` dApp flows,
WalletConnect, offscreen document, approval popup-vs-window, service-worker lifecycle.
