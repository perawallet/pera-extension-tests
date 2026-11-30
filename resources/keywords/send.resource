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
