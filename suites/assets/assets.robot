*** Settings ***
Documentation       Wave H — Assets. Add-asset search and the manage-assets screen open from Home.
...                 Fund-free (the native asset is always present; no funded assets needed).
Resource            ../../resources/common.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Tags           assets    fund-free


*** Test Cases ***
Add Asset Opens The Asset Search
    [Documentation]    Home -> Add asset -> the asset-search screen with its network filter.
    Open Add Asset

Manage Assets Opens With Sort Hide And Remove
    [Documentation]    Home -> Manage assets -> sort, hide-tokens and remove controls.
    Open Manage Assets
    Wait For Elements State    ${MANAGE_ASSETS_HIDE_TOKENS}    visible    timeout=20s
    Wait For Elements State    ${MANAGE_ASSETS_REMOVE}         visible    timeout=20s

Asset Detail Shows Holdings And Actions
    [Documentation]    Wave L — the native asset detail shows its holdings and the send / receive /
    ...                swap actions. Fund-free (0-balance holdings still render).
    [Tags]    p0
    Open Native Asset Detail
    Wait For Elements State    ${ASSET_DETAIL_HOLDINGS_HEADER}    visible    timeout=20s
    Wait For Elements State    ${ASSET_DETAIL_HOLDINGS_AMOUNT}    visible    timeout=20s
    Wait For Elements State    ${ASSET_DETAIL_SEND}       visible    timeout=20s
    Wait For Elements State    ${ASSET_DETAIL_RECEIVE}    visible    timeout=20s
    Wait For Elements State    ${ASSET_DETAIL_SWAP}       visible    timeout=20s

Asset Detail Remove Needs An Opted-In ASA
    [Documentation]    PARKED — hiding/removing an asset applies only to ASAs, and opting into an ASA
    ...                raises the account's min-balance (a funded, fee-paying transaction). A fresh
    ...                wallet holds only the native ALGO, which cannot be removed. Needs a funded
    ...                wallet with an opted-in ASA; then: Manage assets -> remove the ASA ->
    ...                add_asset_remove_token_sheet -> confirm, or the per-asset hide toggle.
    [Tags]    p1    funded    robot:skip
    No Operation
