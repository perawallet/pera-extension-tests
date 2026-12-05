*** Settings ***
Documentation       Vault security-settings keywords: reach the Security screen and drive the
...                 change-password flow. Fund-free — a fresh created wallet owns its own password.
Library             Browser
Resource            wallet.resource
Resource            navigation.resource
Resource            ../locators/vault_security.resource


*** Keywords ***
Open Security Settings
    [Documentation]    Menu -> Settings -> Security (the vault security screen).
    Open Settings
    Click    ${SETTINGS_ITEM_SECURITY}
    Wait For Elements State    ${VAULT_SECURITY_SCREEN}    visible    timeout=20s

Ensure Change Password Fields Visible
    [Documentation]    The change-password block may be a collapsed section; expand it only if the
    ...                current-password field isn't already showing (clicking an open section would
    ...                toggle it shut).
    ${shown}=    Run Keyword And Return Status
    ...    Wait For Elements State    ${CHANGE_PW_CURRENT}    visible    timeout=3s
    IF    not ${shown}    Click    ${CHANGE_PW_SECTION}
    Wait For Elements State    ${CHANGE_PW_CURRENT}    visible    timeout=10s

Submit Password Change
    [Documentation]    Fill current/new/confirm and submit. Does NOT assert the outcome — the caller
    ...                asserts success or the specific field error.
    [Arguments]    ${current}    ${new}    ${confirm}
    Ensure Change Password Fields Visible
    Fill Text    ${CHANGE_PW_CURRENT}    ${current}
    Fill Text    ${CHANGE_PW_NEW}        ${new}
    Fill Text    ${CHANGE_PW_CONFIRM}    ${confirm}
    Click        ${CHANGE_PW_SUBMIT}

Lock Now
    [Documentation]    Tap "Lock now"; the expanded page itself drops to the unlock screen.
    Click    ${VAULT_SECURITY_LOCK_NOW}
    Wait For Elements State    ${UNLOCK_PASSWORD_INPUT}    visible    timeout=20s
