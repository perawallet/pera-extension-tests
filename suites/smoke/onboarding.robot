*** Settings ***
Documentation       Smoke: the built extension loads, and a new wallet reaches Home.
...                 These are the first green tests and the template every suite follows.
Resource            ../../resources/common.resource
Test Setup          Launch Extension
Test Teardown       Close Extension
Test Tags           smoke    onboarding


*** Test Cases ***
Expanded Page Loads The Create-Password Screen
    [Documentation]    Harness proof — the built extension loads and renders its first screen.
    Open Expanded Page
    Wait For Elements State    ${CREATE_PASSWORD_INPUT}    visible    timeout=20s

Create New Wallet Reaches Account Home
    [Documentation]    First-run happy path: new wallet -> terms -> name -> portfolio home.
    Create New Wallet
