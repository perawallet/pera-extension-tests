*** Settings ***
Documentation       Smoke: the popup opens to onboarding on a fresh profile, offering Create and Import.
...                 This is the "first green example" — the template every other suite follows.
...                 Locators are confirmed testIDs from the app source (see resources/locators.resource).
Resource            ../../resources/extension.resource
Resource            ../../resources/locators.resource
Suite Setup         Launch Extension
Suite Teardown      Close Extension
Test Tags           smoke


*** Test Cases ***
Popup Opens To Onboarding On A Fresh Profile
    [Documentation]    A fresh profile shows the onboarding entry point with Create and Import.
    Open Extension Popup
    Wait For Elements State    ${CREATE_WALLET_BUTTON}    visible    timeout=20s
    Wait For Elements State    ${IMPORT_WALLET_BUTTON}    visible    timeout=20s
