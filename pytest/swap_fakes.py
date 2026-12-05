"""Deterministic fake for the Pera swap router, for the quote -> confirm flow.

The dev dist's real swap endpoints (`/api/v4/swap/pairs|quotes/`, `/api/v4/assets/`) return 403:
they sit behind the app-integrity gate, which a local/dev build can't satisfy. So the receive-asset
list never loads (swap_to_load_error) and no quote is fetched. Here we fulfill those endpoints at the
network layer with canned, schema-accurate responses, which also bypasses the integrity gate (the
request never leaves the browser). Nothing is signed or sent — the test stops before the confirm slide.

Schemas mirrored from packages/swaps/src/api/{pairs,assets,quotes}/schema.ts.
"""

import json
import re

# CAIP ids exactly as the real request forms them (mainnet Algorand genesis prefix).
CAIP2_ALGO_MAINNET = "algorand:wGHE2Pwdvd7S12BL5FaOP20EGYesN73k"
ALGO_ROUTER_ID = f"{CAIP2_ALGO_MAINNET}/asa:0"
USDC_ROUTER_ID = f"{CAIP2_ALGO_MAINNET}/asa:31566704"

_ALGO_ITEM = {
    "asset_id": ALGO_ROUTER_ID,
    "name": "Algorand",
    "unit_name": "ALGO",
    "fraction_decimals": 6,
    "logo": None,
    "verification_tier": "trusted",
}
_USDC_ITEM = {
    "asset_id": USDC_ROUTER_ID,
    "name": "USD Coin",
    "unit_name": "USDC",
    "fraction_decimals": 6,
    "logo": None,
    "verification_tier": "trusted",
}

# pairs: only kind == "token" rows are offered as receive assets.
_PAIRS_RESPONSE = {
    "next": None,
    "previous": None,
    "results": [
        {"kind": "token", "asset": _USDC_ITEM, "aggregator": "pera", "funding_method": "swap"},
    ],
}

# POST /api/v4/assets/ — asset metadata lookup (loose list of asset items).
_ASSETS_RESPONSE = {"next": None, "previous": None, "results": [_ALGO_ITEM, _USDC_ITEM]}


def _quote_response(source_amount_base: str) -> dict:
    """One offer: source_amount ALGO -> ~0.18x USDC, with pera + network fees and a small price impact."""
    # A plausible rate ~0.18 USDC per ALGO; both 6 decimals so the base-unit math is 1:0.18.
    expected = str(int(int(source_amount_base) * 0.18))
    minimum = str(int(int(expected) * 0.995))  # 0.5% slippage floor
    return {
        "aggregator": "pera",
        "results": [
            {
                "quote_id": "fake-quote-0001",
                "aggregator": "pera",
                "provider": "tinyman",
                "provider_display_name": "Tinyman",
                "provider_icon_url": None,
                "source_asset": _ALGO_ITEM,
                "destination_asset": _USDC_ITEM,
                "source_amount": source_amount_base,
                "destination_amount_expected": expected,
                "destination_amount_minimum": minimum,
                "source_amount_usd_value": "0.18",
                "destination_amount_usd_value": "0.18",
                "fees": [
                    {"kind": "pera", "asset_id": ALGO_ROUTER_ID, "amount": "1000", "usd_value": "0.0002"},
                    {"kind": "network", "asset_id": ALGO_ROUTER_ID, "amount": "2000", "usd_value": "0.0004"},
                ],
                "funding_method": "swap",
                "expires_at": None,
                "deposit_address": None,
                "extras": {"price_impact": "0.12"},
            }
        ],
    }


def _fulfill(route, payload: dict) -> None:
    route.fulfill(status=200, content_type="application/json", body=json.dumps(payload))


def _algod_account(addr: str, micro_algo: int) -> dict:
    """A minimal algod /v2/accounts/<addr> body: a funded, plain (no assets/apps) account."""
    return {
        "address": addr,
        "amount": micro_algo,
        "amount-without-pending-rewards": micro_algo,
        "min-balance": 100000,
        "pending-rewards": 0,
        "rewards": 0,
        "round": 40000000,
        "status": "Offline",
        "total-apps-opted-in": 0,
        "total-assets-opted-in": 0,
        "total-created-apps": 0,
        "total-created-assets": 0,
        "assets": [],
        "apps-local-state": [],
        "created-apps": [],
        "created-assets": [],
    }


# ALGO leaf under /v2/accounts/<58-char address> (not .../transactions, .../assets etc).
_ACCOUNT_RE = re.compile(r"/v2/accounts/([A-Z2-7]{58})$")


def install_balance_fake(context, algo: float = 5.0) -> None:
    """Fake the algod account read so the swap pay-asset shows a spendable ALGO balance.

    canSwap gates on the account's ALGO balance; a fresh wallet is 0, so swap-button stays
    disabled and the confirm screen is unreachable. The balance is read live from algod
    (`mainnet-api.algonode.cloud/v2/accounts/<addr>`), so fulfilling that read with a funded
    body is enough to enable the swap without any funds. Still nothing is signed or sent.
    """
    micro = int(round(algo * 1_000_000))

    def handler(route):
        m = _ACCOUNT_RE.search(route.request.url)
        if m:
            _fulfill(route, _algod_account(m.group(1), micro))
        else:
            route.continue_()

    context.route("**/v2/accounts/**", handler)


def install_swap_fakes(context) -> list:
    """Route the swap router endpoints to canned responses. Returns a log of fulfilled URLs."""
    served = []

    def handler(route):
        url = route.request.url
        if "/api/v4/swap/pairs/" in url:
            served.append(url)
            _fulfill(route, _PAIRS_RESPONSE)
        elif "/api/v4/swap/quotes/" in url:
            served.append(url)
            amount = "1000000"
            try:
                body = route.request.post_data_json
                if body and body.get("source_amount"):
                    amount = str(body["source_amount"])
            except Exception:
                pass
            _fulfill(route, _quote_response(amount))
        elif "/api/v4/assets/" in url:
            served.append(url)
            _fulfill(route, _ASSETS_RESPONSE)
        else:
            route.continue_()

    context.route("**/api/v4/swap/**", handler)
    context.route("**/api/v4/assets/**", handler)
    return served
