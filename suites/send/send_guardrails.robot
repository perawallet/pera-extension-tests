*** Settings ***
Documentation       P0 send guardrails — the negative paths, all FUND-FREE and SECRET-FREE.
...                 A fresh wallet has no balance, so every amount here exceeds it: the point is
...                 that the app REFUSES the send and lets the user back out cleanly. No funds are
...                 ever spent and no destination is ever reached. Reaches the amount screen via
...                 the ALGO asset detail (preselects the asset), the only fund-free route to it.
Resource            ../../resources/common.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Tags           send    guardrail


*** Test Cases ***
Insufficient Balance Is Blocked
    [Documentation]    Entering more than the (zero) balance is refused with an error toast, and the
    ...                flow stays on the amount screen instead of advancing to the recipient/confirm.
    [Tags]    p0
    Open Amount From Native Asset
    Type Amount Digit    1
    Tap Next
    Assert Exceeds Balance Blocked

Discard Exits The In-Progress Send
    [Documentation]    After entering an amount, closing the flow prompts to discard; confirming it
    ...                backs the send out cleanly — the amount screen is gone and the originating
    ...                screen is back. (The fund-free route enters Send from the asset detail, so
    ...                that is where a discarded send returns to.)
    [Tags]    p0
    Open Amount From Native Asset
    Type Amount Digit    1
    Close Send Flow
    Confirm Discard
    Assert Send Flow Closed

Cancel Discard Keeps Editing
    [Documentation]    Cancelling the discard prompt keeps the in-progress send open on the amount
    ...                screen — the user does not lose their input.
    [Tags]    p0
    Open Amount From Native Asset
    Type Amount Digit    1
    Close Send Flow
    Cancel Discard
