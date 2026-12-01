*** Settings ***
Documentation       Wave F — feature entries + form depth. Swap and Fund (on-ramp) reachable past the
...                 age gate, and their forms load and respond. Fund-free (no quote, no purchase).
Resource            ../../resources/common.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Tags           features    fund-free


*** Test Cases ***
Swap Form Opens After The Age Gate
    [Documentation]    Swap tab -> accept age gate -> the swap screen loads.
    Open Swap Tab

Fund On-Ramp Opens After The Age Gate
    [Documentation]    Fund tab -> accept age gate -> the on-ramp screen loads.
    Open Fund Tab

Swap Form Shows Pay And Receive Asset Selectors
    [Documentation]    Past the intro, the swap form exposes both asset selectors.
    Open Swap Form
    Wait For Elements State    ${SWAP_PAY_ASSET_SELECTOR}       visible    timeout=20s
    Wait For Elements State    ${SWAP_RECEIVE_ASSET_SELECTOR}    visible    timeout=20s

Swap Pay Input Accepts A Typed Amount
    [Documentation]    Real-value check: the pay field holds exactly what was typed.
    Open Swap Form
    Fill Text    ${SWAP_PAY_INPUT}    2.5
    ${value}=    Get Property    ${SWAP_PAY_INPUT}    value
    Should Be Equal    ${value}    2.5

Fund Form Shows Country Chip And The Fund And History Tabs
    [Documentation]    Past the intro, the on-ramp form exposes the country chip and its two tabs.
    Open Fund Form
    Wait For Elements State    ${FUND_TAB_FUND}       visible    timeout=20s
    Wait For Elements State    ${FUND_TAB_HISTORY}    visible    timeout=20s
