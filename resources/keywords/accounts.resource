*** Settings ***
Documentation       Account-management keywords (switcher, add account).
Library             Browser
Resource            wallet.resource
Resource            ../locators/accounts.resource


*** Keywords ***
Open Account Switcher
    [Documentation]    From Home, open the account switcher bottom sheet.
    Wait For Elements State    ${ACCOUNT_SELECTION_BUTTON}    visible    timeout=20s
    Click    ${ACCOUNT_SELECTION_BUTTON}
    Wait For Elements State    ${ACCOUNT_MENU_ADD_BUTTON}    visible    timeout=20s

Open Add Account Options
    [Documentation]    Switcher -> Add account -> the create/import options.
    Open Account Switcher
    Click    ${ACCOUNT_MENU_ADD_BUTTON}
    Wait For Elements State    ${ADD_ACCOUNT_ADD_BUTTON}    visible    timeout=20s

Add Another Account
    [Documentation]    Create a second Universal (multichain) account -> back on Home.
    Open Add Account Options
    Click    ${ADD_ACCOUNT_ADD_BUTTON}
    Click    ${ADD_ACCOUNT_MULTICHAIN_BUTTON}
    Finish Naming Account
    Assert On Account Home
    Dismiss Pin Prompt If Present

Count Accounts
    [Documentation]    Number of account rows in the switcher. Leaves the switcher OPEN — callers that
    ...                need to act on Home afterwards must close it first (the backdrop swallows taps).
    Open Account Switcher
    ${count}=    Get Element Count    ${ACCOUNT_SWITCHER_ROW}
    RETURN    ${count}
