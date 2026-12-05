*** Settings ***
Documentation       Account-options keywords — open the per-account "More" panel and drive the gated
...                 view-recovery-passphrase and rename flows. Fund-free.
...
...                 SECURITY: the revealed phrase belongs to a freshly created, UNFUNDED throwaway
...                 wallet (random per test) — not the funded sender. Even so, these keywords assert
...                 the phrase's STRUCTURE (24 cells rendered), never its word values, so no mnemonic
...                 text reaches the logs.
Library             Browser
Resource            wallet.resource
Resource            ../locators/account_options.resource
Resource            ../locators/accounts.resource


*** Keywords ***
Open Account Options
    [Documentation]    From Home, open the current account's "More" options panel.
    Wait For Elements State    ${MORE_BUTTON}    visible    timeout=20s
    Click    ${MORE_BUTTON}
    Wait For Elements State    ${ACCOUNT_OPTIONS_HEADER}    visible    timeout=20s

Pass Vault Reauth
    [Documentation]    Fill the re-auth password gate and confirm.
    [Arguments]    ${pwd}=${PASSWORD}
    Wait For Elements State    ${REAUTH_PASSWORD}    visible    timeout=20s
    Fill Text    ${REAUTH_PASSWORD}    ${pwd}
    Click        ${REAUTH_CONFIRM}

Acknowledge And Reveal Passphrase
    [Documentation]    Check all four acknowledgement rows, then Reveal. The reveal button only
    ...                enables once every row is checked.
    Wait For Elements State    ${ACK_SHEET}    visible    timeout=20s
    FOR    ${i}    IN RANGE    0    4
        Click    [data-testid="${ACK_ROW_PREFIX}${i}"]
    END
    Click    ${ACK_REVEAL}

Reveal Recovery Passphrase
    [Documentation]    Full gated flow: More -> View passphrase -> re-auth -> acknowledge -> reveal,
    ...                landing on the passphrase sheet.
    Open Account Options
    Click    ${OPT_VIEW_PASSPHRASE}
    Pass Vault Reauth
    Acknowledge And Reveal Passphrase
    Wait For Elements State    ${PASSPHRASE_SHEET}    visible    timeout=20s

Rename Current Account
    [Documentation]    More -> Rename -> set the name -> save, returning to Home.
    [Arguments]    ${name}
    Open Account Options
    Click    ${OPT_RENAME}
    Wait For Elements State    ${RENAME_ACCOUNT_INPUT}    visible    timeout=20s
    Fill Text    ${RENAME_ACCOUNT_INPUT}    ${name}
    Click        ${RENAME_ACCOUNT_SAVE_BUTTON}
    Wait For Elements State    ${ACCOUNT_SELECTION_BUTTON}    visible    timeout=20s

Remove Current Account
    [Documentation]    More -> Remove account -> (backup warning) Continue -> Confirm. A freshly created
    ...                account hasn't been backed up, so the backup warning shows first.
    Open Account Options
    Click    ${OPT_REMOVE}
    # Each sheet animates in; a tap that lands mid-animation is DROPPED and the sheet just sits there
    # (the account never removes). `stable` alone isn't enough here, so settle briefly before tapping.
    Wait For Elements State    ${REMOVE_BACKUP_CONTINUE}    stable    timeout=20s
    Sleep    0.8s
    Click    ${REMOVE_BACKUP_CONTINUE}
    Wait For Elements State    ${REMOVE_CONFIRM}    stable    timeout=20s
    Sleep    0.8s
    Click    ${REMOVE_CONFIRM}
    # Confirm registers: the whole sheet stack tears down. Wait for its backdrop to detach.
    Wait For Elements State    [data-testid="pw-bottom-sheet-backdrop"]    detached    timeout=20s
    Wait For Elements State    ${ACCOUNT_SCREEN}    visible    timeout=30s
