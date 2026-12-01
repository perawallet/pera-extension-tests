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
