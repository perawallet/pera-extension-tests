*** Settings ***
Documentation       Wave E — account home. Receive and the Assets / NFTs / History sub-tabs on a
...                 fresh wallet. Fund-free (no balances needed; the native asset row always shows).
Resource            ../../resources/common.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Tags           overview    fund-free


*** Test Cases ***
Receive Shows The QR Code And Copy Address
    [Documentation]    Receive surfaces the account's QR and a copy-address action.
    Open Receive
    Wait For Elements State    ${RECEIVE_COPY_ADDRESS}    visible    timeout=20s

Assets Tab Shows The Native Asset
    [Documentation]    Home overview lists the native asset even with a zero balance.
    Assert On Assets Tab
    Wait For Elements State    ${ASSET_ROW_NATIVE}    visible    timeout=20s

History Tab Opens
    [Documentation]    The History sub-tab is reachable.
    Open History Tab

Collectibles Tab Opens
    [Documentation]    The NFTs sub-tab is reachable.
    Open Collectibles Tab
