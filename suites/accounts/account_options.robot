*** Settings ***
Documentation       Wave P — Account-options depth: view the recovery passphrase (the #1 fund-free
...                 coverage gap) through its full gated flow, prove the gate rejects a wrong
...                 password, and rename the account with a real-value check. All fund-free on a fresh
...                 created wallet; the revealed phrase is a random throwaway and only its structure is
...                 asserted (never its word values), so no mnemonic reaches the logs.
Resource            ../../resources/common.resource
Resource            ../../resources/keywords/account_options.resource
Resource            ../../resources/locators/account_options.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Tags           accounts    fund-free


*** Test Cases ***
Viewing The Recovery Passphrase Shows 24 Words
    [Documentation]    The gated flow reveals the recovery phrase: exactly 24 word cells render, plus
    ...                the Algorand address it reaches. (Values are not read — structure only.)
    [Tags]    p0
    Reveal Recovery Passphrase
    Get Element Count    ${PASSPHRASE_WORD}    ==    24
    Wait For Elements State    ${PASSPHRASE_REACH_ALGO_ADDRESS}    visible    timeout=10s

Revealing The Passphrase Requires The Right Password
    [Documentation]    A wrong re-auth password is rejected and the phrase is never shown.
    [Tags]    p0
    Open Account Options
    Click    ${OPT_VIEW_PASSPHRASE}
    Pass Vault Reauth    definitely-not-the-password
    Wait For Elements State    ${REAUTH_ERROR}    visible    timeout=20s
    Get Element Count    ${PASSPHRASE_SHEET}    ==    0

Renaming The Account Persists On Home
    [Documentation]    Real-value: renaming the account updates the name shown on Home.
    [Tags]    p1
    Rename Current Account    Renamed-Wallet-QA
    Get Text    ${ACCOUNT_SELECTION_BUTTON}    contains    Renamed-Wallet-QA

Removing An Account Drops The Count
    [Documentation]    Real-value: add a second account (its creation is asserted by Add Another
    ...                Account), remove the current one, and the switcher is back to a single account.
    ...                Fund-free — an account is just an address. (Count opens the switcher as the final
    ...                step, so no on-Home tap follows it to be swallowed by the backdrop.)
    [Tags]    p0
    Add Another Account
    Remove Current Account
    ${after}=    Count Accounts
    Should Be Equal As Integers    ${after}    1
