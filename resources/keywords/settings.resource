*** Settings ***
Documentation       Settings breadth keywords (Wave M) — drive the theme and currency controls and
...                 assert real state (which radio is selected; the crypto row appearing), not just
...                 that the controls exist.
Library             Browser
Resource            navigation.resource
Resource            ../locators/settings.resource


*** Keywords ***
Open Theme Settings
    Open Settings
    Click    ${SETTINGS_ITEM_THEME}
    Wait For Elements State    ${SETTINGS_THEME_SCREEN}    visible    timeout=20s

Select Theme
    [Documentation]    Click one theme radio (system / light / dark).
    [Arguments]    ${radio}
    Click    ${radio}
    Sleep    0.3s

Assert Only Theme Selected
    [Documentation]    The selected radio shows its dot and the other two do not — proving a single
    ...                exclusive selection, not merely that the radio was tapped.
    [Arguments]    ${dark}    ${light}    ${system}
    ${d}=    Get Element Count    ${THEME_DARK_DOT}
    ${l}=    Get Element Count    ${THEME_LIGHT_DOT}
    ${s}=    Get Element Count    ${THEME_SYSTEM_DOT}
    Should Be True    ${d} == ${dark}      Dark dot count ${d} != ${dark}
    Should Be True    ${l} == ${light}     Light dot count ${l} != ${light}
    Should Be True    ${s} == ${system}    System dot count ${s} != ${system}

Open Currency Settings
    Open Settings
    Click    ${SETTINGS_ITEM_CURRENCY}
    Wait For Elements State    ${SETTINGS_CURRENCY_SCREEN}    visible    timeout=20s

Toggle Secondary Crypto Currency
    Wait For Elements State    ${CURRENCY_SECONDARY_TOGGLE}    visible    timeout=20s
    Click    ${CURRENCY_SECONDARY_TOGGLE}
