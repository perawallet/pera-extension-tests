*** Settings ***
Documentation       Send-flow keywords. The review screen is where real-value assertions live
...                 (amount, full recipient) — the quality bar, not mere existence checks.
...                 Sequence verified against pera-react-native send testIDs.
Library             Browser
Resource            wallet.resource
Resource            ../locators/send.resource


*** Keywords ***
Open Send
    [Documentation]    Tap the home quick-action Send button.
    Wait For Elements State    ${SEND_BUTTON}    visible    timeout=20s
    Click    ${SEND_BUTTON}

Enter Recipient
    [Documentation]    Type the recipient address into the destination search.
    [Arguments]    ${address}
    Fill Text    ${ADDRESS_SEARCH_INPUT}    ${address}

Enter Amount
    [Arguments]    ${amount}
    Fill Text    ${SEND_INPUT_AMOUNT}    ${amount}

Continue To Review
    Wait For Elements State    ${SEND_INPUT_NEXT_BUTTON}    enabled    timeout=20s
    Click    ${SEND_INPUT_NEXT_BUTTON}

Assert Review Shows
    [Documentation]    REAL-VALUE assertions: the confirm screen shows the amount and the full recipient.
    [Arguments]    ${amount}    ${recipient}
    Wait For Elements State    ${SEND_CONFIRM_BUTTON}    visible    timeout=20s
    Get Text    ${SEND_CONFIRM_AMOUNT}            contains    ${amount}
    Get Text    ${SEND_CONFIRM_RECIPIENT_FULL}    ==          ${recipient}

Confirm Send
    [Documentation]    FUNDED: taps the real send. Spends testnet funds. Only KQB4 -> 46BWX.
    Click    ${SEND_CONFIRM_BUTTON}

Assert Send Success
    Wait For Elements State    ${SEND_SUCCESS}    visible    timeout=30s

Open Amount From Native Asset
    [Documentation]    Fund-free route to the amount screen: Home -> ALGO (native) detail -> Send.
    ...                Preselecting the asset skips the balance>0 picker, so this works on a
    ...                zero-balance wallet — no funds and no secret needed.
    Wait For Elements State    ${SEND_NATIVE_ASSET_ROW}    visible    timeout=20s
    Click    ${SEND_NATIVE_ASSET_ROW}
    Wait For Elements State    ${ASSET_DETAIL_SEND_BUTTON}    visible    timeout=20s
    Click    ${ASSET_DETAIL_SEND_BUTTON}
    Wait For Elements State    ${SEND_INPUT_AMOUNT}    visible    timeout=20s
    Dismiss First Send Info

Dismiss First Send Info
    [Documentation]    A fresh wallet's first send auto-opens an info sheet (after a short delay)
    ...                whose "I Understand" button has no testID and whose scrim intercepts taps on
    ...                the amount screen. Dismiss it by text; dismissing sets the agreed flag so it
    ...                does not reappear this session.
    Wait For Elements State    ${SEND_INFO_UNDERSTAND}    visible    timeout=15s
    Click    ${SEND_INFO_UNDERSTAND}
    Wait For Elements State    ${SEND_INFO_UNDERSTAND}    hidden    timeout=10s

Type Amount Digit
    [Documentation]    Tap one NumberPad key (the amount field is not fillable).
    [Arguments]    ${digit}
    Click    [data-testid="${NUMPAD_KEY_PREFIX}${digit}"]

Tap Next
    [Documentation]    The Next button enables as soon as any digit is entered.
    Wait For Elements State    ${SEND_INPUT_NEXT_BUTTON}    enabled    timeout=20s
    Click    ${SEND_INPUT_NEXT_BUTTON}

Assert Exceeds Balance Blocked
    [Documentation]    An over-balance ALGO amount is refused with an error toast and the flow
    ...                stays on the amount screen — it never reaches the destination/confirm step.
    Wait For Elements State    ${TOAST_ERROR}    visible    timeout=10s
    Wait For Elements State    ${SEND_INPUT_AMOUNT}    visible    timeout=5s

Close Send Flow
    [Documentation]    Tap the send-flow close (X); with input entered this opens the discard sheet.
    Wait For Elements State    ${SEND_CLOSE_BUTTON}    visible    timeout=10s
    Click    ${SEND_CLOSE_BUTTON}

Confirm Discard
    [Documentation]    Discard the in-progress send; the send flow closes and reveals the screen it
    ...                was opened from (here, the ALGO asset detail).
    Wait For Elements State    ${SEND_DISCARD_SHEET}    visible    timeout=10s
    Click    ${SEND_DISCARD_CONFIRM}

Assert Send Flow Closed
    [Documentation]    The rejected send is gone — the amount screen is no longer shown and the
    ...                originating asset-detail screen is back.
    Wait For Elements State    ${SEND_INPUT_AMOUNT}    hidden    timeout=20s
    Wait For Elements State    ${ASSET_DETAILS_SCREEN}    visible    timeout=20s

Cancel Discard
    [Documentation]    Keep editing — the discard sheet closes and the amount screen stays.
    Wait For Elements State    ${SEND_DISCARD_SHEET}    visible    timeout=10s
    Click    ${SEND_DISCARD_CANCEL}
    Wait For Elements State    ${SEND_INPUT_AMOUNT}    visible    timeout=10s
