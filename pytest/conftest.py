"""Extension-launch fixture for the pytest escape-hatch lane.

Mirrors resources/extension.resource. Use only for architectural blockers Robot can't reach
(service worker, window.ethereum injection, offscreen, approval-window orchestration).
"""

import os
import pytest
from playwright.sync_api import sync_playwright


@pytest.fixture
def extension_context():
    dist = os.environ.get("EXT_DIST")
    assert dist, "EXT_DIST must point at a built extension dist/ (see repo README)"
    headless_arg = "--headless=new"
    with sync_playwright() as p:
        context = p.chromium.launch_persistent_context(
            user_data_dir="",
            headless=False,
            args=[
                f"--disable-extensions-except={dist}",
                f"--load-extension={dist}",
                headless_arg,
            ],
        )
        try:
            yield context
        finally:
            context.close()


def extension_id(context):
    """Resolve the MV3 extension ID from its service-worker target.

    This is the capability Robot's Browser library lacks cleanly, and the reason this lane exists.
    """
    sw = context.service_workers[0] if context.service_workers else context.wait_for_event(
        "serviceworker"
    )
    # chrome-extension://<id>/...
    return sw.url.split("/")[2]
