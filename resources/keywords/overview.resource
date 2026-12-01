*** Settings ***
Documentation       Account-home keywords: receive, and the Assets / NFTs / History sub-tabs.
Library             Browser
Resource            wallet.resource
Resource            ../locators/overview.resource


*** Keywords ***
Open Receive
    [Documentation]    From Home, open Receive and show the QR code. A multichain wallet first asks
    ...                which network to receive on (its sheet rows have no testIDs on web, so pick
    ...                Algorand by text), then the QR renders.
    Wait For Elements State    ${RECEIVE_BUTTON}    visible    timeout=20s
    Click    ${RECEIVE_BUTTON}
    ${multichain}=    Run Keyword And Return Status
    ...    Wait For Elements State    [data-testid="pw-bottom-sheet-stage"]    visible    timeout=6s
    IF    ${multichain}    Click    [data-testid="pw-bottom-sheet-stage"] >> text=Algorand
    Wait For Elements State    ${RECEIVE_QR_CODE}    visible    timeout=20s

Assert On Assets Tab
    [Documentation]    Home defaults to the Assets overview (native asset always present).
    Wait For Elements State    ${ASSET_NETWORK_FILTER}    visible    timeout=20s

Open History Tab
    Click    ${TAB_HISTORY}
    Wait For Elements State    ${HISTORY_NETWORK_FILTER}    visible    timeout=20s

Open Collectibles Tab
    Click    ${TAB_NFTS}
    Wait For Elements State    ${NFT_NETWORK_FILTER}    visible    timeout=20s
