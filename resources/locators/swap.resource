*** Settings ***
Documentation       Swap depth locators (Wave J) — guardrail, slippage/balance configuration,
...                 asset + source-account selection, and the quote/confirmation chain.
...                 The basic form locators (pay input, asset selectors, flip, max) live in
...                 locators/features.resource and are reused, not redefined, here.
...                 Verified by probing the live swap form on the built dist. testID -> data-testid.


*** Variables ***
# --- Form controls / guardrail ---
${SWAP_CONFIGURE_BUTTON}           [data-testid="swap-configure-button"]
${SWAP_ACCOUNT_PILL}               [data-testid="swap_account_pill"]
${SWAP_INFO_BUTTON}                [data-testid="swap_info_button"]
${SWAP_INSUFFICIENT_BALANCE}       [data-testid="swap_insufficient_balance"]
${SWAP_RECEIVE_AMOUNT}             [data-testid="swap-receive-amount"]

# --- Configuration sheet (slippage + balance shortcuts) ---
${SWAP_CONFIG_APPLY}               [data-testid="swap-config-apply"]
${SWAP_CONFIG_SLIPPAGE_CUSTOM}     [data-testid="swap-config-slippage-chip-custom"]
${SWAP_CONFIG_SLIPPAGE_INPUT}      [data-testid="swap-config-slippage-input"]
${SWAP_CONFIG_SLIPPAGE_05}         [data-testid="swap-config-slippage-chip-0.5"]
${SWAP_CONFIG_SLIPPAGE_1}          [data-testid="swap-config-slippage-chip-1"]
${SWAP_CONFIG_SLIPPAGE_2}          [data-testid="swap-config-slippage-chip-2"]
${SWAP_CONFIG_SLIPPAGE_5}          [data-testid="swap-config-slippage-chip-5"]
${SWAP_CONFIG_BALANCE_25}          [data-testid="swap-config-balance-chip-25"]
${SWAP_CONFIG_BALANCE_50}          [data-testid="swap-config-balance-chip-50"]
${SWAP_CONFIG_BALANCE_75}          [data-testid="swap-config-balance-chip-75"]
${SWAP_CONFIG_BALANCE_100}         [data-testid="swap-config-balance-chip-100"]
${SWAP_CONFIG_LOCAL_CURRENCY}      [data-testid="swap_local_currency_toggle"]

# --- Pay ("from") asset selection — lists the account's own holdings (local, backend-free) ---
${SWAP_FROM_HOLDER_LABEL}          [data-testid="swap-from-holder-label"]
${SWAP_ASSET_LIST_FIRST}           [data-testid="asset-list-item-0"]

# --- Source-account selection (the account pill) ---
${SWAP_SOURCE_SEARCH}              [data-testid="searchable-list-search-input"]

# --- Quote + confirmation (the FUNDED chain; see the parked case) ---
# A live quote needs a reachable swap token-list / quote backend. On the dev dist the "to" asset
# list returns swap_to_load_error (0 rows), so no receive asset can be chosen and no quote is
# fetched. These are captured for when a backend/fake is wired.
${SWAP_TO_LOAD_ERROR}              [data-testid="swap_to_load_error"]
${SWAP_TO_RETRY_BUTTON}            [data-testid="swap_to_retry_button"]
${SWAP_BUTTON}                     [data-testid="swap-button"]
${SWAP_QUOTE_DETAILS}              [data-testid="swap-quote-details"]
${SWAP_CONFIRM_SLIDE}             [data-testid="swap-confirm-slide"]
${SWAP_CONFIRM_RATE}              [data-testid="swap-confirm-rate"]
${SWAP_CONFIRM_MIN_RECEIVED}      [data-testid="swap-confirm-min-received"]
${SWAP_CONFIRM_PRICE_IMPACT}      [data-testid="swap-confirm-price-impact"]
${SWAP_CONFIRM_NETWORK_FEE}       [data-testid="swap-confirm-network-fee"]
${SWAP_CONFIRM_PERA_FEE}          [data-testid="swap-confirm-pera-fee"]
