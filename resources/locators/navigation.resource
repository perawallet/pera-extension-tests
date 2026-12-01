*** Settings ***
Documentation       Navigation / shell locators (tabs, menu entries, destination screens).
...                 Verified against pera-react-native source. testID -> data-testid.


*** Variables ***
# --- Bottom tab bar (web: Home · Swap · Fund · Menu) ---
${TAB_SWAP_BUTTON}          [data-testid="tab_swap_button"]
${TAB_FUND_BUTTON}          [data-testid="tab_fund_button"]
# (tab_menu_button lives in locators/common.resource)

# --- Menu screen entries ---
${MENU_CONTACTS_BUTTON}     [data-testid="menu_contacts_button"]
${MENU_STAKING_BUTTON}      [data-testid="menu_staking_button"]
${MENU_PASTE_LINK_BUTTON}   [data-testid="menu_paste_link_button"]

# --- Destination screen roots ---
${SETTINGS_SCREEN}          [data-testid="settings_screen"]
${CONTACTS_LIST_SCREEN}     [data-testid="contacts_list_screen"]
# A fresh wallet has no contacts -> the list screen renders the empty state instead.
${CONTACTS_EMPTY_ADD}       [data-testid="contacts_empty_add_button"]
${SWAP_SOURCE_HEADER}       [data-testid="swap_source_account_header"]
