*** Settings ***
Documentation       Wave F — feature entries (PARKED). Swap / Fund / Staking are guarded by an
...                 age-gate declaration sheet whose Yes/No buttons have NO testIDs on web and the
...                 sheet renders blank in automation, so the gate can't be passed reliably.
...                 UNPARK once the app adds a testID to the age-gate accept button (testID-only
...                 change). The keywords (Open Swap Tab / Open Fund Tab / Accept Age Gate If Present)
...                 are written and ready.
Resource            ../../resources/common.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Tags           features    fund-free    robot:skip


*** Test Cases ***
Swap Form Opens After The Age Gate
    [Documentation]    Swap tab -> accept age gate -> the swap form.
    Open Swap Tab

Fund On-Ramp Opens After The Age Gate
    [Documentation]    Fund tab -> accept age gate -> the on-ramp screen.
    Open Fund Tab
