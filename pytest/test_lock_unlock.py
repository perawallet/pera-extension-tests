"""Hatch case: lock the vault via the service worker, then unlock through the popup.

This is the canonical reason the hatch lane exists. A real lock clears the vault master key from
`chrome.storage.session`, which only the service worker can touch — Robot's Browser library drives
pages, not the SW, so it cannot produce this state. Mirrors the app's own onboarding.spec SW-force-lock.

Security: the password here is a throwaway for a freshly created (unfunded) wallet. No mnemonic, no funds.
"""

from conftest import PASSWORD

WRONG_PASSWORD = "definitely-not-the-password"


def test_force_lock_then_wrong_then_correct_password(extension):
    # Create a wallet and land on Home.
    home = extension.open("expanded")
    extension.create_wallet(home)

    # Lock it the way the vault really locks — drop the session master key from the SW.
    extension.force_lock()

    # The popup now demands the password.
    popup = extension.open("popup")
    unlock_input = popup.get_by_test_id("unlock-password-input")
    unlock_input.wait_for(state="visible", timeout=20_000)

    # Wrong password is rejected and surfaces the error, staying on the unlock screen.
    unlock_input.fill(WRONG_PASSWORD)
    popup.get_by_test_id("unlock-submit").click()
    popup.get_by_test_id("unlock-error").wait_for(state="visible", timeout=20_000)

    # Correct password unlocks and returns to Home. Argon2 derivation takes a moment.
    unlock_input.fill(PASSWORD)
    popup.get_by_test_id("unlock-submit").click()
    popup.get_by_test_id("account_screen").wait_for(state="visible", timeout=30_000)
