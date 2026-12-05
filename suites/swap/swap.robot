*** Settings ***
Documentation       Wave J — Swap depth. The fund-free swap surface: the insufficient-balance
...                 guardrail, the slippage / balance configuration sheet (with a real-value
...                 assertion on a custom slippage), and the asset + source-account selectors.
...                 Every case runs on a fresh zero-balance wallet — no funds, no secret.
...
...                 A live quote and the confirmation screen are both out of reach here, and not
...                 for want of funds: the dev dist's swap token-list backend is unreachable
...                 (the "to" asset list returns swap_to_load_error with zero rows), so no receive
...                 asset can be chosen and no quote is fetched. The quote -> confirm chain is
...                 captured as a parked case for when a reachable/faked backend is available.
Resource            ../../resources/common.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Tags           swap    fund-free


*** Test Cases ***
Swap Insufficient Balance Is Flagged
    [Documentation]    Entering more than the (zero) balance surfaces the insufficient-balance note
    ...                on the form — the shortfall is shown, not swallowed.
    [Tags]    p0
    Open Swap Form
    Enter Swap Pay Amount    1
    Assert Swap Insufficient Balance

Swap Config Exposes Slippage And Balance Shortcuts
    [Documentation]    The configuration sheet offers the preset + custom slippage options, the
    ...                25/50/75/100 balance shortcuts and the local-currency toggle.
    [Tags]    p0
    Open Swap Form
    Open Swap Config
    Assert Config Shows Slippage And Balance Shortcuts

Swap Slippage Config Applies A Preset
    [Documentation]    Selecting a preset slippage and applying closes the sheet and returns to form.
    [Tags]    p0
    Open Swap Form
    Open Swap Config
    Select Preset Slippage    ${SWAP_CONFIG_SLIPPAGE_1}
    Apply Swap Config

Swap Slippage Config Accepts A Custom Value
    [Documentation]    Real-value check: the custom slippage field holds exactly what was typed, and
    ...                applying it returns to the form.
    [Tags]    p0
    Open Swap Form
    Open Swap Config
    Set Custom Slippage    1.5
    Apply Swap Config

Swap Pay Asset Selector Lists The Holding
    [Documentation]    The "from" asset picker loads the account's own holdings (local, backend-free);
    ...                picking the holding returns to the form.
    [Tags]    p1
    Open Swap Form
    Open Swap Pay Asset Selector
    Select First Pay Asset

Swap Source Account Selector Opens
    [Documentation]    The account pill opens the source-account selection sheet.
    [Tags]    p1
    Open Swap Form
    Open Swap Source Account Selector

Swap Quote To Confirmation
    [Documentation]    COVERED in the pytest hatch — pytest/test_swap_quote.py drives the full quote ->
    ...                review -> confirm flow fund-free and asserts every swap-confirm-* row (rate,
    ...                min-received, price-impact, network/pera fees) with REAL values, stopping before
    ...                the slide. It cannot live in the Robot lane: on the dev dist the "to" asset list
    ...                returns swap_to_load_error (the swap backend is app-integrity-gated -> 403) and
    ...                the swap-button stays disabled on a zero balance, and only Playwright's
    ...                context.route (the hatch) can fulfil the swap backend + algod balance reads at
    ...                the network layer. See pytest/swap_fakes.py. This Robot case stays parked as the
    ...                traceability anchor; the hatch is the running coverage.
    [Tags]    p0    backend    robot:skip
    No Operation
