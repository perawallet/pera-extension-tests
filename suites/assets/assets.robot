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
