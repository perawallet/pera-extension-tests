*** Settings ***
Documentation       Assets keywords (add asset, manage assets) — reached from the Home quick actions.
Library             Browser
Resource            wallet.resource
Resource            ../locators/assets.resource


*** Keywords ***
Open Add Asset
    [Documentation]    Home -> Add asset -> the asset-search screen.
    Wait For Elements State    ${ADD_ASSET_BUTTON}    visible    timeout=20s
    Click    ${ADD_ASSET_BUTTON}
    Wait For Elements State    ${ADD_ASSET_NETWORK_FILTER}    visible    timeout=20s

Open Manage Assets
    [Documentation]    Home -> Manage assets -> the manage screen (sort/hide/remove).
    Wait For Elements State    ${MANAGE_ASSETS_BUTTON}    visible    timeout=20s
    Click    ${MANAGE_ASSETS_BUTTON}
    Wait For Elements State    ${MANAGE_ASSETS_SORT}    visible    timeout=20s

Open Native Asset Detail
    [Documentation]    Home -> tap the ALGO (native) row -> the asset detail screen.
    Wait For Elements State    ${ASSET_DETAIL_NATIVE_ROW}    visible    timeout=20s
    Click    ${ASSET_DETAIL_NATIVE_ROW}
    Wait For Elements State    ${ASSET_DETAIL_SCREEN}    visible    timeout=20s
