*** Settings ***
Documentation       Navigation keywords — the reusable "reach X" vocabulary every suite builds on.
...                 Each asserts the destination screen's root testID so a nav break fails loudly.
Library             Browser
Resource            wallet.resource
Resource            ../locators/navigation.resource


*** Keywords ***
Open Menu Tab
    [Documentation]    From anywhere, tap the Menu tab and land on the Menu screen.
    Wait For Elements State    ${TAB_MENU_BUTTON}    visible    timeout=20s
    Click    ${TAB_MENU_BUTTON}
    Wait For Elements State    ${MENU_SCREEN}    visible    timeout=20s

Open Settings
    [Documentation]    Menu -> Settings.
    Open Menu Tab
    Click    ${MENU_SETTINGS_BUTTON}
    Wait For Elements State    ${SETTINGS_SCREEN}    visible    timeout=20s

Open Contacts
    [Documentation]    Menu -> Contacts (address book). On a fresh wallet the list is empty, so the
    ...                empty-state CTA is the reliable marker; a populated list shows ${CONTACTS_LIST_SCREEN}.
    Open Menu Tab
    Click    ${MENU_CONTACTS_BUTTON}
    Wait For Elements State    ${CONTACTS_EMPTY_ADD}    visible    timeout=20s
