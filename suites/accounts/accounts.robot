*** Settings ***
Documentation       Wave C — Accounts. Switcher, add-account options, and creating a second
...                 account (fund-free — a new account is just a new address, no funds).
Resource            ../../resources/common.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Tags           accounts    fund-free


*** Test Cases ***
Account Switcher Opens With The Current Account
    [Documentation]    The switcher opens and lists at least the one existing account.
    Open Account Switcher
    Get Element Count    ${ACCOUNT_SWITCHER_ROW}    >=    1

Add Account Options Show Create And Import
    [Documentation]    Add account offers both create and import.
    Open Add Account Options
    Wait For Elements State    ${ADD_ACCOUNT_IMPORT_BUTTON}    visible    timeout=20s

Adding An Account Creates A Second Account
    [Documentation]    Creating another account returns Home and the switcher now lists two.
    Add Another Account
    ${count}=    Count Accounts
    Should Be True    ${count} >= 2    Expected 2+ accounts after adding one, got ${count}
