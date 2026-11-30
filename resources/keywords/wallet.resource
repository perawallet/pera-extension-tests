*** Settings ***
Documentation       Shared wallet primitives used by every flow: password, passkey skip, terms,
...                 pin nudge, naming, home assertion, unlock. Verified against the app's e2e specs.
Library             Browser
Resource            ../extension.resource
Resource            ../locators/common.resource
Resource            ../../data/test_data.resource


*** Keywords ***
Create Vault Password
    [Documentation]    First-run: set and confirm the vault password, then skip passkey if offered.
    Fill Text    ${CREATE_PASSWORD_INPUT}      ${PASSWORD}
    Fill Text    ${CREATE_PASSWORD_CONFIRM}    ${PASSWORD}
    Click        ${CREATE_PASSWORD_SUBMIT}
    Skip Passkey Setup If Offered

Skip Passkey Setup If Offered
    [Documentation]    The passkey step appears only on PRF-capable browsers; skip it if shown.
    ${offered}=    Run Keyword And Return Status
    ...    Wait For Elements State    ${PASSKEY_SETUP_SKIP}    visible    timeout=10s
    IF    ${offered}    Click    ${PASSKEY_SETUP_SKIP}

Accept Terms
    [Documentation]    Accept the onboarding Terms sheet (required after create/import).
    Wait For Elements State    ${TERMS_AGREE_BUTTON}    visible    timeout=20s
    Click    ${TERMS_AGREE_BUTTON}

Dismiss Pin Prompt If Present
    [Documentation]    The web PIN nudge can sit over Home on first run; dismiss it if shown.
    ${shown}=    Run Keyword And Return Status
    ...    Wait For Elements State    ${PIN_PROMPT}    visible    timeout=5s
    IF    ${shown}    Click    ${PIN_PROMPT_NOT_NOW}

Finish Naming Account
    [Documentation]    Accept the default account name; HD derivation can take up to a minute.
    Wait For Elements State    ${NAME_ACCOUNT_FINISH}    visible    timeout=60s
    Click    ${NAME_ACCOUNT_FINISH}

Assert On Account Home
    [Documentation]    The real portfolio screen is visible.
    Wait For Elements State    ${ACCOUNT_SCREEN}    visible    timeout=30s

Unlock With Password
    [Documentation]    Fill the unlock screen and submit.
    [Arguments]    ${pwd}=${PASSWORD}
    Fill Text    ${UNLOCK_PASSWORD_INPUT}    ${pwd}
    Click        ${UNLOCK_SUBMIT}
