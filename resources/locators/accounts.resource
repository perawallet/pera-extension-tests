*** Settings ***
Documentation       Account-management locators (switcher, add-account, options/rename).
...                 Verified by probing the live Home + switcher. testID -> data-testid.


*** Variables ***
# --- Home triggers ---
${ACCOUNT_SELECTION_BUTTON}      [data-testid="account_selection_button"]

# --- Account switcher (bottom sheet) ---
${ACCOUNT_MENU_ADD_BUTTON}       [data-testid="account_menu_add_account_button"]
${ACCOUNT_MENU_SEARCH_BUTTON}    [data-testid="account_menu_search_button"]
${ACCOUNT_MENU_CLOSE_BUTTON}     [data-testid="account_menu_close_button"]
# Each account's row testID carries its address; match any with a prefix selector.
${ACCOUNT_SWITCHER_ROW}          [data-testid^="account_switcher_row_"]

# --- Add account options ---
${ADD_ACCOUNT_ADD_BUTTON}        [data-testid="add_account_add_button"]
${ADD_ACCOUNT_IMPORT_BUTTON}     [data-testid="add_account_import_button"]
${ADD_ACCOUNT_SEE_OTHER}         [data-testid="add_account_see_other_options_button"]
${ADD_ACCOUNT_CLOSE_BUTTON}      [data-testid="add_account_close_button"]
# "Add" opens an account-TYPE picker; Universal/multichain is the standard new account.
${ADD_ACCOUNT_MULTICHAIN_BUTTON}    [data-testid="add_account_options_multichain_button"]
${ADD_ACCOUNT_QUANTUM_BUTTON}       [data-testid="add_account_create_quantum_button"]
${ADD_ACCOUNT_MULTISIG_BUTTON}      [data-testid="add_account_create_multisig_button"]

# --- Account options / rename ---
${ACCOUNT_OPTIONS_HEADER}        [data-testid="account_options_header"]
${RENAME_ACCOUNT_INPUT}          [data-testid="rename_account_input"]
${RENAME_ACCOUNT_SAVE_BUTTON}    [data-testid="rename_account_save_button"]
