*** Settings ***
Documentation       Settings breadth locators (Wave M) — theme selection and currency options.
...                 (The top-level settings rows + sub-screen roots are asserted data-driven in
...                 suites/settings/settings.robot; these are the controls inside two of them.)
...                 Verified against the app's own settings-theme / settings-currency specs.


*** Variables ***
# --- Settings rows + sub-screen roots used by the breadth keywords ---
${SETTINGS_ITEM_THEME}         [data-testid="settings_item_theme"]
${SETTINGS_THEME_SCREEN}       [data-testid="settings_theme_screen"]
${SETTINGS_ITEM_CURRENCY}      [data-testid="settings_item_currency"]
${SETTINGS_CURRENCY_SCREEN}    [data-testid="settings_currency_overview_screen"]

# --- Theme. The SELECTED radio is the one whose "-radio" circle has a child (the dot). ---
${THEME_SYSTEM_RADIO}          [data-testid="settings_theme_system_radio"]
${THEME_LIGHT_RADIO}           [data-testid="settings_theme_light_radio"]
${THEME_DARK_RADIO}            [data-testid="settings_theme_dark_radio"]
${THEME_SYSTEM_DOT}            [data-testid="settings_theme_system_radio-radio"] > *
${THEME_LIGHT_DOT}             [data-testid="settings_theme_light_radio-radio"] > *
${THEME_DARK_DOT}              [data-testid="settings_theme_dark_radio-radio"] > *

# --- Currency overview ---
${CURRENCY_MAIN_ITEM}          [data-testid="settings_currency_main_item"]
${CURRENCY_SECONDARY_TOGGLE}   [data-testid="settings_currency_secondary_crypto_toggle"]
${CURRENCY_CRYPTO_ITEM}        [data-testid="settings_currency_crypto_item"]
