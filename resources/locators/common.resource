*** Settings ***
Documentation       Shared testID locators (vault, terms, passkey, pin, unlock, account shell).
...                 testID -> data-testid (confirmed: app's own Playwright suite uses getByTestId).
...                 All names verified against pera-react-native source.


*** Variables ***
# --- Vault / create password ---
${CREATE_PASSWORD_INPUT}        [data-testid="create-password-input"]
${CREATE_PASSWORD_CONFIRM}      [data-testid="create-password-confirm-input"]
${CREATE_PASSWORD_SUBMIT}       [data-testid="create-password-submit"]

# --- Passkey setup step (offered only when the browser reports PRF support) ---
${PASSKEY_SETUP_SKIP}           [data-testid="passkey-unlock-setup-skip"]

# --- Terms gate ---
${TERMS_AGREE_BUTTON}           [data-testid="terms_agree_button"]

# --- PIN security prompt (web shows a nudge, not a real PIN) ---
${PIN_PROMPT}                   [data-testid="pin_security_prompt"]
${PIN_PROMPT_NOT_NOW}           [data-testid="pin_security_prompt_not_now_button"]

# --- Name account ---
${NAME_ACCOUNT_FINISH}          [data-testid="name_account_finish_button"]

# --- Account home / shell ---
${ACCOUNT_SCREEN}               [data-testid="account_screen"]
${MENU_SCREEN}                  [data-testid="menu_screen"]
${TAB_MENU_BUTTON}              [data-testid="tab_menu_button"]
${MENU_SETTINGS_BUTTON}         [data-testid="menu_settings_button"]

# --- Unlock ---
${UNLOCK_PASSWORD_INPUT}        [data-testid="unlock-password-input"]
${UNLOCK_SUBMIT}                [data-testid="unlock-submit"]
${UNLOCK_ERROR}                 [data-testid="unlock-error"]
${UNLOCK_CORRUPTED_ERROR}       [data-testid="unlock-corrupted-error"]
