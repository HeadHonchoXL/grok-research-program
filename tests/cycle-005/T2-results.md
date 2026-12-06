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

## Second claim set #85–#91 (2026-12-06 06:10 PST)
#85–#90 ran on the box with scripts/run-claim.sh from each issue body: 6 ran, 6 PASS (exit 0). Actions runs (test-dispatch): 47659063413, 47659069440, 47659075608, 47659081425, 47659087669, 47659092250, all tested-pass. #91 agent test: HOLD (receipts/group-b/issue-91-C-005-09-agent.md).

## Run 3: issues #92-#96 (woken by test-dispatch webhook for #89, 2026-12-06 06:15 PST)
Box: bash tests/cycle-005/run3.sh 83 84 85 86 87 88 89 90 92 95 96 (all logs in receipts/run3/; 83-90 duplicate the second pass and are kept as extra receipts).
- #92 C-005-10: FAIL exit 1 (status check: NO, fails the step: NO). Actions: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659107130 tested-fail.
- #95 C-005-13: PASS (docs sentence; box gh api user/installations -> HTTP 403 "You must authenticate with an access token authorized to a GitHub App"). Actions 47659125274 PASS (403 "Resource not accessible by integration").
- #96 C-005-14: PASS box; Actions 47659130793 PASS.
- #94 C-005-12 (agent): FAIL. The routine run's tools can create/edit a group chat but not post into one. receipts/run3/issue-94-C-005-12-agent.md
- #93 C-005-11 (agent): HOLD. No 'samwise' template (62 searched). receipts/run3/issue-93-C-005-11-agent.md
- #91 C-005-09 (agent): HOLD (also covered by the second pass). receipts/run3/issue-91-C-005-09-agent.md
T2 done: 6 ran, 2 pass, 2 fail, 2 hold.

## Run woken by #84 (Actions 47659058269) — box re-runs, 2026-12-06 06:14 PST
| Claim | Verdict | Exit | Receipt |
| --- | --- | --- | --- |
| issue-84-C-005-02-box | PASS | 0 | tests/cycle-005/receipts/run-47659058269/issue-84-C-005-02-box.log |
| issue-85-C-005-03-box | PASS | 0 | tests/cycle-005/receipts/run-47659058269/issue-85-C-005-03-box.log |
| issue-86-C-005-04-box | PASS | 0 | tests/cycle-005/receipts/run-47659058269/issue-86-C-005-04-box.log |
| issue-87-C-005-05-box | PASS | 0 | tests/cycle-005/receipts/run-47659058269/issue-87-C-005-05-box.log |
| issue-88-C-005-06-box | PASS | 0 | tests/cycle-005/receipts/run-47659058269/issue-88-C-005-06-box.log |
| issue-89-C-005-07-box | PASS | 0 | tests/cycle-005/receipts/run-47659058269/issue-89-C-005-07-box.log |
| issue-90-C-005-08-box | PASS | 0 | tests/cycle-005/receipts/run-47659058269/issue-90-C-005-08-box.log |
| issue-92-C-005-10-box | FAIL | 1 | tests/cycle-005/receipts/run-47659058269/issue-92-C-005-10-box.log |
| issue-95-C-005-13-box | PASS | 0 | tests/cycle-005/receipts/run-47659058269/issue-95-C-005-13-box.log |
| issue-96-C-005-14-box | PASS | 0 | tests/cycle-005/receipts/run-47659058269/issue-96-C-005-14-box.log |
| C-005-02 (#84) Actions | PASS | 0 | tests/cycle-005/receipts/run-47659058269/actions-47659058269-issue-84.log |
No issue carried needs-test at run time (test-dispatch had already swapped every label), so no re-label was needed.

## Run 4: issues #97-#108 + #17/#18 (2026-12-06 06:16 PST, box grok-bot-vm-562412892, clone /workspace/grp-t87)
11 box runs, all RESULT: PASS (tests/cycle-005/receipts/run4/issue-N-*-box.log); all 11 Actions T2 comments also tested-pass. No issue still had needs-test without an Actions result (#102/#103 had already run), so no re-label. Agent tests: #107 C-005-25 HOLD (no second account), #17 C-001-16 HOLD with day-1 counts (82 webhook POSTs in ~5 h vs 12 timer runs/day), #18 C-001-17 HOLD (CloudAgent list: no cloud agents on the account; 0 Cursor App activity on the repo).
## Run wh108: issues #97-#108 (woken by test-dispatch webhook for #108, Actions 47659580983, 2026-12-06 06:16 PST)
11 ran on the box with tests/cycle-005/run-wh108.sh: 11 PASS (exit 0), receipts in tests/cycle-005/receipts/run-wh108/. Actions (test-dispatch), all tested-pass: #97 47659136651, #98 47659141515, #99 47659529112, #100 47659534581, #101 47659541711, #102 47659546837, #103 47659551583, #104 47659558380, #105 47659564067, #106 47659569430, #108 47659580983. #107 agent test: not run (tests/cycle-005/receipts/run-wh108/issue-107-C-005-25-agent.md).
