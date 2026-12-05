"""Hatch case: swap quote -> review -> confirm, fund-free, via a faked swap backend.

Why this is a hatch case and not Robot: the dev dist's real swap endpoints
(`/api/v4/swap/{pairs,quotes,assets}/`) sit behind the app-integrity gate and return 403 on a
local build, so the receive-asset list never loads (`swap_to_load_error`) and no quote is fetched.
The Robot lane has no way to supply those responses. Here, Playwright's `context.route` fulfils them
at the network layer with canned, schema-accurate bodies (which also bypasses the integrity gate —
the request never leaves the browser), and fakes the algod account read so the pay asset shows a
spendable balance and `canSwap` is true. That is enough to drive the whole quote -> review -> confirm
flow with real, asserted values.

Security: NOTHING is signed or sent. A fresh, unfunded wallet is used; the "balance" is a faked
network response, not funds. The test asserts the confirm screen's values and STOPS — it never
completes `swap-confirm-slide` (which would submit a real swap). See swap_fakes.py.
"""

from swap_fakes import install_swap_fakes, install_balance_fake


def _dismiss(page, test_id, timeout=8000):
    try:
        page.get_by_test_id(test_id).click(timeout=timeout)
    except Exception:
        pass


def test_swap_quote_review_confirm(extension):
    # Canned swap backend + a 5 ALGO spendable balance — both faked at the network layer.
    install_swap_fakes(extension.context)
    install_balance_fake(extension.context, algo=5.0)

    page = extension.open("expanded")
    extension.create_wallet(page)

    # Into Swap, past the age gate / intro (present only on first entry).
    page.get_by_test_id("tab_swap_button").click(timeout=20_000)
    _dismiss(page, "age-gate-declaration-confirm")
    _dismiss(page, "swap-intro-start-button")
    page.get_by_test_id("swap-pay-input").wait_for(state="visible", timeout=20_000)

    # Pick USDC as the receive asset (served by the faked pairs list) and pay 1 ALGO.
    page.get_by_test_id("swap-receive-asset-selector").click()
    page.get_by_test_id("swap-asset-item-31566704").click(timeout=10_000)
    page.get_by_test_id("swap-pay-input").fill("1")

    # The quote resolves: receive amount and the funded balance both come from the fakes.
    receive = page.get_by_test_id("swap-receive-amount")
    receive.wait_for(state="visible", timeout=20_000)
    assert "0.18" in receive.inner_text(), receive.inner_text()
    balance = page.get_by_test_id("swap-pay-balance")
    assert "5.00" in balance.inner_text(), balance.inner_text()
    # With a funded balance, the pay amount is affordable and the button enables.
    swap_button = page.get_by_test_id("swap-button")
    swap_button.wait_for(state="visible", timeout=10_000)
    assert swap_button.is_enabled(), "swap-button should enable once the balance covers the pay amount"

    # Review -> the confirm screen, asserting every detail row against the canned quote.
    swap_button.click(timeout=10_000)
    rate = page.get_by_test_id("swap-confirm-rate")
    rate.wait_for(state="visible", timeout=15_000)
    assert rate.inner_text() == "1 ALGO ≈ 0.18 USDC", rate.inner_text()
    assert page.get_by_test_id("swap-confirm-min-received").inner_text() == "0.1791 USDC"
    assert page.get_by_test_id("swap-confirm-price-impact").inner_text() == "0.12%"
    assert page.get_by_test_id("swap-confirm-network-fee").inner_text() == "0.002 ALGO"
    assert page.get_by_test_id("swap-confirm-pera-fee").inner_text() == "0.001 ALGO"

    # STOP. The confirm slide is present but must never be completed — it submits a real swap.
    assert page.get_by_test_id("swap-confirm-slide").is_visible()
