*** Settings ***
Documentation       Swap depth keywords (Wave J). Builds on the Wave F "Open Swap Form" entry and
...                 drives the fund-free surface: the insufficient-balance guardrail, the slippage
...                 and balance configuration sheet, and the asset / source-account selectors.
...                 A live quote and the confirmation screen are balance-AND-backend gated — see the
...                 parked case in suites/swap/swap.robot.
Library             Browser
Resource            features.resource
Resource            ../locators/swap.resource


*** Keywords ***
Enter Swap Pay Amount
    [Documentation]    The pay field is a real text input (unlike send's numpad).
    [Arguments]    ${amount}
    Fill Text    ${SWAP_PAY_INPUT}    ${amount}

Assert Swap Insufficient Balance
    [Documentation]    A fresh wallet holds no ALGO, so any pay amount exceeds the balance and the
    ...                form surfaces the insufficient-balance note. The quote/confirm path stays out
    ...                of reach — the point is that the shortfall is shown, not hidden.
    Wait For Elements State    ${SWAP_INSUFFICIENT_BALANCE}    visible    timeout=15s

Open Swap Config
    [Documentation]    Open the slippage / balance configuration sheet from the form.
    Wait For Elements State    ${SWAP_CONFIGURE_BUTTON}    visible    timeout=20s
    Click    ${SWAP_CONFIGURE_BUTTON}
    Wait For Elements State    ${SWAP_CONFIG_APPLY}    visible    timeout=15s

Assert Config Shows Slippage And Balance Shortcuts
    [Documentation]    Real form depth: the preset slippage chips, the custom option, the balance
    ...                shortcuts and the local-currency toggle are all present.
    Wait For Elements State    ${SWAP_CONFIG_SLIPPAGE_05}        visible    timeout=10s
    Wait For Elements State    ${SWAP_CONFIG_SLIPPAGE_1}         visible    timeout=10s
    Wait For Elements State    ${SWAP_CONFIG_SLIPPAGE_2}         visible    timeout=10s
    Wait For Elements State    ${SWAP_CONFIG_SLIPPAGE_5}         visible    timeout=10s
    Wait For Elements State    ${SWAP_CONFIG_SLIPPAGE_CUSTOM}    visible    timeout=10s
    Wait For Elements State    ${SWAP_CONFIG_BALANCE_25}         visible    timeout=10s
    Wait For Elements State    ${SWAP_CONFIG_BALANCE_50}         visible    timeout=10s
    Wait For Elements State    ${SWAP_CONFIG_BALANCE_75}         visible    timeout=10s
    Wait For Elements State    ${SWAP_CONFIG_BALANCE_100}        visible    timeout=10s
    Wait For Elements State    ${SWAP_CONFIG_LOCAL_CURRENCY}     visible    timeout=10s

Select Preset Slippage
    [Documentation]    Tap a preset slippage chip (e.g. 1 for 1%).
    [Arguments]    ${chip}=${SWAP_CONFIG_SLIPPAGE_1}
    Click    ${chip}

Set Custom Slippage
    [Documentation]    Choose the custom slippage option and type a value; assert it holds exactly.
    [Arguments]    ${value}
    Click    ${SWAP_CONFIG_SLIPPAGE_CUSTOM}
    Wait For Elements State    ${SWAP_CONFIG_SLIPPAGE_INPUT}    visible    timeout=10s
    Fill Text    ${SWAP_CONFIG_SLIPPAGE_INPUT}    ${value}
    ${held}=    Get Property    ${SWAP_CONFIG_SLIPPAGE_INPUT}    value
    Should Be Equal    ${held}    ${value}

Apply Swap Config
    [Documentation]    Apply the configuration; the sheet closes and the swap form returns.
    Wait For Elements State    ${SWAP_CONFIG_APPLY}    enabled    timeout=10s
    Click    ${SWAP_CONFIG_APPLY}
    Wait For Elements State    ${SWAP_CONFIG_APPLY}    hidden    timeout=15s
    Wait For Elements State    ${SWAP_PAY_INPUT}    visible    timeout=15s

Open Swap Pay Asset Selector
    [Documentation]    Open the "from" asset picker — it lists the account's own holdings.
    Wait For Elements State    ${SWAP_PAY_ASSET_SELECTOR}    visible    timeout=20s
    Click    ${SWAP_PAY_ASSET_SELECTOR}
    Wait For Elements State    ${SWAP_FROM_HOLDER_LABEL}    visible    timeout=15s

Select First Pay Asset
    [Documentation]    Pick the first holding (ALGO on a fresh wallet); the form reopens.
    Wait For Elements State    ${SWAP_ASSET_LIST_FIRST}    visible    timeout=15s
    Click    ${SWAP_ASSET_LIST_FIRST}
    Wait For Elements State    ${SWAP_PAY_INPUT}    visible    timeout=15s

Open Swap Source Account Selector
    [Documentation]    Tap the account pill; the source-account selection sheet opens.
    Wait For Elements State    ${SWAP_ACCOUNT_PILL}    visible    timeout=20s
    Click    ${SWAP_ACCOUNT_PILL}
    Wait For Elements State    ${SWAP_SOURCE_SEARCH}    visible    timeout=15s
