*** Settings ***
Documentation       Contacts (address book) form locators. Verified by probing the live form.
...                 (contacts_empty_add_button, contacts_list_screen live in locators/navigation.resource.)


*** Variables ***
${CONTACT_NAME_INPUT}          [data-testid="contact_name_input"]
${CONTACT_ADDRESS_INPUT}       [data-testid="contact_address_input"]
${ADD_CONTACT_SAVE_BUTTON}     [data-testid="add_contact_button"]
# Persistent header "+" on a populated contacts list.
${CONTACTS_ADD_HEADER_BUTTON}  [data-testid="contacts_add_button"]
