*** Settings ***
Documentation       Smoke: the popup opens to onboarding on a fresh profile.
...                 This is the "first green example" — confirm its locators against the first
...                 real dist, then it is the template every other suite follows.
Resource            ../../resources/extension.resource
Resource            ../../resources/locators.resource
Suite Setup         Launch Extension
Suite Teardown      Close Extension
Test Tags           smoke


*** Test Cases ***
Popup Opens To Onboarding On A Fresh Profile
    [Documentation]    A fresh profile shows the onboarding entry point with Create and Import.
    Open Extension Popup
    Wait For Elements State    ${ONBOARDING_HOME}          visible    timeout=20s
    Get Element States         ${CREATE_WALLET_BUTTON}     contains    visible
    Get Element States         ${IMPORT_WALLET_BUTTON}     contains    visible
