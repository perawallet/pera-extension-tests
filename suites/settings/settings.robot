*** Settings ***
Documentation       Wave B — Settings. Each top-level settings row opens its sub-screen. Fund-free.
...                 Data-driven: one row per settings page, asserting the sub-screen's root testID.
Resource            ../../resources/common.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Template       Settings Page Opens
Test Tags           settings    fund-free


*** Test Cases ***                      ITEM                                  SCREEN
Security Settings Opens                 settings_item_security                vault-security-screen
Notifications Settings Opens            settings_item_notifications           settings_notifications_screen
Connections Settings Opens              settings_item_connections             connections_settings_screen
Currency Settings Opens                 settings_item_currency                settings_currency_overview_screen
Theme Settings Opens                    settings_item_theme                   settings_theme_screen
Advanced Preferences Opens              settings_item_advanced_preferences    settings_advanced_screen


*** Keywords ***
Settings Page Opens
    [Documentation]    From Home, open Settings, tap the given row, assert its sub-screen root.
    [Arguments]    ${item}    ${screen}
    Open Settings
    Click    [data-testid="${item}"]
    Wait For Elements State    [data-testid="${screen}"]    visible    timeout=20s
