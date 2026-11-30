*** Settings ***
Documentation       P0 send flow with REAL-VALUE assertions. The default test stops before the
...                 Confirm tap, so it spends no funds. A separate funded test (robot:skip)
...                 completes a real send — KQB4 -> 46BWX only.
...                 Needs: EXT_DIST, EXTENSION_ID, RECIPIENT_ADDRESS, and SEND_TESTNET_MNEMONICS in env.
Resource            ../../resources/common.resource
Test Setup          Set Up Imported Funded Wallet
Test Teardown       Close Extension
Test Tags           send


*** Test Cases ***
Send Review Shows The Entered Amount And Full Recipient
    [Documentation]    Core value assertions — NO funds spent (stops before Confirm).
    [Tags]    p0
    Should Not Be Empty    ${RECIPIENT_ADDRESS}
    ...    Set RECIPIENT_ADDRESS (46BWX full address) with --variable before send tests.
    Open Send
    Enter Recipient    ${RECIPIENT_ADDRESS}
    Enter Amount    ${SEND_AMOUNT}
    Continue To Review
    Assert Review Shows    ${SEND_AMOUNT}    ${RECIPIENT_ADDRESS}

Send Completes And Shows Success
    [Documentation]    FUNDED — spends testnet funds, KQB4 -> 46BWX only. Unskip to run deliberately.
    [Tags]    p0    funded    robot:skip
    Open Send
    Enter Recipient    ${RECIPIENT_ADDRESS}
    Enter Amount    ${SEND_AMOUNT}
    Continue To Review
    Assert Review Shows    ${SEND_AMOUNT}    ${RECIPIENT_ADDRESS}
    Confirm Send
    Assert Send Success
