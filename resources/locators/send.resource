*** Settings ***
Documentation       Send-flow testIDs. Verified against pera-react-native source.
...                 The confirm screen is where real-value assertions live.


*** Variables ***
# --- Entry (home quick action) ---
${SEND_BUTTON}                      [data-testid="send_button"]

# --- Destination ---
${ADDRESS_SEARCH_INPUT}            [data-testid="address_search_input"]

# --- Fund-free entry via the native asset detail ---
# The generic Home "Send" opens an asset picker that filters to balance > 0, so a
# zero-balance wallet can't reach the amount screen that way. Opening Send from the
# ALGO (native) asset detail preselects the asset (canSelectAsset=false) and routes
# straight to the amount screen — the only fund-free path to it.
${SEND_NATIVE_ASSET_ROW}           [data-testid="asset_row_native"]
${ASSET_DETAILS_SCREEN}            [data-testid="asset_details_screen"]
${ASSET_DETAIL_SEND_BUTTON}        [data-testid="asset_detail_send_button"]

# --- Amount screen ---
${SEND_INPUT_AMOUNT}               [data-testid="send_input_amount"]
${SEND_INPUT_MAX_BUTTON}           [data-testid="send_input_max_button"]
${SEND_INPUT_NEXT_BUTTON}          [data-testid="send_input_next_button"]
${SEND_CLOSE_BUTTON}               [data-testid="send_close_button"]
# First-send info sheet's dismiss button carries no testID — target it by text (en locale).
${SEND_INFO_UNDERSTAND}            [data-testid="pw-bottom-sheet-stage"] >> text="I Understand"
# Amount entry is an on-screen NumberPad, NOT a text input. Suffix 0..9 / decimal / delete.
${NUMPAD_KEY_PREFIX}               numpad_key_

# --- Guardrail: a plain ALGO over-balance send is refused with an error TOAST and does
# NOT advance (it never reaches the destination/confirm screens). This is the oracle for
# "insufficient balance is blocked" — not the two testIDs below, which are other screens.
${TOAST_ERROR}                     [data-testid="toast_error"]
# send_insufficient_balance is the ARC-59 asset-inbox funding-shortfall SCREEN (sending an
# ASA to a non-opted-in receiver you can't cover), reached only from the inbox summary.
${SEND_INSUFFICIENT_BALANCE}       [data-testid="send_insufficient_balance"]
# send_fee_shortfall is an EVM fee-shortfall notice on the confirmation screen.
${SEND_FEE_SHORTFALL}              [data-testid="send_fee_shortfall"]

# --- Discard: close (X) the send flow after entering input -> confirmation sheet ---
${SEND_DISCARD_SHEET}              [data-testid="send_discard_sheet"]
${SEND_DISCARD_CONFIRM}            [data-testid="send_discard_confirm"]
${SEND_DISCARD_CANCEL}             [data-testid="send_discard_cancel"]

# --- Confirm screen (assert these values) ---
${SEND_CONFIRM_AMOUNT}             [data-testid="send_confirm_amount"]
${SEND_CONFIRM_RECIPIENT}          [data-testid="send_confirm_recipient"]
${SEND_CONFIRM_RECIPIENT_FULL}     [data-testid="send_confirm_recipient_full_address"]
${SEND_CONFIRM_NETWORK}            [data-testid="send_confirm_network"]
${SEND_CONFIRM_TOTAL}              [data-testid="send_confirm_total"]
${SEND_CONFIRM_BUTTON}             [data-testid="send_confirm_button"]

# --- Result ---
${SEND_SUCCESS}                    [data-testid="send_success"]
