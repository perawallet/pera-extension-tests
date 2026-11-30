*** Settings ***
Documentation       Onboarding + import testIDs. Verified against pera-react-native source and
...                 the app's own e2e specs (onboarding.spec.ts, quantum-import.spec.ts).


*** Variables ***
# --- Onboarding entry (after password + passkey skip) ---
${ONBOARDING_CREATE_WALLET}     [data-testid="onboarding_create_wallet_button"]
${ONBOARDING_IMPORT_ACCOUNT}    [data-testid="onboarding_import_account_button"]

# --- Import option path ---
${IMPORT_RECOVER_WALLET}        [data-testid="import_account_options_recover_wallet_button"]
${IMPORT_OPTION_ALGO25}         [data-testid="import_options_algo25_button"]
${IMPORT_OPTION_QUANTUM}        [data-testid="import_options_quantum_button"]
${IMPORT_INFO_RECOVER}          [data-testid="import_info_recover_button"]
${IMPORT_SUBMIT_BUTTON}         [data-testid="import_account_import_button"]

# --- Mnemonic word inputs are indexed: import_account_word_input_0 .. _N-1 ---
${IMPORT_WORD_INPUT_PREFIX}     import_account_word_input_
