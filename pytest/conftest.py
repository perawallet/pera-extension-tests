"""Extension-launch fixtures for the pytest escape-hatch lane.

Use this lane ONLY for architectural blockers Robot's Browser library can't reach cleanly:
the service worker (evaluate / lifecycle), window.ethereum / window.pera injection, the offscreen
document, and popup-vs-window approval orchestration. Everyday UI journeys stay in the Robot suite.

Runs headless: headed Chromium SIGBUS-crashes in macOS 26's ImageIO decoding the extension icon;
headless has no native toolbar, so it never hits that path and still loads the extension.
"""

import os

import pytest
from playwright.sync_api import Page, sync_playwright

PASSWORD = "pera-e2e-password-1"

# The exact session keys the vault's own lock clears (extensions/vault-chrome/src/vault/session.ts).
# Removing vault:unlocked fires a chrome.storage.onChanged listener, so the UI reacts and shows UnlockScreen.
_LOCK_SESSION_KEYS = ["vault:master-key", "vault:kv-auth-key", "vault:unlocked"]


class Extension:
    """A launched extension: its context, resolved id, service worker, and the flows a hatch test needs."""

    def __init__(self, context):
        self.context = context
        sw = (
            context.service_workers[0]
            if context.service_workers
            else context.wait_for_event("serviceworker")
        )
        self.service_worker = sw
        self.id = sw.url.split("/")[2]  # chrome-extension://<id>/...

    def open(self, surface: str = "expanded") -> Page:
        """Open one of the extension's HTML surfaces (expanded / popup / approval / offscreen)."""
        page = self.context.new_page()
        page.goto(f"chrome-extension://{self.id}/{surface}.html")
        page.wait_for_load_state("domcontentloaded")
        return page

    def create_wallet(self, page: Page) -> None:
        """First-run: password -> (skip passkey) -> Create wallet -> terms -> name -> Home."""
        page.get_by_test_id("create-password-input").fill(PASSWORD)
        page.get_by_test_id("create-password-confirm-input").fill(PASSWORD)
        page.get_by_test_id("create-password-submit").click()

        # The passkey step shows only on PRF-capable browsers; wait for it or the welcome, skip if shown.
        skip = page.get_by_test_id("passkey-unlock-setup-skip")
        welcome = page.get_by_test_id("onboarding_create_wallet_button")
        skip.or_(welcome).first.wait_for(state="visible", timeout=20_000)
        if skip.is_visible():
            skip.click()
            skip.wait_for(state="hidden", timeout=20_000)

        page.get_by_test_id("onboarding_create_wallet_button").click(timeout=20_000)
        page.get_by_test_id("terms_agree_button").click(timeout=20_000)
        # BIP39 + HD derivation takes a couple of seconds before NameAccount lands.
        page.get_by_test_id("name_account_finish_button").click(timeout=60_000)
        page.get_by_test_id("account_screen").wait_for(state="visible", timeout=30_000)
        self._dismiss_pin_prompt(page)

    def force_lock(self) -> None:
        """Lock the vault from the service worker, exactly as the app's own lockVault does — the capability Robot can't reach."""
        self.service_worker.evaluate(
            "async (keys) => { await chrome.storage.session.remove(keys); }",
            _LOCK_SESSION_KEYS,
        )

    @staticmethod
    def _dismiss_pin_prompt(page: Page) -> None:
        prompt = page.get_by_test_id("pin_security_prompt")
        try:
            prompt.wait_for(state="visible", timeout=4_000)
            page.get_by_test_id("pin_security_prompt_not_now_button").click()
        except Exception:
            pass  # prompt is optional


def _headless() -> bool:
    # Default headless (macOS local). CI runs headed under xvfb — set HEADLESS=false there — because
    # headless Chromium falls back to chrome-headless-shell, which does not load extensions.
    return os.environ.get("HEADLESS", "true").strip().lower() not in ("0", "false", "no")


@pytest.fixture
def extension():
    """A fresh extension context per test. Needs EXT_DIST; CHROMIUM_PATH and HEADLESS are optional."""
    dist = os.environ.get("EXT_DIST")
    assert dist, "EXT_DIST must point at a built extension dist/ (see pytest/README.md)"
    executable_path = os.environ.get("CHROMIUM_PATH") or None
    args = [f"--disable-extensions-except={dist}", f"--load-extension={dist}"]
    with sync_playwright() as p:
        context = p.chromium.launch_persistent_context(
            user_data_dir="",
            headless=_headless(),
            executable_path=executable_path,
            args=args,
        )
        try:
            yield Extension(context)
        finally:
            context.close()
