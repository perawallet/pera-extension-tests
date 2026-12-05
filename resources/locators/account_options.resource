*** Settings ***
Documentation       Account-options locators — the per-account "More" panel (opened from the Home
...                 account card's `more_button`) and the gated view-recovery-passphrase flow.
...                 Verified by live-probing the dist. testID -> data-testid.


*** Variables ***
${MORE_BUTTON}                      [data-testid="more_button"]
${ACCOUNT_OPTIONS_HEADER}           [data-testid="account_options_header"]
${OPT_VIEW_PASSPHRASE}              [data-testid="account_option_view-passphrase"]
${OPT_RENAME}                       [data-testid="account_option_rename-account"]
${OPT_REMOVE}                       [data-testid="account_option_remove-account"]
${OPT_COPY_ALGO}                    [data-testid="account_network_algorand_copy"]
${OPT_QR_ALGO}                      [data-testid="account_network_algorand_qr"]

# --- Remove account (backup warning -> confirm). Removing a not-backed-up account warns first. ---
${REMOVE_BACKUP_CONTINUE}           [data-testid="remove_account_backup_continue_button"]
${REMOVE_BACKUP_CANCEL}             [data-testid="remove_account_backup_cancel_button"]
${REMOVE_CONFIRM}                   [data-testid="remove_account_confirm_button"]
${REMOVE_CANCEL}                    [data-testid="remove_account_cancel_button"]

# --- Vault re-auth (password gate before the passphrase is shown) ---
${REAUTH_PASSWORD}                  [data-testid="vault-reauth-password-input"]
${REAUTH_CONFIRM}                   [data-testid="vault-reauth-confirm"]
${REAUTH_CANCEL}                    [data-testid="vault-reauth-cancel"]
# The message lands in the general error node; the per-field `-password-input-error` stays empty.
${REAUTH_ERROR}                     [data-testid="vault-reauth-error"]

# --- Acknowledge sheet (4 checkbox rows must be checked before Reveal enables) ---
${ACK_SHEET}                        [data-testid="passphrase_acknowledge_bottom_sheet"]
${ACK_REVEAL}                       [data-testid="passphrase_acknowledge_bottom_sheet_reveal"]
${ACK_ROW_PREFIX}                   passphrase_acknowledge_bottom_sheet_row_

# --- The revealed 24-word recovery phrase + the chains it reaches ---
${PASSPHRASE_SHEET}                 [data-testid="view_passphrase_bottom_sheet"]
${PASSPHRASE_WORD}                  [data-testid^="view_passphrase_bottom_sheet_word_"]
${PASSPHRASE_REACH_ALGO_ADDRESS}    [data-testid="view_passphrase_bottom_sheet_reach_algorand_address"]
