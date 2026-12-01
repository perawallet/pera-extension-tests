*** Settings ***
Documentation       Wave F — feature entries. Swap and Fund (on-ramp) are reachable after passing
...                 the age gate. Fund-free (no quote / no purchase).
Resource            ../../resources/common.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Tags           features    fund-free


*** Test Cases ***
Swap Form Opens After The Age Gate
    [Documentation]    Swap tab -> accept age gate -> the swap form loads.
    Open Swap Tab

Fund On-Ramp Opens After The Age Gate
    [Documentation]    Fund tab -> accept age gate -> the on-ramp screen loads.
    Open Fund Tab
