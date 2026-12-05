*** Settings ***
Documentation       Contacts (address book) form locators. Verified by probing the live form.
...                 (contacts_empty_add_button, contacts_list_screen live in locators/navigation.resource.)


*** Variables ***
${CONTACT_NAME_INPUT}          [data-testid="contact_name_input"]
${CONTACT_ADDRESS_INPUT}       [data-testid="contact_address_input"]
${ADD_CONTACT_SAVE_BUTTON}     [data-testid="add_contact_button"]
# Persistent header "+" on a populated contacts list.
${CONTACTS_ADD_HEADER_BUTTON}  [data-testid="contacts_add_button"]
${CONTACTS_SEARCH_INPUT}       [data-testid="contacts_search_input"]

# --- View / edit / delete a contact ---
# The row itself is contact_row_<ADDR>; append the address in the keyword.
${CONTACT_ROW_PREFIX}          contact_row_
${VIEW_CONTACT_SCREEN}         [data-testid="view_contact_screen"]
${VIEW_CONTACT_EDIT_BUTTON}    [data-testid="view_contact_edit_button"]
${VIEW_CONTACT_SHARE_BUTTON}   [data-testid="view_contact_share_button"]
${EDIT_CONTACT_DONE_BUTTON}    [data-testid="edit_contact_done_button"]
${EDIT_CONTACT_DELETE_BUTTON}  [data-testid="edit_contact_delete_button"]
${CONTACT_DELETE_CONFIRM}      [data-testid="contact_delete_confirm_button"]
${CONTACT_DELETE_CANCEL}       [data-testid="contact_delete_cancel_button"]
