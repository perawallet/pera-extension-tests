*** Settings ***
Documentation       Shared testID locators — the contract with the app. react-native-web renders
...                 a component's testID as a queryable attribute; keep these names in sync with
...                 the app so a rename is caught here, not in a silent failure.
...                 TODO(confirm on first real dist): verify each selector against the built popup.


*** Variables ***
# --- Onboarding ---
${ONBOARDING_HOME}          [data-testid="onboarding_home_screen"]
${CREATE_WALLET_BUTTON}     [data-testid="onboarding_create_button"]
${IMPORT_WALLET_BUTTON}     [data-testid="onboarding_import_button"]

# --- Shell / tabs (web: Home, Swap, Fund, Menu) ---
${TAB_HOME}                 [data-testid="tab_home_button"]
${TAB_SWAP}                 [data-testid="tab_swap_button"]
${TAB_FUND}                 [data-testid="tab_fund_button"]
${TAB_MENU}                 [data-testid="tab_menu_button"]
${ACCOUNT_SCREEN}           [data-testid="account_screen"]

# --- Send ---
${SEND_INPUT_AMOUNT}        [data-testid="send_input_amount"]
${SEND_CONFIRM_RECIPIENT}   [data-testid="send_confirm_recipient"]
