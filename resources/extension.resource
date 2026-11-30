*** Settings ***
Documentation       Extension-launch harness. Hides the Browser-library/Playwright plumbing so
...                 suite authors write plain keywords on top (the same role the mobile
...                 common.resource plays for Appium).
Library             Browser    timeout=20s    auto_closing_level=SUITE


*** Variables ***
${EXT_DIST}         ${EMPTY}
# Absolute path to the BUILT extension (apps/browser/dist). Set with --variable EXT_DIST:...

${EXTENSION_ID}     ${EMPTY}
# Pinned via a manifest key in the e2e build (preferred), or resolved at launch.
# Set with --variable EXTENSION_ID:...

${HEADLESS}         ${FALSE}
# MV3 extensions do not load under OLD headless. Headed locally; CI uses --headless=new (see args).


*** Keywords ***
Launch Extension
    [Documentation]    Loads the built extension into a fresh persistent context.
    ...                A fresh context per suite keeps chrome.storage state isolated.
    Should Not Be Empty    ${EXT_DIST}
    ...    EXT_DIST must point at a built extension dist/ — see README ("The extension build").
    @{args}=    Create List
    ...    --disable-extensions-except=${EXT_DIST}
    ...    --load-extension=${EXT_DIST}
    ...    --headless=new
    New Persistent Context    userDataDir=${EMPTY}    browser=chromium    headless=${HEADLESS}    args=@{args}
    # TODO(finalize on first real dist): if EXTENSION_ID is not pinned, resolve it from the
    # service-worker target here. Pinning via a manifest key in the e2e build is the robust path.

Open Extension Popup
    [Documentation]    Opens the toolbar popup surface (popup.html) as a page.
    Should Not Be Empty    ${EXTENSION_ID}
    ...    EXTENSION_ID is unset — pin it via a manifest key or resolve at launch (see README).
    New Page    chrome-extension://${EXTENSION_ID}/popup.html
    Wait For Load State    domcontentloaded

Reset Extension State
    [Documentation]    Closes the context so the next suite relaunches on a clean profile.
    Close Context    ALL

Close Extension
    Close Browser    ALL
