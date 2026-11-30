*** Settings ***
Documentation       Test data — NO secrets. The funded mnemonic is read from the environment
...                 variable SEND_TESTNET_MNEMONICS at runtime, never stored here.
...                 Rule: on-chain sends only ever between the two known accounts (KQB4 <-> 46BWX).


*** Variables ***
${PASSWORD}             pera-e2e-password-1

# Sends only ever go between these two known accounts.
${SENDER_LABEL}         KQB4 (funded testnet sender, derived from SEND_TESTNET_MNEMONICS)
${RECIPIENT_LABEL}      46BWX (the only allowed recipient)
${RECIPIENT_ADDRESS}    ${EMPTY}
# ^ 46BWX full 58-char testnet address. Set with --variable RECIPIENT_ADDRESS:... before send tests.

${SEND_AMOUNT}          0.1
