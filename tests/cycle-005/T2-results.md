# Cycle 005 — T2 results

Ran at: 2026-12-06 05:59 PT · Where: box (grok-bot-vm-562412892), fresh clone /workspace/grok-research-program-groupb

| Claim | Verdict | Exit | Receipt |
| --- | --- | --- | --- |
| C-001-04 | FAIL | 1 | tests/cycle-005/receipts/C-001-04.log (+ C-001-04-narrowing.log) |
| C-001-11 | PASS | 0 | tests/cycle-005/receipts/C-001-11.log |
| C-002-06 | PASS | 0 | tests/cycle-005/receipts/C-002-06.log |
| agent-test issues (11) | HOLD / PARTIAL | - | tests/cycle-005/receipts/*-agent.md; see results.tsv |

Actions: no issue had needs-test, so no re-label was done and no test-dispatch run was started (re-labeling the three build claims would run them on the Actions runner, where C-001-11 and C-002-06 are known to fail for lack of a gh login, and each label also POSTs the Group B webhook). Actions run read: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657928435 (excerpt: tests/cycle-005/receipts/build-ci-47657928435-excerpt.log).

## Group B pass on cycle-005 claims (2026-12-06 06:10 PST)
11 box runs, all RESULT: PASS (receipts in tests/cycle-005/receipts/group-b/). All 11 Actions T2 comments also tested-pass. #81 C-005-10 HOLD: fix not built (curl has no status check or retry). #82 C-005-11 HOLD: no agent-sdk on box, app install unproven.
