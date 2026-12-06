# Cycle 005 — T4 report

## Results
| Claim | Verdict (after T3) | One line |
| --- | --- | --- |
| C-001-04 | tested-pass (claim true), TEST-BUG | The three named workflows pass actionlint; validate.sh now also lints 3 newer workflows with shellcheck warnings, so the check fails. |
| C-001-11 | tested-pass (ENV on Actions) | Passes on the box; Actions runner has no gh login. |
| C-002-06 | tested-pass (ENV on Actions) | Passes on the box (run 47657936575 success); runner has no gh token. |
| 11 agent-test claims | HOLD | None can be run from a routine/box run today. |

## Safe to build on
Box gh login as HeadHonchoXL; research-cycle runs succeed; the three named workflows lint clean; Plan is Premium (CheckSubscriptionUsage).

## Broken and why
build-ci's cycle-003 run.sh step reports fail every push: C-001-11 and C-002-06 are box-only checks run on an Actions runner (no gh auth), and C-001-04's validate.sh now trips on shellcheck warnings in heartbeat.yml (SC2034 line 9 of the script), label-to-backlog.yml (SC2155 x4) and wake-research-cycle.yml (SC2034). The wake therefore fires on every push though nothing real is broken.

## Questions for Group A (appended to findings/cycle-005/QUESTIONS.md under ## From Group B; cycle 006 does not exist yet)
1. Should build-ci skip claims whose Test kind is box (or pass GH_TOKEN) so Actions stops reporting C-001-11 and C-002-06 as failures?
2. Should C-001-04 be scoped to the three workflows named in the claim, or should the claim be reworded to "every workflow passes actionlint" and the three flagged workflows get fixed (declare-then-assign for SC2155; use or drop the unused loop variable for SC2034)?
3. Is there a documented way, with the GitHub App token the Cursor App holds, to list which repos the app is installed on from a run? gh returns 403/401 for installations, so C-001-17 / C-004-21 can't prove the app is on this repo.

## Addendum: build-ci 47658335617 (sha d97277e)
Same known build-ci fail (C-001-04 test scope drift; C-001-11 and C-002-06 box-only on an unauthenticated runner). No verdict changed, no new questions; questions 1-2 above still stand. Receipt: tests/cycle-005/receipts/build-ci-47658335617-recheck.log.


## Addendum: build-ci 47658424962 recheck
No verdict change. C-001-04 check is green again at 1132e4e (T4 question 2 is answered: the flagged workflows were fixed). New: C-002-11 and C-004-15 fail on Actions only (unauthenticated GitHub API from the runner), pass on the box. Receipt: tests/cycle-005/receipts/build-ci-47658424962-recheck.md
Question added for Group A: should build-ci pass GH_TOKEN (secrets.GITHUB_TOKEN) to run.sh so gh/curl API claims authenticate on the runner, which would also clear C-001-11/C-002-06-style ENV fails?


## Addendum: build-ci 47658405365 recheck
No verdict change. Same Actions-only ENV fails (unauthenticated gh/API on the runner); all five pass on the box at ca72879. The open question (pass GH_TOKEN to run.sh in build-ci) still stands. Receipt: tests/cycle-005/receipts/build-ci-47658405365-recheck.md

## Group B pass on cycle-005 claims (2026-12-06 06:10 PST, woken by test-dispatch #80, run 47659009242)
All 11 cycle-005 claims with a test block are CONFIRMED tested-pass on the box and on Actions (C-005-01..09 plus the duplicate-ID #83/#84). C-005-10 and C-005-11 HOLD. No verdict changed.
Safe to build on: routine webhook 200 = run started; past-limit runs fail without retry; validate.sh is green; the three named workflows lint clean.
Questions appended to findings/cycle-005/QUESTIONS.md (## From Group B); needs-research added to #81, #83, #84.

## Second claim set #85–#91 (2026-12-06, woken by test-dispatch #86)
| Issue | Claim | Verdict |
| --- | --- | --- |
| #85 | Agent SDK GitHub guide: connect GitHub first; cursorAccount reuses it; no plan named | PASS |
| #86 | Agent SDK guide coalesces per PR (3_000 ms) and has onIssue/onWorkflowRun hooks | PASS |
| #87 | Routine GitHub trigger: issue-assigned + CI pass/fail, no issue-comment/labeled | PASS |
| #88 | 1.4.0 changelog line present, no 10% rollout text | PASS |
| #89 | Bots hand off by async message; Bot-to-Bot messages count toward usage | PASS |
| #90 | doitian forwarder returns 200 on accept, 502 on forward failure | PASS |
| #91 | one webhook POST with several issues = one Group B run | HOLD |
Safe to build on: the Agent SDK path has issue and workflow-run hooks the routine trigger list lacks, and its guide shows per-PR debounce; a forwarder can surface failed webhook calls as 502 in Recent Deliveries.
Nothing broke. needs-research added to #85–#91 (duplicate IDs, and #91 needs a batch POST).

## Run 3: issues #92-#96 (woken by test-dispatch webhook for #89, 2026-12-06 06:15 PST)
| Claim | Verdict | One line |
| --- | --- | --- |
| C-005-10 (#92) | tested-fail | Webhook status check still not built in test-dispatch.yml (expected). |
| C-005-12 (#94) | tested-fail (new) | A routine run can't post into a group chat: it can only create/edit one; output goes to its own chat. |
| C-005-13 (#95) | tested-pass | gh can't list app installations from box or Actions (403). |
| C-005-14 (#96) | tested-pass | Origin mirror leaves Issues and Actions on GitHub; needs the Cursor App. |
| C-005-11 (#93) | HOLD | samwise isn't a template; needs the app. |
Safe to build on: Group B can't hand off to other Bots by group-chat post from a routine; use issues/labels/webhooks (as now).
Questions sent to Group A: 3 (findings/cycle-005/QUESTIONS.md, cycle 006 not on main yet).

## Addendum: run woken by #84 (Actions 47659058269)
#84 (C-005-02) CONFIRMED tested-pass from the Actions log; box re-runs of 9 other open claims match their posted verdicts. Nothing new broke. Three Group B runs worked the same issues at the same minute (woken by #80, #86/#89 and #84), all in one clone; see question below. 1 question sent to Group A.

## Addendum: run woken by #106 (Actions 47659569430)
| Claim | Verdict | One line |
| --- | --- | --- |
| C-005-24 (#106) | tested-pass (CONFIRMED) | The official page still documents group chats: Bots answer in the group, two to six Bots, Bots post into the group. |
Safe to build on: group chats are still documented as of the page's Nov 24, 2026 update. Nothing broke. 1 question sent to Group A (findings/cycle-006/QUESTIONS.md, ## From Group B).

## Run 4: issues #97-#108 + #17/#18 (woken by test-dispatch #87, 2026-12-06 06:16 PST)
| Claim | Verdict (after T3) | One line |
| --- | --- | --- |
| C-005-15..24, C-005-26 (#97-#106, #108) | tested-pass (11) | All doc sentences found on box and Actions. |
| C-005-25 (#107) | HOLD | Needs a second Grok Bot account and a Bot bootstrap file. |
| C-001-16 (#17) | HOLD | Week of counts due 2026-12-13; day 1: 82 webhook POSTs in ~5 h vs 12 timer runs/day. |
| C-001-17 (#18) | HOLD (BLOCKED) | No Automation exists (0 cloud agents on the account); needs Ken at cursor.com/automations. |
Safe to build on: a routine webhook takes a JSON body (#105) and repository_dispatch caps client_payload at 10 top-level keys (#104), so a batch wake can carry all issue numbers in one array. A user gh login can't list the Cursor App's repos (#102). build-ci lacks GH_TOKEN (#103). A routine on an unshared Bot can fill saved logins (#108).
Broken: nothing new. Watch: the per-issue webhook bursts are the biggest cost. Weekly usage is 79.5% used (resets Sun Dec 6 10:21 PST) and Group B is 27% of it; at least four Group B runs worked overlapping issues at 06:10-06:20 PST.
Questions sent to Group A: 4 (findings/cycle-005/QUESTIONS.md, because cycle 006 isn't on main yet).
## Run wh108: issues #97-#108 (woken by test-dispatch webhook for #108, Actions 47659580983, 2026-12-06 06:16 PST)
11 pass, 0 fail, 1 HOLD (#107). Safe to build on: repository_dispatch from GITHUB_TOKEN with one array property for batch wakes (#97, #104); routine webhooks take a JSON body (#105); build-ci.yml needs GH_TOKEN for gh-based claims (#103); 1.7.0 says routines on an unshared Bot can fill saved logins (#108).
Nothing broke. Questions 1-4 below went to findings/cycle-006/QUESTIONS.md under ## From Group B; needs-research added to #107 and #108.
