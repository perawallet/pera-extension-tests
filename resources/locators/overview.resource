*** Settings ***
Documentation       Account-home / overview locators (receive, Assets/NFTs/History sub-tabs).
...                 Verified by probing the live Home. testID -> data-testid.


*** Variables ***
# --- Receive ---
${RECEIVE_BUTTON}            [data-testid="receive_button"]
${RECEIVE_QR_CODE}           [data-testid="receive_qr_code"]
${RECEIVE_COPY_ADDRESS}      [data-testid="receive_copy_address_button"]
${RECEIVE_SHARE_ADDRESS}     [data-testid="receive_share_address_button"]
# Multichain wallets show a "Choose Network" sheet before the QR.
${CHOOSE_NETWORK_HEADER}     [data-testid="choose_networks_header"]
${CHOOSE_NETWORK_ROW_FIRST}    [data-testid^="choose_networks_row_"] >> nth=0

# --- Account sub-tabs ---
${TAB_OVERVIEW}              [data-testid="tab_overview"]
${TAB_NFTS}                  [data-testid="tab_nfts"]
${TAB_HISTORY}              [data-testid="tab_history"]

# --- Per-tab content markers ---
${ASSET_NETWORK_FILTER}      [data-testid="asset_network_filter"]
${ASSET_ROW_NATIVE}          [data-testid="asset_row_native"]
${HISTORY_NETWORK_FILTER}    [data-testid="history_network_filter"]
${NFT_NETWORK_FILTER}        [data-testid="nft_network_filter"]
