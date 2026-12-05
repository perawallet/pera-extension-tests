*** Settings ***
Documentation       History. The History tab opening + its network/chain filters are covered
...                 fund-free in the Overview suite (Wave E). The transaction list and detail need
...                 real on-chain activity AND a reachable indexer, neither available here, so that
...                 P0 is parked with its blocker and testIDs recorded.
Resource            ../../resources/common.resource
Test Setup          Set Up Fresh Created Wallet
Test Teardown       Close Extension
Test Tags           history


*** Test Cases ***
Transaction List And Detail
    [Documentation]    PARKED — doubly blocked here, and only partly by funds: (1) a fresh wallet has
    ...                no transactions, and (2) the dev dist's indexer is unreachable, so the tab
    ...                shows history_network_unavailable instead of a list. With a funded wallet on a
    ...                reachable network, drive: Open History Tab -> assert transaction rows ->
    ...                history-type-filter narrows them -> tap a row -> the transaction detail screen
    ...                shows the amount/fee/parties with REAL values. Fund-free surface (tab +
    ...                network/chain filters) is already green in the Overview suite (Wave E).
    [Tags]    p0    funded    robot:skip
    No Operation
