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
| Onboarding | Import wallet by mnemonic | P1 | 🟡 | foundation keyword (used by send) |
| Onboarding | Lock → wrong password errors → unlock | P1 | ⬜ | force-lock needs SW → **pytest hatch** |
| Swap | Quote → review → (no funds) | P0 | ⬜ | zero coverage today |
| History | Transaction list + detail | P0 | ⬜ | |
| Assets | Asset detail · hide/remove | P0 | ⬜ | |
| Settings | Node / currency / theme / connections | P1 | ⬜ | breadth |
| Contacts | Add / edit / view | P1 | ⬜ | |

**Not in this repo (the app's TS suite owns these):** `window.ethereum`/`window.pera` dApp flows,
WalletConnect, offscreen document, approval popup-vs-window, service-worker lifecycle.
