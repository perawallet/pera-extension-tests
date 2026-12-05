*** Settings ***
Documentation       Wave O — Vault security depth. Beyond "the Security panel opens" (Wave B), this
...                 drives the change-password flow and proves the new password actually takes effect,
...                 plus the two validation guards. All fund-free: a fresh created wallet owns its own
...                 password; nothing on-chain, no secret, no funds.
Resource            ../../resources/common.resource
Resource            ../../resources/keywords/vault_security.resource
Resource            ../../resources/locators/vault_security.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Tags           security    fund-free


*** Variables ***
${NEW_PASSWORD}         pera-e2e-password-2
${WRONG_PASSWORD}       definitely-not-the-password


*** Test Cases ***
Changing The Password Succeeds
    [Documentation]    A valid current + matching new password reports success.
    [Tags]    p0
    Open Security Settings
    Submit Password Change    ${PASSWORD}    ${NEW_PASSWORD}    ${NEW_PASSWORD}
    Wait For Elements State    ${CHANGE_PW_SUCCESS}    visible    timeout=20s

Changed Password Actually Takes Effect
    [Documentation]    Real-value proof: after changing it, lock the wallet — the OLD password is
    ...                rejected and only the NEW password unlocks back to Home.
    [Tags]    p0
    Open Security Settings
    Submit Password Change    ${PASSWORD}    ${NEW_PASSWORD}    ${NEW_PASSWORD}
    Wait For Elements State    ${CHANGE_PW_SUCCESS}    visible    timeout=20s
    Lock Now
    # Old password no longer works.
    Unlock With Password    ${PASSWORD}
    Wait For Elements State    ${UNLOCK_ERROR}    visible    timeout=20s
    # New password does.
    Unlock With Password    ${NEW_PASSWORD}
    Wait For Elements State    ${ACCOUNT_SCREEN}    visible    timeout=30s

Wrong Current Password Is Rejected
    [Documentation]    A bad current password surfaces the current-password error and does not change
    ...                anything (no success shown).
    [Tags]    p1
    Open Security Settings
    Submit Password Change    ${WRONG_PASSWORD}    ${NEW_PASSWORD}    ${NEW_PASSWORD}
    Wait For Elements State    ${CHANGE_PW_ERROR}    visible    timeout=20s
    Get Text    ${CHANGE_PW_ERROR}    contains    incorrect
    Get Element Count    ${CHANGE_PW_SUCCESS}    ==    0

Mismatched Confirmation Is Rejected
    [Documentation]    A new/confirm mismatch surfaces the confirm error and does not change anything.
    [Tags]    p1
    Open Security Settings
    Submit Password Change    ${PASSWORD}    ${NEW_PASSWORD}    ${WRONG_PASSWORD}
    Wait For Elements State    ${CHANGE_PW_CONFIRM_ERROR}    visible    timeout=20s
    Get Element Count    ${CHANGE_PW_SUCCESS}    ==    0
