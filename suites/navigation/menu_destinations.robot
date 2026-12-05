*** Settings ***
Documentation       Wave Q — Menu destinations & entry points. Completes the fund-free navigation
...                 surface: Staking is reachable (past its age gate), and the paste-a-link entry
...                 (WalletConnect / deeplink) validates its input. Fund-free on a fresh created wallet.
Resource            ../../resources/common.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Tags           navigation    fund-free


*** Variables ***
${MENU_STAKING_BUTTON}          [data-testid="menu_staking_button"]
${STAKING_SCREEN}               [data-testid="staking-screen"]
${PASTE_LINK_BUTTON}            [data-testid="account_screen_paste_link_button"]
${PASTE_LINK_INPUT}             [data-testid="paste-link-input"]
${PASTE_LINK_SUBMIT}            [data-testid="paste-link-submit"]
${PASTE_LINK_ERROR}             [data-testid="paste-link-error"]


*** Test Cases ***
Staking Is Reachable From The Menu
    [Documentation]    Menu -> Staking, accepting the age-declaration gate, lands on the staking
    ...                screen. (Its project list needs a backend the dev dist can't reach, so the
    ...                screen may show its error/retry state — the reach itself is what's asserted.)
    [Tags]    p1
    Open Menu Tab
    Click    ${MENU_STAKING_BUTTON}
    Accept Age Gate If Present
    Wait For Elements State    ${STAKING_SCREEN}    visible    timeout=20s

Paste-Link Rejects An Invalid Link
    [Documentation]    Real-value guard: the paste-a-link entry (WalletConnect / deeplink) rejects a
    ...                non-link and keeps you on the input rather than navigating anywhere.
    [Tags]    p1
    Wait For Elements State    ${PASTE_LINK_BUTTON}    visible    timeout=20s
    Click    ${PASTE_LINK_BUTTON}
    Wait For Elements State    ${PASTE_LINK_INPUT}    visible    timeout=20s
    Fill Text    ${PASTE_LINK_INPUT}    not-a-valid-wc-uri
    Click    ${PASTE_LINK_SUBMIT}
    Wait For Elements State    ${PASTE_LINK_ERROR}    visible    timeout=20s
    Wait For Elements State    ${PASTE_LINK_INPUT}    visible    timeout=5s
