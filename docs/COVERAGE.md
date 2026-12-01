# Coverage matrix

Traceability: one row per case → status → Linear. Keep this in step with `suites/`.

Status: ✅ written & green · 🟡 written, not yet green (needs dist/installs) · ⏭️ parked (`robot:skip`) · ⬜ planned

| Area | Case | Priority | Status | Notes |
|---|---|---|---|---|
| Onboarding | Expanded page loads create-password screen | smoke | ✅ | harness proof — GREEN (macOS headless) |
| Onboarding | Create new wallet reaches Home | smoke | ✅ | full first-run happy path — GREEN |
| Send | Review shows entered amount + full recipient | P0 | 🟡 | real-value assert, no funds spent |
| Send | Send completes and shows success | P0 | ⏭️ | `funded` — spends testnet funds (KQB4→46BWX) |
| Send | Insufficient balance is blocked | P0 | ⬜ | `send_insufficient_balance` |
| Send | Rejected / discard returns to Home | P0 | ⬜ | `send_discard_sheet` |
| Navigation | Menu / Settings / Contacts reachable from Home | fund-free | ✅ | Wave A — 3/3 GREEN |
| Settings | Security(vault) · Notifications · Connections · Currency · Theme · Advanced open | fund-free | ✅ | Wave B — 6/6 GREEN |
| Accounts | Switcher opens · add-account options · create a 2nd account | fund-free | ✅ | Wave C — 3/3 GREEN |
| Overview | Receive QR (multichain net-pick) · Assets · History · NFTs tabs | fund-free | ✅ | Wave E — 4/4 GREEN |
| Contacts | Add-contact form fields · add contact → appears in list | fund-free | ✅ | Wave D — 2/2 GREEN |
| Security | Delete-all-data returns to onboarding | fund-free | ✅ | Wave G — 1/1 GREEN |
| Features | Swap / Fund entries (past age gate) | fund-free | ⏭️ | Wave F — PARKED: age-gate accept has no testID on web (needs app testID) |
| Onboarding | Import wallet by mnemonic | P1 | 🟡 | foundation keyword (used by send) |
| Onboarding | Lock → wrong password errors → unlock | P1 | ⬜ | force-lock needs SW → **pytest hatch** |
| Swap | Quote → review → (no funds) | P0 | ⬜ | zero coverage today |
| History | Transaction list + detail | P0 | ⬜ | |
| Assets | Asset detail · hide/remove | P0 | ⬜ | |
| Settings | Node / currency / theme / connections | P1 | ⬜ | breadth |
| Contacts | Add / edit / view | P1 | ⬜ | |

**Not in this repo (the app's TS suite owns these):** `window.ethereum`/`window.pera` dApp flows,
WalletConnect, offscreen document, approval popup-vs-window, service-worker lifecycle.
