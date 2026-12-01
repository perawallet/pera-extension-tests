*** Settings ***
Documentation       Extension-launch harness — the one hard thing, written once. Hides the
...                 Browser-library/Playwright plumbing so suites use plain keywords on top
...                 (the role the mobile common.resource plays for Appium).
...                 Onboarding and import render in expanded.html; the toolbar surface is popup.html.
Library             Browser    timeout=20s    auto_closing_level=SUITE


*** Variables ***
${EXT_DIST}         ${EMPTY}
# Absolute path to the BUILT extension (apps/browser/dist). Set: --variable EXT_DIST:...

${EXTENSION_ID}     ${EMPTY}
# Pinned via a `key` in the e2e build's manifest -> deterministic chrome-extension://<id>.
# (Browser library cannot cleanly read the service-worker URL the TS suite uses, so we pin.)
# Set: --variable EXTENSION_ID:...

${HEADLESS}         ${TRUE}
# HEADLESS by default — and it MUST stay True on macOS. Headed Chromium SIGBUS-crashes in
# macOS 26's ImageIO decoding the extension's toolbar icon at launch; headless has no native
# toolbar, so it never hits that path (and still loads the extension fully). CI (Linux) is
# headless anyway. Override with --variable HEADLESS:False only to watch, on a non-macOS-26 box.
# Do NOT add a --headless flag to args; it conflicts with this control.

${CHROMIUM_PATH}    ${EMPTY}
# macOS fix: Browser library's bundled Chromium (v141) SIGBUS-crashes decoding the extension
# icon under macOS 26 (an ImageIO bug). Point this at a newer Chrome-for-Testing to fix it, e.g.
# ~/Library/Caches/ms-playwright/chromium-1228/chrome-mac-arm64/Google Chrome for Testing.app/Contents/MacOS/Google Chrome for Testing
# Leave empty on CI/Linux (the bundled Chromium is fine there).


*** Keywords ***
Launch Extension
    [Documentation]    Fresh persistent context with the built extension loaded.
    Should Not Be Empty    ${EXT_DIST}
    ...    EXT_DIST must point at a built extension dist/ (see README).
    Should Not Be Empty    ${EXTENSION_ID}
    ...    EXTENSION_ID must be set — pin it via a manifest key in the e2e build (see README).
    @{args}=    Create List
    ...    --disable-extensions-except=${EXT_DIST}
    ...    --load-extension=${EXT_DIST}
    IF    '${CHROMIUM_PATH}' != '${EMPTY}'
        New Persistent Context    userDataDir=${EMPTY}    browser=chromium    headless=${HEADLESS}
        ...    executablePath=${CHROMIUM_PATH}    args=@{args}
    ELSE
        New Persistent Context    userDataDir=${EMPTY}    browser=chromium    headless=${HEADLESS}    args=@{args}
    END

Open Expanded Page
    [Documentation]    Onboarding and import run in the expanded tab.
    New Page    chrome-extension://${EXTENSION_ID}/expanded.html
    Wait For Load State    domcontentloaded

Open Popup Page
    [Documentation]    The toolbar popup surface.
    New Page    chrome-extension://${EXTENSION_ID}/popup.html
    Wait For Load State    domcontentloaded

Close Extension
    Close Browser    ALL
