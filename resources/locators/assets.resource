*** Settings ***
Documentation       Assets locators (add asset, manage assets). Verified by probing the live Home.


*** Variables ***
${ADD_ASSET_BUTTON}            [data-testid="add_asset_button"]
${MANAGE_ASSETS_BUTTON}        [data-testid="manage_assets_button"]
${ADD_ASSET_NETWORK_FILTER}    [data-testid="add_asset_network_filter"]
${MANAGE_ASSETS_SORT}          [data-testid="manage_assets_sort"]
${MANAGE_ASSETS_HIDE_TOKENS}   [data-testid="manage_assets_hide_tokens"]
${MANAGE_ASSETS_REMOVE}        [data-testid="manage_assets_remove"]

# --- Asset detail (reached by tapping the native/ALGO row on Home) ---
${ASSET_DETAIL_NATIVE_ROW}     [data-testid="asset_row_native"]
${ASSET_DETAIL_SCREEN}         [data-testid="asset_details_screen"]
${ASSET_DETAIL_SEND}           [data-testid="asset_detail_send_button"]
${ASSET_DETAIL_RECEIVE}        [data-testid="asset_detail_receive_button"]
${ASSET_DETAIL_SWAP}           [data-testid="asset_detail_swap_button"]
${ASSET_DETAIL_HOLDINGS_HEADER}    [data-testid="asset_holdings_header"]
${ASSET_DETAIL_HOLDINGS_AMOUNT}    [data-testid="asset_holdings_amount"]
${ASSET_DETAIL_TOKEN_AMOUNT}       [data-testid="asset_holdings_token_amount"]
