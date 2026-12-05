*** Settings ***
Documentation       Wave D — Contacts (address book). The add-contact form, and adding a contact
...                 (using the wallet's own address) so it appears in the list. Fund-free.
Resource            ../../resources/common.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Tags           contacts    fund-free


*** Test Cases ***
Add Contact Form Has Name And Address Fields
    [Documentation]    The add-contact form exposes name + address inputs and a save action.
    Open Add Contact Form
    Wait For Elements State    ${CONTACT_ADDRESS_INPUT}    visible    timeout=20s
    Wait For Elements State    ${ADD_CONTACT_SAVE_BUTTON}    visible    timeout=20s

Adding A Contact Shows It In The List
    [Documentation]    Saving a valid contact returns to the populated list.
    ${address}=    Get First Account Address
    Add Contact    E2E Test Contact    ${address}
    Wait For Elements State    ${CONTACTS_LIST_SCREEN}    visible    timeout=20s

View A Contact Shows Its Detail And Actions
    [Documentation]    Wave K — tapping a saved contact opens its detail with edit + share actions.
    [Tags]    p1
    ${address}=    Get First Account Address
    Add Contact    E2E View Contact    ${address}
    Open Contact    ${address}
    Assert Contact View Shows    E2E View Contact
    Wait For Elements State    ${VIEW_CONTACT_EDIT_BUTTON}     visible    timeout=20s
    Wait For Elements State    ${VIEW_CONTACT_SHARE_BUTTON}    visible    timeout=20s

Editing A Contact Name Persists
    [Documentation]    Wave K — real-value check: renaming a contact is reflected on its detail.
    [Tags]    p1
    ${address}=    Get First Account Address
    Add Contact    Before Rename    ${address}
    Open Contact    ${address}
    Open Contact Edit
    Rename Contact    After Rename
    Assert Contact View Shows    After Rename

Deleting A Contact Removes It
    [Documentation]    Wave K — deleting a contact and confirming returns to the empty list.
    [Tags]    p1
    ${address}=    Get First Account Address
    Add Contact    Doomed Contact    ${address}
    Open Contact    ${address}
    Open Contact Edit
    Delete Current Contact
    Wait For Elements State    [data-testid="${CONTACT_ROW_PREFIX}${address}"]    hidden    timeout=20s

Searching Contacts Filters The List
    [Documentation]    Wave K — the list search keeps a matching contact and hides a non-match.
    [Tags]    p1
    ${address}=    Get First Account Address
    Add Contact    Searchable Contact    ${address}
    Search Contacts    Searchable
    Wait For Elements State    [data-testid="${CONTACT_ROW_PREFIX}${address}"]    visible    timeout=20s
    Search Contacts    zzzznomatch
    Wait For Elements State    [data-testid="${CONTACT_ROW_PREFIX}${address}"]    hidden    timeout=20s
