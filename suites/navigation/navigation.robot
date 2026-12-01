*** Settings ***
Documentation       Wave A — navigation & shell. From a freshly created wallet on Home, the core
...                 destinations (Menu, Settings, Contacts) are reachable. Fund-free.
Resource            ../../resources/common.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Tags           navigation    fund-free


*** Test Cases ***
Menu Tab Opens The Menu Screen
    [Documentation]    The Menu tab is reachable from Home and lands on the Menu screen.
    Open Menu Tab

Settings Is Reachable From The Menu
    [Documentation]    Menu -> Settings reaches the Settings screen.
    Open Settings

Contacts Is Reachable From The Menu
    [Documentation]    Menu -> Contacts reaches the address-book list.
    Open Contacts
