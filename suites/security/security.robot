*** Settings ***
Documentation       Wave G — security / data lifecycle. Delete-all-data wipes the vault and, on web
...                 (no success sheet), returns to the create-password onboarding start. Fund-free.
Resource            ../../resources/common.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Tags           security    fund-free


*** Test Cases ***
Delete All Data Returns To Onboarding
    [Documentation]    Settings -> Remove all accounts -> confirm -> back at Create Password.
    Open Settings
    Click    [data-testid="settings_remove_all_accounts_button"]
    Wait For Elements State    [data-testid="settings_delete_all_confirm_button"]    visible    timeout=20s
    Click    [data-testid="settings_delete_all_confirm_button"]
    Wait For Elements State    ${CREATE_PASSWORD_INPUT}    visible    timeout=30s
