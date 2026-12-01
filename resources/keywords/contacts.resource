*** Settings ***
Documentation       Contacts keywords (add a contact; read the wallet's own address).
Library             Browser
Resource            navigation.resource
Resource            accounts.resource
Resource            ../locators/contacts.resource


*** Keywords ***
Get First Account Address
    [Documentation]    Read the current account's full address from its switcher-row testID.
    Open Account Switcher
    ${testid}=    Get Attribute    ${ACCOUNT_SWITCHER_ROW}    data-testid
    Click    ${ACCOUNT_MENU_CLOSE_BUTTON}
    ${address}=    Evaluate    "${testid}".replace("account_switcher_row_", "")
    RETURN    ${address}

Open Add Contact Form
    [Documentation]    Contacts -> Add contact (from the empty-state CTA on a fresh wallet).
    Open Contacts
    Click    ${CONTACTS_EMPTY_ADD}
    Wait For Elements State    ${CONTACT_NAME_INPUT}    visible    timeout=20s

Add Contact
    [Documentation]    Fill the add-contact form and save.
    [Arguments]    ${name}    ${address}
    Open Add Contact Form
    Fill Text    ${CONTACT_NAME_INPUT}    ${name}
    Fill Text    ${CONTACT_ADDRESS_INPUT}    ${address}
    Wait For Elements State    ${ADD_CONTACT_SAVE_BUTTON}    enabled    timeout=20s
    Click    ${ADD_CONTACT_SAVE_BUTTON}
