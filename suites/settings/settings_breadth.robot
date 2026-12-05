*** Settings ***
Documentation       Wave M — Settings breadth. Beyond "the panel opens" (Wave B), these drive the
...                 controls and assert real state: which theme is selected, and the secondary
...                 crypto currency revealing its row. Fund-free.
Resource            ../../resources/common.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Tags           settings    fund-free


*** Test Cases ***
System Theme Is Selected By Default
    [Documentation]    A fresh install defaults to the System theme — only its radio shows the dot.
    [Tags]    p1
    Open Theme Settings
    Assert Only Theme Selected    dark=0    light=0    system=1

Selecting Dark Theme Marks Only Dark
    [Documentation]    Picking Dark selects exactly that radio and clears the others.
    [Tags]    p1
    Open Theme Settings
    Select Theme    ${THEME_DARK_RADIO}
    Assert Only Theme Selected    dark=1    light=0    system=0

Selecting Light Theme Marks Only Light
    [Documentation]    Picking Light selects exactly that radio and clears the others.
    [Tags]    p1
    Open Theme Settings
    Select Theme    ${THEME_LIGHT_RADIO}
    Assert Only Theme Selected    dark=0    light=1    system=0

Enabling Secondary Crypto Currency Reveals Its Row
    [Documentation]    The currency overview hides the crypto row until the secondary-crypto toggle
    ...                is on; enabling it reveals settings_currency_crypto_item.
    [Tags]    p1
    Open Currency Settings
    Get Element Count    ${CURRENCY_CRYPTO_ITEM}    ==    0
    Toggle Secondary Crypto Currency
    Wait For Elements State    ${CURRENCY_CRYPTO_ITEM}    visible    timeout=15s
