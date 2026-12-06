# Cycle 005 — T3 verification

Verified 2026-12-06 06:02 PST from the receipts in tests/cycle-005/receipts/ and the build-ci run log.

| Claim | Issue | Label before | T2 | T3 | Class | Why |
| --- | --- | --- | --- | --- | --- | --- |
| C-001-04 | #5 | tested-pass | FAIL (1) | OVERTURNED fail → claim stays tested-pass; the test needs a fix | TEST-BUG (scope drift) | The claim names three workflows. actionlint on exactly those three exits 0 and every script passes bash -n (C-001-04-narrowing.log). validate.sh lints all .github/workflows/*.yml, and three workflows added at 05:5x (heartbeat.yml SC2034, label-to-backlog.yml SC2155 x4, wake-research-cycle.yml SC2034) add shellcheck warnings. These are style warnings, not breakage, but they are real and still fail actionlint. Not flaky: reproducible, same 6 lines on the box and on Actions. |
| C-001-11 | #12 | tested-pass | PASS | CONFIRMED pass | ENV (Actions only) | box prints owner=HeadHonchoXL. On the runner build-ci has no gh login (exit 4), and the claim is about the box. |
| C-002-06 | #25 | tested-pass | PASS | CONFIRMED pass | ENV (Actions only) | box shows "success 47657936575". The runner has no token for gh run list, so exit 1 there. |
| C-001-16 | #17 | agent-test | HOLD | HOLD | - | needs days of run counts |
| C-001-17 | #18 | agent-test | HOLD | HOLD | - | needs signed-in cursor.com; Plan is Premium |
| C-002-13 | #33 | agent-test | HOLD | HOLD | - | same as above |
| C-002-14 | #35 | agent-test | PARTIAL | HOLD (partial unchanged) | - | no channel tool in this run |
| C-002-15 | #37 | agent-test | HOLD | HOLD | - | recheck on/after 2026-12-13 |
| C-004-17..22 | #60–#65 | agent-test | HOLD/PARTIAL | HOLD (#62 partial) | - | see receipts |

Checked verdicts: 3 build claims + 11 agent-test (HOLD). Totals: 2 confirmed, 1 overturned (a test fail, not a claim fail), 0 passes on missing evidence.
Changed vs label before the cycle: none of the issue labels change. The only change is C-001-04's check result: it passed in the earlier build-ci runs (e.g. the 05:50 run, only C-001-11 and C-002-06 failed) and fails now because the lint scope grew, not because the claim became false.
T3 did not edit any test or workflow; fixes go back as questions (see T4).

## Addendum: build-ci 47658234527 (sha 93456ee, the Cycle 005 commit) woke Group B with result=fail
Same three fails as above (C-001-04 exit 1, C-001-11 exit 4, C-002-06 exit 1; pass=38 fail=3 skipped=13). Box recheck: C-001-04 FAIL (same validate.sh scope drift), C-001-11 PASS, C-002-06 PASS (run 47658280655). Receipt: tests/cycle-005/receipts/build-ci-47658234527-recheck.log. No verdict or label changes; T4 questions 1-2 still cover it.

## Addendum: build-ci 47658335617 (sha d97277e, the Cycle 004 C-004-17 addendum commit) woke Group B with result=fail
Same three fails (C-001-04 exit 1, C-001-11 exit 4, C-002-06 exit 1; pass=38 fail=3 skipped=13). Box recheck: C-001-04 FAIL (same validate.sh scope drift), C-001-11 PASS, C-002-06 PASS. Receipt: tests/cycle-005/receipts/build-ci-47658335617-recheck.log. All 54 open claim issues already carry a T3 comment. No verdict or label changes; T4 questions 1-2 still cover it.


## Addendum: build-ci 47658424962 (sha f02e513) woke Group B with result=fail
Five Actions fails: C-001-04, C-001-11, C-002-06, C-002-11, C-004-15. Box recheck: all five PASS at HEAD 1132e4e. C-001-04's lint scope drift is fixed (actionlint 0 problems). C-002-11 and C-004-15 are new Actions-only fails from unauthenticated api.github.com calls (passed two minutes earlier in 47658234527): FLAKY/ENV. No verdict or label changes. Receipt: tests/cycle-005/receipts/build-ci-47658424962-recheck.md


## Addendum: build-ci 47658405365 (sha f3ed73f) woke Group B with result=fail
Same five Actions fails as 47658424962 (C-001-04, C-001-11, C-002-06, C-002-11, C-004-15). Box recheck: all five PASS at HEAD ca72879 (C-001-04 failed once on a transient duplicate "issues" key in github-status.yml, gone at ca72879). All open claim issues already carry a T3 comment. No verdict or label changes. Receipt: tests/cycle-005/receipts/build-ci-47658405365-recheck.md

## Group B pass on cycle-005 claims (2026-12-06 06:10 PST)
| Claim | Issue | Label before | T2 | T3 | Why |
| --- | --- | --- | --- | --- | --- |
| C-005-01 | #72 | tested-pass | PASS (box) + tested-pass (Actions 47658963638) | CONFIRMED | Receipt shows every required phrase/check found; tests/cycle-005/receipts/group-b/issue-72-C-005-01-box.log |
| C-005-02 | #73 | tested-pass | PASS (box) + tested-pass (Actions 47658969525) | CONFIRMED | Receipt shows every required phrase/check found; tests/cycle-005/receipts/group-b/issue-73-C-005-02-box.log |
| C-005-03 | #74 | tested-pass | PASS (box) + tested-pass (Actions 47658975424) | CONFIRMED | Receipt shows every required phrase/check found; tests/cycle-005/receipts/group-b/issue-74-C-005-03-box.log |
| C-005-04 | #75 | tested-pass | PASS (box) + tested-pass (Actions 47658981100) | CONFIRMED | Receipt shows every required phrase/check found; tests/cycle-005/receipts/group-b/issue-75-C-005-04-box.log |
| C-005-05 | #76 | tested-pass | PASS (box) + tested-pass (Actions 47658985969) | CONFIRMED | Receipt shows every required phrase/check found; tests/cycle-005/receipts/group-b/issue-76-C-005-05-box.log |
| C-005-06 | #77 | tested-pass | PASS (box) + tested-pass (Actions 47658991514) | CONFIRMED | Receipt shows every required phrase/check found; tests/cycle-005/receipts/group-b/issue-77-C-005-06-box.log |
| C-005-07 | #78 | tested-pass | PASS (box) + tested-pass (Actions 47658997461) | CONFIRMED | Receipt shows every required phrase/check found; tests/cycle-005/receipts/group-b/issue-78-C-005-07-box.log |
| C-005-08 | #79 | tested-pass | PASS (box) + tested-pass (Actions 47659002564) | CONFIRMED | Receipt shows every required phrase/check found; tests/cycle-005/receipts/group-b/issue-79-C-005-08-box.log |
| C-005-09 | #80 | tested-pass | PASS (box) + tested-pass (Actions 47659009242) | CONFIRMED | Receipt shows every required phrase/check found; tests/cycle-005/receipts/group-b/issue-80-C-005-09-box.log |
| C-005-01 (dup id) | #83 | tested-pass | PASS (box) + tested-pass (Actions 47659052343) | CONFIRMED | Receipt shows every required phrase/check found; tests/cycle-005/receipts/group-b/issue-83-C-005-01-box.log |
| C-005-02 (dup id) | #84 | tested-pass | PASS (box) + tested-pass (Actions 47659058269) | CONFIRMED | Receipt shows every required phrase/check found; tests/cycle-005/receipts/group-b/issue-84-C-005-02-box.log |
| C-005-10 | #81 | agent-test | HOLD | HOLD | test-dispatch.yml curl has no status check/retry; the fix isn't built (issue-81 receipt). |
| C-005-11 | #82 | agent-test | HOLD | HOLD | no agent-sdk on box; app install on repo unproven (issue-82 receipt). |

Totals: 11 confirmed, 0 overturned, 2 HOLD. No label changes. Note: #83 and #84 reuse the IDs C-005-01 and C-005-02 (already #72 and #73) with different claims.

## Second claim set #85–#91 (woken by test-dispatch #86, 2026-12-06 06:1x PST)
| Claim | Issue | Label before | T2 | T3 | Why |
| --- | --- | --- | --- | --- | --- |
| C-005-03 (dup id) | #85 | tested-pass | PASS (box) + Actions 47659063413 | CONFIRMED | connect-first and cursorAccount sentences found; no 'Premium' on the page |
| C-005-04 (dup id) | #86 | tested-pass | PASS (box) + Actions 47659069440 | CONFIRMED | coalesce sentence, 3_000 and the full hook list (onIssue, onWorkflowRun) found. The "routine list doesn't have them" half rests on #87's receipt: the routine GitHub row has only issue-assigned and CI passes/fails |
| C-005-05 (dup id) | #87 | tested-pass | PASS (box) + Actions 47659075608 | CONFIRMED | GitHub row has 'an issue is assigned' and 'CI passes or fails'; no label/issue-comment event |
| C-005-06 (dup id) | #88 | tested-pass | PASS (box) + Actions 47659081425 | CONFIRMED | 1.4.0 line found; no 10% text on 3 pages (absence only shows the docs don't say it) |
| C-005-07 (dup id) | #89 | tested-pass | PASS (box) + Actions 47659087669 | CONFIRMED | all three phrases found |
| C-005-08 (dup id) | #90 | tested-pass | PASS (box) + Actions 47659092250 | CONFIRMED | test doesn't check '502'; T3 grep of the raw README line 34 shows "`502` on forward failure" (issue-90-C-005-08-502-check.log) |
| C-005-09 (dup id) | #91 | agent-test | HOLD | HOLD | no batch webhook POST has been sent; no run count available |

Totals: 6 confirmed, 0 overturned, 1 HOLD. No label changes. #85–#91 reuse IDs C-005-03..09 (already #74–#80).

## Run 3: issues #92-#96 (woken by test-dispatch webhook for #89, 2026-12-06 06:15 PST)
| Claim | Issue | Label before | T2 | T3 | Why |
| --- | --- | --- | --- | --- | --- |
| C-005-10 | #92 | tested-fail | FAIL box + Actions 47659107130 | CONFIRMED (fail) | test-dispatch.yml still has a bare curl -sS (line 65), no http_code, no exit on non-200; test checks the right file |
| C-005-12 | #94 | agent-test | FAIL (agent) | CONFIRMED (fail), label -> tested-fail + needs-research | Receipt lists the run's full message-capable toolset; no post-to-group-chat tool; the run's delivery rule refuses sends to any channel |
| C-005-13 | #95 | tested-pass | PASS box + Actions 47659125274 | CONFIRMED | docs sentence found; both box (user token) and Actions (integration token) got HTTP 403 |
| C-005-14 | #96 | tested-pass | PASS box + Actions 47659130793 | CONFIRMED | full Included/Not included table text in order, 'stay on GitHub' sentence and app requirement found |
| C-005-11 | #93 | agent-test | HOLD | HOLD | Bot not available to a routine run; no receipt of it running |
Totals: 4 confirmed, 0 overturned, 1 HOLD. Label change: #94 agent-test -> tested-fail (+needs-research).

## Run woken by #84 (Actions 47659058269), ~06:16 PST
| Claim | Issue | Label before | Evidence | T3 | Why |
| --- | --- | --- | --- | --- | --- |
| C-005-02 (dup id) | #84 | tested-pass | Actions 47659058269 (success, head b9e6c1d) + box re-run | CONFIRMED (unchanged) | Run log shows the four full doc sentences (200 = run started; other = no run; 300/200 hourly limits; over-limit fails, not retried, resend) and RESULT: PASS, then the label swap. Not a nav-link match. |
Independent box re-runs of #85–#90, #92, #95, #96 give the same exit codes as the runs 2/3 verdicts already posted (8 PASS, #92 FAIL), so no verdict changes. #91, #93, #94 left to runs 2/3 receipts (#94 tested-fail per run3 receipt). Every open claim issue now has a T3 comment from a parallel run; no duplicate T3 comments were posted except the #84 re-check this run was woken for.
Totals this run: 1 confirmed, 0 overturned, 0 HOLD, no label changes.

## Run woken by test-dispatch webhook for #106 (Actions 47659569430), 2026-12-06 ~06:15 PST
| Claim | Issue | Label before | Evidence | T3 | Why |
| --- | --- | --- | --- | --- | --- |
| C-005-24 | #106 | tested-pass | Actions 47659569430 (success, head a3a21bd) + box re-run tests/cycle-005/receipts/run-wh106/issue-106-C-005-24.log | CONFIRMED | Box and Actions both print the full sentence "When you write in a group chat, the Bots answer there." from the official page; T3's extra read of the same page (in the receipt) also finds "In the To: field, add two to six Bots." and "Bots can post into the group and pass work among themselves." (last updated November 24, 2026). Not a nav-link match. The "community post says going away" half is context only; the claim does not say whether a group chat can be created today (that stays with C-002-14 #35). |
Totals this run: 1 confirmed, 0 overturned, 0 HOLD, no label changes. #97-#105, #107, #108 are being worked by the parallel run woken by #108 (receipts in tests/cycle-005/receipts/run-wh108/), so this run did not post T3 on them.

## Run 4: issues #97-#108 + #17/#18 (woken by test-dispatch #87, 2026-12-06 06:16 PST)
| Claim | Issue | Label before | T2 | T3 | Why |
| --- | --- | --- | --- | --- | --- |
| C-005-15 | #97 | tested-pass | PASS box + Actions 47659136651 | CONFIRMED | all three GitHub doc sentences found verbatim |
| C-005-16 | #98 | tested-pass | PASS box + Actions 47659141515 | CONFIRMED (doc half), + needs-research | Claude and Gemini lines found. The "routine list does not offer it" half isn't tested; #87's receipt shows the routine row has "a comment is posted" (PR clause, needs one PR or selected users), so only an issue-comment mention is clearly missing |
| C-005-17 | #99 | tested-pass | PASS box + Actions 47659529112 | CONFIRMED | Automations sentence found; routine-triggers page has no label wording |
| C-005-18 | #100 | tested-pass | PASS box + Actions 47659534581 | CONFIRMED | exact changelog sentence |
| C-005-19 | #101 | tested-pass | PASS box + Actions 47659541711 | CONFIRMED | exact sentence |
| C-005-20 | #102 | tested-pass | PASS box + Actions 47659546837 | CONFIRMED | heading and installation-token-only line found; the second grep fails the test if missing, so it is checked; matches #95's 403 |
| C-005-21 | #103 | tested-pass | PASS box + Actions 47659551583 | CONFIRMED | doc sentence found; build-ci.yml has no GH_TOKEN at HEAD |
| C-005-22 | #104 | tested-pass | PASS box + Actions 47659558380 | CONFIRMED | 10-property sentence found ("one array" is a design consequence, not a doc claim) |
| C-005-23 | #105 | tested-pass | PASS box + Actions 47659564067 | CONFIRMED | optional JSON body sentence and body/headers field found |
| C-005-24 | #106 | tested-pass | PASS box + Actions 47659569430 | CONFIRMED | test checks one sentence; T3 grep shows "add two to six Bots" too (issue-106-two-to-six-check.log). Creating a group chat today stays untested |
| C-005-26 | #108 | tested-pass | PASS box + Actions 47659580983 | CONFIRMED | exact 1.7.0 sentence |
| C-005-25 | #107 | agent-test | HOLD | HOLD, + needs-research | needs a second account; repo has no Bot bootstrap file (bootstrap.sh only sets up GitHub) |
| C-001-16 | #17 | agent-test | HOLD | HOLD | week of counts not in yet; day-1 counts show per-issue webhooks outnumber timer runs |
| C-001-17 | #18 | agent-test | HOLD | HOLD (BLOCKED) | no cloud agents on the account, no Cursor App activity; Automation can't be created from a run |
Totals: 11 confirmed, 0 overturned, 3 HOLD. Label changes: needs-research added to #98 and #107. No pass/fail label changed.
## Run wh108: issues #97-#108 (woken by test-dispatch webhook for #108, Actions 47659580983, 2026-12-06 06:16 PST)
| Claim | Issue | Label before | T2 | T3 | Why |
| --- | --- | --- | --- | --- | --- |
| C-005-15 | #97 | tested-pass | PASS box + Actions 47659136651 | CONFIRMED | all three GitHub docs sentences found (GITHUB_TOKEN exception, 10 properties, default branch) |
| C-005-16 | #98 | tested-pass | PASS box + Actions 47659141515 | CONFIRMED | Claude mention sentence and Gemini @gemini-cli /triage line found; the 'routine list doesn't offer it' half rests on #87/#99 receipts |
| C-005-17 | #99 | tested-pass | PASS box + Actions 47659529112 | CONFIRMED | exact 'Issue label changed' sentence on Automations page; no label wording on routine-triggers page |
| C-005-18 | #100 | tested-pass | PASS box + Actions 47659534581 | CONFIRMED | exact sidebar sentence found (it sits in the 1.6.0 entry) |
| C-005-19 | #101 | tested-pass | PASS box + Actions 47659541711 | CONFIRMED | exact one-account-or-team sentence found |
| C-005-20 | #102 | tested-pass | PASS box + Actions 47659546837 | CONFIRMED | endpoint name found; T3 check shows the token-types line lists only installation access tokens (issue-102-T3-token-check.log) |
| C-005-21 | #103 | tested-pass | PASS box + Actions 47659551583 | CONFIRMED | GH_TOKEN doc sentence found; build-ci.yml has no GH_TOKEN |
| C-005-22 | #104 | tested-pass | PASS box + Actions 47659558380 | CONFIRMED | 10-property sentence found |
| C-005-23 | #105 | tested-pass | PASS box + Actions 47659564067 | CONFIRMED | optional JSON body sentence and 'The request's body and headers' found |
| C-005-24 | #106 | tested-pass | PASS box + Actions 47659569430 | CONFIRMED | answer-in-group sentence found; T3 check shows 'add two to six Bots' (issue-106-T3-count-check.log) |
| C-005-26 | #108 | tested-pass | PASS box + Actions 47659580983 | CONFIRMED | exact sentence found; T3 check shows it inside the Dec 3 1.7.0 entry (issue-108-T3-section-check.log) |
| C-005-25 | #107 | agent-test | not run | HOLD | needs a second Grok Bot account and a Bot bootstrap file; neither exists for a routine run (issue-107 receipt) |

Totals: 11 confirmed, 0 overturned, 1 HOLD. No verdict label changes. Extra T3 checks: tests/cycle-005/receipts/run-wh108/T3-notes.md.
