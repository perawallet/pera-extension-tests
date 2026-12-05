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
    Wait For Elements State    ${CONTACTS_LIST_SCREEN}    visible    timeout=20s

Open Contact
    [Documentation]    Open a saved contact's detail (the row id is contact_row_<ADDR>).
    [Arguments]    ${address}
    Click    [data-testid="${CONTACT_ROW_PREFIX}${address}"]
    Wait For Elements State    ${VIEW_CONTACT_SCREEN}    visible    timeout=20s

Open Contact Edit
    [Documentation]    From the contact view, open the edit form (name prefilled).
    Wait For Elements State    ${VIEW_CONTACT_EDIT_BUTTON}    visible    timeout=20s
    Click    ${VIEW_CONTACT_EDIT_BUTTON}
    Wait For Elements State    ${CONTACT_NAME_INPUT}    visible    timeout=20s

Rename Contact
    [Documentation]    Replace the name and save; edit -> done returns to the contact view.
    [Arguments]    ${new_name}
    Fill Text    ${CONTACT_NAME_INPUT}    ${new_name}
    Click    ${EDIT_CONTACT_DONE_BUTTON}
    Wait For Elements State    ${VIEW_CONTACT_SCREEN}    visible    timeout=20s

Assert Contact View Shows
    [Documentation]    Real-value check: the contact view shows this text (e.g. the renamed name).
    [Arguments]    ${text}
    Get Text    ${VIEW_CONTACT_SCREEN}    contains    ${text}

Delete Current Contact
    [Documentation]    From the edit form, delete the contact and confirm.
    Wait For Elements State    ${EDIT_CONTACT_DELETE_BUTTON}    visible    timeout=20s
    Click    ${EDIT_CONTACT_DELETE_BUTTON}
    Wait For Elements State    ${CONTACT_DELETE_CONFIRM}    visible    timeout=15s
    Click    ${CONTACT_DELETE_CONFIRM}

Search Contacts
    [Documentation]    Type into the contacts list search box.
    [Arguments]    ${query}
    Wait For Elements State    ${CONTACTS_SEARCH_INPUT}    visible    timeout=20s
    Fill Text    ${CONTACTS_SEARCH_INPUT}    ${query}
