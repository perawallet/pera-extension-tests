*** Settings ***
Documentation       Send-flow testIDs. Verified against pera-react-native source.
...                 The confirm screen is where real-value assertions live.


*** Variables ***
# --- Entry (home quick action) ---
${SEND_BUTTON}                      [data-testid="send_button"]

# --- Destination ---
${ADDRESS_SEARCH_INPUT}            [data-testid="address_search_input"]

# --- Amount screen ---
${SEND_INPUT_AMOUNT}               [data-testid="send_input_amount"]
${SEND_INPUT_MAX_BUTTON}           [data-testid="send_input_max_button"]
${SEND_INPUT_NEXT_BUTTON}          [data-testid="send_input_next_button"]
${SEND_INSUFFICIENT_BALANCE}       [data-testid="send_insufficient_balance"]
${SEND_FEE_SHORTFALL}              [data-testid="send_fee_shortfall"]

# --- Confirm screen (assert these values) ---
${SEND_CONFIRM_AMOUNT}             [data-testid="send_confirm_amount"]
${SEND_CONFIRM_RECIPIENT}          [data-testid="send_confirm_recipient"]
${SEND_CONFIRM_RECIPIENT_FULL}     [data-testid="send_confirm_recipient_full_address"]
${SEND_CONFIRM_NETWORK}            [data-testid="send_confirm_network"]
${SEND_CONFIRM_TOTAL}              [data-testid="send_confirm_total"]
${SEND_CONFIRM_BUTTON}             [data-testid="send_confirm_button"]

# --- Result ---
${SEND_SUCCESS}                    [data-testid="send_success"]
