*** Settings ***
Documentation       Composite entry point — suites import THIS and get the whole keyword vocabulary.
...                 Provides the two end-to-end setups most suites begin from.
Library             OperatingSystem
Resource            extension.resource
Resource            keywords/wallet.resource
Resource            keywords/onboarding.resource
Resource            keywords/navigation.resource
Resource            keywords/accounts.resource
Resource            keywords/account_options.resource
Resource            keywords/overview.resource
Resource            keywords/contacts.resource
Resource            keywords/features.resource
Resource            keywords/swap.resource
Resource            keywords/settings.resource
Resource            keywords/vault_security.resource
Resource            keywords/assets.resource
Resource            keywords/send.resource
Resource            ../data/test_data.resource


*** Keywords ***
Set Up Fresh Created Wallet
    [Documentation]    Launch -> create a brand-new wallet -> on Home. No funds, no secret needed.
    Launch Extension
    Create New Wallet

Set Up Imported Funded Wallet
    [Documentation]    Launch -> import the funded testnet sender (KQB4) from the environment.
    ...               SKIPS (not fails) when SEND_TESTNET_MNEMONICS is absent, so the default run stays
    ...               green; source .test-secrets.env to enable the funded flow.
    ${mnemonic}=    Get Environment Variable    SEND_TESTNET_MNEMONICS    ${EMPTY}
    IF    '${mnemonic}' == '${EMPTY}'
        Skip    SEND_TESTNET_MNEMONICS not set — funded flow skipped. `set -a; source ../.test-secrets.env` to enable.
    END
    Launch Extension
    Import Wallet With Mnemonic    ${mnemonic}
