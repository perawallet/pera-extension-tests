*** Settings ***
Documentation       Swap / Fund (on-ramp) form locators (past the age gate + intro).
...                 Verified by probing the live forms. testID -> data-testid.


*** Variables ***
# --- Swap form ---
${SWAP_INTRO_START}             [data-testid="swap-intro-start-button"]
${SWAP_PAY_INPUT}              [data-testid="swap-pay-input"]
${SWAP_PAY_BALANCE}            [data-testid="swap-pay-balance"]
${SWAP_PAY_ASSET_SELECTOR}     [data-testid="swap-pay-asset-selector"]
${SWAP_RECEIVE_ASSET_SELECTOR}    [data-testid="swap-receive-asset-selector"]
${SWAP_FLIP_BUTTON}           [data-testid="swap-flip-button"]
${SWAP_MAX_BUTTON}            [data-testid="swap-max-button"]

# --- Fund / on-ramp form ---
${FUND_INTRO_START}           [data-testid="onramp-intro-start-button"]
${FUND_COUNTRY_CHIP}          [data-testid="onramp-country-chip"]
${FUND_TAB_FUND}              [data-testid="onramp-tab-fund"]
${FUND_TAB_HISTORY}           [data-testid="onramp-tab-history"]
