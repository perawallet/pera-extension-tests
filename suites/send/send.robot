*** Settings ***
Documentation       P0 money flow: send happy-path with REAL value assertions.
...                 Skeleton — fill the steps once onboarding import + the send locators are
...                 confirmed on the first real dist. Uses deterministic fakes, never live funds;
...                 on-chain sends only ever between the two known test accounts.
Resource            ../../resources/extension.resource
Resource            ../../resources/locators.resource
Suite Setup         Launch Extension
Suite Teardown      Close Extension
Test Tags           p0    send    robot:skip    # unskip once the steps below are filled + verified


*** Test Cases ***
Send Algo Happy Path Asserts Amount And Recipient
    [Documentation]    Enter amount -> confirm screen shows the SAME amount and the full recipient.
    Open Extension Popup
    # TODO: import the funded test wallet (helper), reach Home, start a send.
    # Type Text    ${SEND_INPUT_AMOUNT}    0.1
    # On the confirm screen, assert the real value (not just existence):
    # ${amount}=    Get Text    ${SEND_CONFIRM_RECIPIENT}
    # Should Be Equal    ${amount}    0.1
    Log    Skeleton: fill send steps against the first real dist.    level=WARN
