*** Settings ***
Documentation       Onboarding flows: create a new wallet, or import an existing one by mnemonic.
...                 Sequences verified against onboarding.spec.ts and quantum-import.spec.ts.
Library             Browser
Library             String
Resource            wallet.resource
Resource            ../locators/onboarding.resource


*** Keywords ***
Create New Wallet
    [Documentation]    First-run happy path: password -> Create wallet -> terms -> name -> Home.
    Open Expanded Page
    Create Vault Password
    Wait For Elements State    ${ONBOARDING_CREATE_WALLET}    visible    timeout=20s
    Click    ${ONBOARDING_CREATE_WALLET}
    Accept Terms
    Finish Naming Account
    Assert On Account Home
    Dismiss Pin Prompt If Present

Import Wallet With Mnemonic
    [Documentation]    First-run import of a standard (Algo25) 25-word wallet.
    [Arguments]    ${mnemonic}
    Open Expanded Page
    Create Vault Password
    Wait For Elements State    ${ONBOARDING_IMPORT_ACCOUNT}    visible    timeout=20s
    Click    ${ONBOARDING_IMPORT_ACCOUNT}
    Accept Terms
    Click    ${IMPORT_RECOVER_WALLET}
    Click    ${IMPORT_OPTION_ALGO25}
    Click    ${IMPORT_INFO_RECOVER}
    Enter Mnemonic Words    ${mnemonic}
    Wait For Elements State    ${IMPORT_SUBMIT_BUTTON}    enabled    timeout=20s
    Click    ${IMPORT_SUBMIT_BUTTON}
    Finish Naming Account
    Assert On Account Home
    Dismiss Pin Prompt If Present

Enter Mnemonic Words
    [Documentation]    Fill the indexed word inputs. Logging is muted — word values are secret.
    [Arguments]    ${mnemonic}
    @{words}=    Split String    ${mnemonic}
    Set Log Level    NONE
    FOR    ${index}    ${word}    IN ENUMERATE    @{words}
        Fill Text    [data-testid="${IMPORT_WORD_INPUT_PREFIX}${index}"]    ${word}
    END
    Set Log Level    INFO
