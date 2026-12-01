*** Settings ***
Documentation       Composite entry point — suites import THIS and get the whole keyword vocabulary.
...                 Provides the two end-to-end setups most suites begin from.
Library             OperatingSystem
Resource            extension.resource
Resource            keywords/wallet.resource
Resource            keywords/onboarding.resource
Resource            keywords/navigation.resource
Resource            keywords/accounts.resource
Resource            keywords/overview.resource
Resource            keywords/contacts.resource
Resource            keywords/features.resource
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
    ...               Requires SEND_TESTNET_MNEMONICS in the env (source .test-secrets.env first).
    ${mnemonic}=    Get Environment Variable    SEND_TESTNET_MNEMONICS    ${EMPTY}
    Should Not Be Empty    ${mnemonic}
    ...    SEND_TESTNET_MNEMONICS is not set — `set -a; source ../.test-secrets.env` before funded runs.
    Launch Extension
    Import Wallet With Mnemonic    ${mnemonic}
