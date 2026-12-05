*** Settings ***
Documentation       Vault security-settings locators (the extension's Settings -> Security screen).
...                 The extension uses the vault module's security screen (`vault-security-screen`),
...                 NOT the mobile `settings_security_screen`. Verified by live-probing the dist.
...                 testID -> data-testid.


*** Variables ***
${SETTINGS_ITEM_SECURITY}           [data-testid="settings_item_security"]
${VAULT_SECURITY_SCREEN}            [data-testid="vault-security-screen"]

# --- Change password (current -> new -> confirm -> submit) ---
${CHANGE_PW_SECTION}                [data-testid="vault-security-change-password-section"]
${CHANGE_PW_CURRENT}                [data-testid="vault-security-current-password"]
${CHANGE_PW_NEW}                    [data-testid="vault-security-new-password"]
${CHANGE_PW_CONFIRM}               [data-testid="vault-security-confirm-new-password"]
${CHANGE_PW_SUBMIT}                 [data-testid="vault-security-change-password-submit"]
${CHANGE_PW_SUCCESS}               [data-testid="vault-security-change-password-success"]
# The ACTUAL error message lands in the general error node (the per-field `-error` nodes stay empty
# for a wrong current password); only the new/confirm MISMATCH populates the per-field confirm node.
${CHANGE_PW_ERROR}                  [data-testid="vault-security-change-password-error"]
${CHANGE_PW_CONFIRM_ERROR}          [data-testid="vault-security-confirm-new-password-error"]

# --- Lock now -> the expanded page itself shows the unlock screen (no popup needed) ---
${VAULT_SECURITY_LOCK_NOW}          [data-testid="vault-security-lock-now"]
# The lock-now unlock screen rejects a bad password via the shared ${UNLOCK_ERROR} (`unlock-error`),
# the same node the popup uses — verified live.
