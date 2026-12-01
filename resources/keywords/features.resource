*** Settings ***
Documentation       Swap / Fund form keywords (dismiss the first-run intro, reach the form).
Library             Browser
Resource            navigation.resource
Resource            ../locators/features.resource


*** Keywords ***
Open Swap Form
    [Documentation]    Swap tab -> age gate -> dismiss the first-run intro -> the swap form.
    Open Swap Tab
    ${intro}=    Run Keyword And Return Status
    ...    Wait For Elements State    ${SWAP_INTRO_START}    visible    timeout=8s
    IF    ${intro}    Click    ${SWAP_INTRO_START}
    Wait For Elements State    ${SWAP_PAY_INPUT}    visible    timeout=20s

Open Fund Form
    [Documentation]    Fund tab -> age gate -> dismiss the first-run intro -> the on-ramp form.
    Open Fund Tab
    ${intro}=    Run Keyword And Return Status
    ...    Wait For Elements State    ${FUND_INTRO_START}    visible    timeout=8s
    IF    ${intro}    Click    ${FUND_INTRO_START}
    Wait For Elements State    ${FUND_COUNTRY_CHIP}    visible    timeout=20s
