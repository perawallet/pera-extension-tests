*** Settings ***
Documentation       Shared testID locators — the contract with the app. react-native-web renders a
...                 component's testID as `data-testid` (the app's own Playwright suite locates with
...                 getByTestId), so `[data-testid="..."]` is the right strategy for Browser library.
...                 Names below are confirmed against pera-react-native source unless marked CONFIRM.


*** Variables ***
# --- Onboarding (confirmed) ---
${ONBOARDING_HEADER}            [data-testid="onboarding_header_container"]
${CREATE_WALLET_BUTTON}         [data-testid="onboarding_create_wallet_button"]
${IMPORT_WALLET_BUTTON}         [data-testid="onboarding_import_account_button"]

# --- Shell / tabs ---
${TAB_MENU}                     [data-testid="tab_menu_button"]
${ACCOUNT_SCREEN}               [data-testid="account_screen"]
${MENU_SCREEN}                  [data-testid="menu_screen"]
${MENU_SETTINGS_BUTTON}         [data-testid="menu_settings_button"]
# tab_home/swap/fund are composed via template literal in the app — CONFIRM exact names on first dist.

# --- Vault / unlock (confirmed) ---
${UNLOCK_PASSWORD_INPUT}        [data-testid="unlock-password-input"]
${UNLOCK_SUBMIT}                [data-testid="unlock-submit"]
${TERMS_AGREE_BUTTON}           [data-testid="terms_agree_button"]

# --- Send (confirmed) ---
${SEND_INPUT_AMOUNT}            [data-testid="send_input_amount"]
${SEND_CONFIRM_RECIPIENT}       [data-testid="send_confirm_recipient"]
${SEND_CONFIRM_RECIPIENT_FULL}  [data-testid="send_confirm_recipient_full_address"]
${SEND_CONFIRM_BUTTON}          [data-testid="send_confirm_button"]
