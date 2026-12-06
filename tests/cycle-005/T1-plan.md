# Cycle 005 — T1 test plan

Planned 2026-12-06 06:00 PST. Trigger: build-ci webhook, sha 88aed7e ("Cycle 004: T1-T4"), result=fail, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657928435 (job success, but "checks result: fail": tests/cycle-003/run.sh pass=38 fail=3 skipped=13).
Cycle 005 has no claims yet (`findings/cycle-005/claims/` empty, R3 not started), so this cycle re-tests the three build-ci failures and re-checks every open `agent-test` issue. No issue carries `needs-test` or `tested-*` without a T3 comment (checked with gh issue list + view --comments).

| Claim | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- |
| C-001-04 (#5) | box | `bash scripts/run-claim.sh findings/cycle-001/claims/C-001-04.md`, then narrow: `actionlint` on only test-dispatch, research-cycle, daily-summary | exit 0. If it fails, receipt shows which file/rule | yes |
| C-001-11 (#12) | box | `bash scripts/run-claim.sh findings/cycle-001/claims/C-001-11.md` | prints repo URL and owner=HeadHonchoXL | yes |
| C-002-06 (#25) | box | `bash scripts/run-claim.sh findings/cycle-002/claims/C-002-06.md` | webhook step present, latest research-cycle run = success | yes |
| C-001-16 (#17), C-001-17 (#18), C-002-13 (#33), C-002-14 (#35), C-002-15 (#37), C-004-17..22 (#60–#65) | Grok Bot app / cursor.com / future date | do what this run can, save a receipt | pass only with a live observation | mostly no: needs Ken's signed-in cursor.com, routine tools, 7 days of data, or 2026-12-07 |

Classification rule for a build-ci failure: REAL (claim false on the box), ENV (passes on the box, fails only on the Actions runner), TEST-BUG (the check no longer matches the claim's words).
Receipt must contain: command, ran_at, host, raw output, RESULT line.

## Group B pass on cycle-005 claims (2026-12-06 06:10 PST, woken by test-dispatch issue #80)
Plan: issues #72-#80, #83, #84 have bash test blocks: rerun each on the box with `gh issue view N --json body -q .body | bash scripts/run-claim.sh -` and compare with the Actions T2 comment; pass = RESULT: PASS and the receipt shows the claim's Pass-means lines. #81 (C-005-10): inspect test-dispatch.yml and the live run log for an HTTP-status check and retry. #82 (C-005-11): check for agent-sdk on the box and proof the Cursor GitHub App is on the repo.

## Second claim set #85–#91 (woken by test-dispatch #86, run 47659069440)
These issues have no claim files in findings/cycle-005/claims (the files hold the #72–#82 set); the plan uses each issue body's `bash test` block and Pass-means line.
| Issue | ID | Where | Command | Pass |
| --- | --- | --- | --- | --- |
| #85–#90 | C-005-03..08 (dup ids) | box + Actions | `gh issue view N --json body --jq .body \| bash scripts/run-claim.sh -` | exit 0 and every Pass-means phrase in the receipt |
| #91 | C-005-09 (dup id) | agent | one webhook POST listing several issues, then count runs | one run, a result per issue — not runnable now (no batch POST exists) |

## Run 3: issues #92-#96 (woken by test-dispatch webhook for #89, 2026-12-06 06:15 PST)
| Claim | Issue | Where | How | Pass means |
| --- | --- | --- | --- | --- |
| C-005-10 | #92 | box + Actions | bash tests/cycle-005/run3.sh 92 (issue body test block) | test-dispatch.yml has http_code check and exits non-zero (expected FAIL until built) |
| C-005-11 | #93 | Grok Bot app | look up samwise Bot; run on repo | names a new check not in scripts/ or tests/ |
| C-005-12 | #94 | this routine run | try to post into a group chat with the run's own tools | message shows in group (pass) or run has no such tool (fail, exact words) |
| C-005-13 | #95 | box + Actions | run3.sh 95 | docs sentence + HTTP 403/401 |
| C-005-14 | #96 | box + Actions | run3.sh 96 | three Origin mirror phrases |
Runnable now: 5 of 5 tried; #93 needs the app.

## Run woken by #84 (test-dispatch Actions 47659058269), ~06:13 PST
Plan: verify #84 from the Actions run log and an independent box re-run of the issue's own `bash test` block (`gh issue view N --json body --jq .body | bash scripts/run-claim.sh -`); pass = all four doc sentences found. Same box re-run for every open claim issue with no T3 comment at start (#85–#90, #92, #95, #96). #91/#93/#94 are agent tests; parallel runs 2 and 3 already own them, so not re-planned.

## Run 4: issues #97-#108 + agent-tests #17/#18 (2026-12-06 06:16 PST, woken by test-dispatch #87, Actions 47659075608)
#87 already had a T3 comment (06:12 PST, run woken by #86) when this run reached it, so it is not re-done. Open claim issues with no T3 comment: #97-#108.
| Claim | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- |
| C-005-15..24, C-005-26 (#97-#106, #108) | box + Actions | `gh issue view N --json body -q .body \| bash scripts/run-claim.sh -`; compare with the Actions T2 comment | RESULT: PASS and the receipt shows every Pass-means string | yes (all 11 already ran on Actions, so no re-label needed) |
| C-005-25 (#107) | second Grok Bot account | bootstrap file -> Bots + paused routines | Bots sidebar and routine list on the 2nd account | no: needs a second account |
| C-001-16 (#17) | usage report + gh run list | count Group B timer runs vs webhook wakes | week of counts far below 1,008 | partly: day-1 data only |
| C-001-17 (#18) | CloudAgent list + repo activity | look for any cloud agent started after a needs-test label | a cloud agent exists, started by an Automation | partly: can observe, can't create the Automation |
## Run wh108: issues #97-#108 (woken by test-dispatch webhook for #108, Actions 47659580983, 2026-12-06 06:16 PST)
| Claim | Issue | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- | --- |
| C-005-15..24, C-005-26 | #97-#106, #108 | box + GitHub Actions | `bash tests/cycle-005/run-wh108.sh <issue>` (issue body's bash test via scripts/run-claim.sh); Actions result from each issue's test-dispatch comment | exit 0 on box and tested-pass on Actions; receipt shows every phrase the issue's Pass means names | yes |
| C-005-25 | #107 | Grok Bot app, second account | one chat message on a second account pointing at a Bot bootstrap file | named Bots and paused routines appear | no: needs a second Grok Bot account and a Bot bootstrap file |
