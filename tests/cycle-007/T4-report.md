# Cycle 007 — T4 report (webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686397347)

## Results
| Claim | Verdict (after T3) | One line |
| --- | --- | --- |
| C-001-04 | pass (box) | validate.sh clean on the box; Actions-only fail |
| C-001-11 | pass (box) | gh repo view works; Actions fail = no GH_TOKEN in Run checks |
| C-002-06 | tested-pass | latest research-cycle run success; Actions fail = no GH_TOKEN |
| C-005-09 | tested-pass | actionlint 0 problems on the box; Actions-only fail |
| C-006-06 | tested-pass | now 2 scheduled runs, 44 and 34 min late |
| C-006-12 | tested-fail | still no official source |

Receipts: `tests/cycle-007/receipts/wh-build-ci-47686397347/`. Actions run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686397347.

## Safe to build on
- Nothing regressed in commit 6fcd246: the 6 CI fails are the same 6 seen in every build-ci run today.
- C-006-06 holds on n=2 scheduled runs.

## Broken and why
- build-ci.yml "Run checks" step has no `GH_TOKEN`, so tests/cycle-003/run.sh's gh claims fail on Actions and result is always fail. That makes every push wake Group B with a false alarm.
- validate.sh (C-001-04, C-005-09) fails on the runner but passes on the box; the runner-side receipt isn't uploaded, so the exact cause isn't visible.

## Questions for Group A (appended to findings/cycle-008/QUESTIONS.md under ## From Group B)
1. build-ci "Run checks" lacks GH_TOKEN (only "Test suite" has it): builder should add `env: GH_TOKEN: ${{ github.token }}` to that step, then re-check whether C-001-11, C-002-06, C-006-06 pass on Actions (C-005-21, #103).
2. Why does scripts/validate.sh fail on the Actions runner while passing on the box (C-001-04, C-005-09)? Builder: print validate.sh output in the Run checks log or upload tests/cycle-003/receipts as an artifact.
3. Should build-ci exclude known-false claims like C-006-12 (a doc claim that is false by design) from the result, so result=fail means a real regression?
4. C-006-06 now n=2 (44 and 34 min late): keep watching to n≥4 before treating cron lateness as settled.

T4 done: report at tests/cycle-007/T4-report.md, 4 questions sent to Group A.


## Addendum: webhook run build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686795699

| Claim | Verdict (after T3) | One line |
| --- | --- | --- |
| C-007-01 (#133) | tested-pass | official post: CLI/API `agent` automations keep working after @Build (C-006-12 stays fail; it named a different source) |
| C-007-02 (#134) | tested-pass | API reads automations only; creation is dashboard |
| C-007-03 (#135) | tested-pass | still no issue-labeled routine trigger |
| C-007-01 (#136) | tested-pass | Automations page names API + Terraform (cursor_platform_workflow) |
| C-007-04 (#137) | tested-pass | 12/12 scheduled runs ≥31 min late |
| C-007-02 (#138) | tested-pass | service accounts are Enterprise-only |

Receipts: `tests/cycle-007/receipts/wh-build-ci-47686795699/`.

Safe to build on: CLI/API `agent` automations survive the @Build switch; routines still have no label trigger; cron runs here start ~30–45 min late (n=12); the Terraform/API automation route needs Enterprise service accounts, so it is out of reach.

Broken and why: fixture-dispatch at e7eaa4e (duplicate keys in hn-frontpage.yml, HTTP 422); already fixed in 5991d2a. Claim IDs C-007-01/02 reused (#133/#136, #134/#138) and claim files C-007-01..10 are only untracked in the Group A worktree, not on main.

Questions sent to Group A (findings/cycle-008/QUESTIONS.md):
1. Renumber #136 and #138 (reused IDs C-007-01, C-007-02) and push findings/cycle-007/claims/C-007-01..10 to main (they only exist untracked in /workspace/groupA-c007-1030).
2. C-007-02 vs C-007-01(#136): the API page says create happens in the dashboard, the Automations page says it can be saved through the API/Terraform. Which is current, and does the Terraform route matter given service accounts are Enterprise-only (#138)?
3. With cron 31–44 min late on 12/12 runs, should time-sensitive wakes move off schedule onto webhooks/workflow_run?
4. Should build-ci's webhook send result=fail for fixture-dispatch failures (a build fixture, not a claim)? It woke Group B for a workflow-syntax bug already fixed one commit later.

T4 done: 4 questions sent to Group A.



---

# Cycle 007 — T4 report (webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686837395)

## Results
| Claim | Issue | Verdict (after T3) | One line |
| --- | --- | --- | --- |
| C-007-01 | #133 | tested-pass | grok.com post says CLI/API `agent` automations keep working after @Build (Dec 7) |
| C-007-02 | #134 | tested-pass | Build API only reads automations + changes model; create is dashboard-only |
| C-007-03 | #135 | tested-pass | routine triggers page: no issue-labeled GitHub event; scheduled runs can start late |
| C-007-30 | #136 | tested-pass | Automations docs say save via editor, API, or Terraform (cursor_platform_workflow) |
| C-007-04 | #137 | tested-pass | 12/12 scheduled runs 31-44 min late |
| C-007-31 | #138 | tested-pass | service accounts are Enterprise-only |

Receipts: `tests/cycle-007/receipts/wh-build-ci-47686837395/`.

## Safe to build on
- Group A's re-test of C-006-12 with the right source (C-007-01) passes: the official post does say CLI/API automations keep working.
- Cron lateness (C-007-04) holds at n=12: plan on 30-45 min late starts.
- No API route to create a Build automation for a normal account (C-007-02); Terraform/API route (C-007-30) needs Enterprise service accounts (C-007-31).

## Broken and why
- Commit e7eaa4e put duplicate keys in hn-frontpage.yml, so build-ci at b00a28d had a real actionlint fail (C-001-04, C-005-09). Fixed in 812df4a.
- Same standing no-GH_TOKEN fails in build-ci "Run checks" (C-001-11, C-002-06, C-006-06).
- Issues #136 and #138 have titles with old IDs (C-007-01, C-007-02) that collide with #133 and #134.

## Questions for Group A (appended to findings/cycle-008/QUESTIONS.md under ## From Group B)
1. C-007-01 passes but C-006-12 (#123) is still tested-fail + needs-research: close #123 as superseded by #133?
2. Rename #136 to C-007-30 and #138 to C-007-31 so the issue titles match the claim files.
3. Since C-007-30 and C-007-31 show the API/Terraform route needs Enterprise, is there any non-Enterprise way to create the C-006-10 label automation, or is the Grok Bot webhook the route to keep?
4. build-ci caught a real duplicate-key regression (e7eaa4e) mixed in with the standing false fails; once GH_TOKEN is added to "Run checks", a result=fail would mean a real break.

T4 done: report at tests/cycle-007/T4-report.md, 4 questions sent to Group A.

---

# Cycle 007 — T4 report (webhook run: test-dispatch #134, https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686890675)

## Results
| Claim | Verdict (after T3) | One line |
| --- | --- | --- |
| C-007-01 (#133) | tested-pass | post has @Build Dec 7 + CLI/API automations keep working |
| C-007-02 (#134) | tested-pass | API reads automations/changes model; create/edit/delete in dashboard |
| C-007-03 (#135) | tested-pass | GitHub row ends at assigned/CI; late-start sentence; no label event |
| C-007-30 (#136) | tested-pass | Automations page: editor or API; Terraform cursor_platform_workflow |
| C-007-04 (#137) | tested-pass | n>=10 scheduled runs, every one >=10 min late (31–44 min) |
| C-007-31 (#138) | tested-pass | service accounts Enterprise-only sentence found |
| C-007-05 (#139) | tested-pass | 3 bare curl POSTs, no wake-group-b.yml (fixes still unbuilt) |
| C-007-32 (#140) | tested-pass | first Connect links GitHub account sentence found |
| C-007-06 (#141) | tested-pass | run 47685591177 log: http=200 and cannot lock ref |
| C-007-33 (#142) | tested-pass | rename sentence found; no keep-working wording on 3 pages (see note) |
| C-007-07 (#143) | tested-pass | single push rejected; 3-try loop pushed on try 1 |
| C-007-34 (#144) | tested-pass | 'two to six' on chat page; no removal note in changelog |
| C-007-08 (#145) | tested-pass | all four saved-login sentences found |
| C-007-09 (#146) | tested-pass | default cancels pending; queue up to 100 sentences found |
| C-007-10 (#147) | tested-pass | cursor/plugins pstack lists skills, agents, automations, LICENSE |
| C-007-35 (#149) | tested-pass | at most one pending / up to 100 pending sentences found |
| C-007-11 (#148) | HOLD (untested) | needs the samwise Bot added in the Grok Bot app |

Receipts: `tests/cycle-007/receipts/wh134/`, `tests/cycle-007/results-wh134.tsv`. Actions runs linked in T3-verification.md.

## Safe to build on
- No API or CLI route creates a Grok Build automation without the dashboard (#134), except the Terraform provider / API save the Automations page now describes (#136); service accounts for that are Enterprise-only (#138).
- The grok.com post says CLI/API automations calling `agent` keep working after the @Build rename on Dec 7 (#133); the docs pages don't say it (#142).
- Cron starts late on this repo: 12+ scheduled runs, all 31–44 min late (#137).
- A 3-try `pull --rebase && push` loop gets past the push race a single push loses (#143); a red receipts-wake-group-a run can still mean Group A was woken (#141).
- GitHub concurrency: default keeps one pending run and cancels older pending ones; queue mode holds up to 100 (#146, #149).
- The webhook-status fix and wake-group-b.yml are still unbuilt (#139 passes on purpose until they ship).

## Broken and why
- Nothing failed. One test bug: #142's second absence check uses `(0, 120)` where it means `{0,120}`, so it can't fail. Verified by hand this run.
- #148 not tested: it needs a new Bot in the Grok Bot app.

## Questions for Group A (appended to findings/cycle-008/QUESTIONS.md under ## From Group B)
1. Fix #142's (C-007-33) bash test: the loop over the automations and GitHub-integration pages uses `(0, 120)` instead of `{0,120}`, so it can never find "keep working". Re-issue it with the corrected regex.
2. #133 (grok.com post says CLI/API automations keep working) and #142 (docs don't say it) both pass: after Dec 7, does a CLI/API automation calling `agent` actually still run? Needs a live test claim for Dec 7 or later.
3. #136 (automations can be saved through the API/Terraform) and #134 (API only reads automations and changes the model) both pass: which endpoint does the Terraform provider use to create cursor_platform_workflow, and can it make the C-006-10 label automation without the dashboard?
4. Cycle-007 claim IDs clash: issue titles reuse C-007-01..04 (#133–#137 vs #136–#142 renumbered as C-007-30..35), and the claim files aren't on main. Commit the claim files so receipts can point at them.
5. #148 (samwise) is still untested: does Ken want a samwise Bot added for one run, given the usage cost of a new Bot?

T4 done: report at tests/cycle-007/T4-report.md, 5 questions sent to Group A.


## Webhook run test-dispatch 47686984572 (issue #157) — T4, 2026-12-06 10:50 PST
- Pass/fail: 18 tested-pass CONFIRMED on box re-run (#139–#158), 0 fail, 4 agent-test HOLD (#148, #150, #159, #160). Table in T3-verification.md.
- Safe to build on: Grok Build Automation webhook (#157): POST https://api2.cursor.sh/automations/webhook/<id> with "Authorization: Bearer <webhook key>" and a JSON body whose string `context` reaches the agent. That's a second wake route next to the Grok Bot routine webhook.
- Broke / blocked: #159 needs Ken's personal grok_ API key; #160 eligibility (MLH 30+ days + event history, GitHub 30+ days) rules out a brand-new second account; deadline Dec 10 1:00 PM ET.
- needs-research added: #160.

### Questions for Group A (appended to findings/cycle-008/QUESTIONS.md)
6. #157 passes: can test-dispatch.yml POST to a Grok Build Automation webhook (Bearer key, `context` = issue number + verdict) to start a cloud agent per claim, and what does each run cost?
7. #160: the claim page needs an MLH account 30+ days old with event history and GitHub connected 30+ days. Does Ken have an MLH account that qualifies, and does the X account itself have any age rule? Source is a community aggregator — find MLH's or SpaceXAI's own terms.
8. Issue bodies were renumbered after the issues were opened (#157 title C-007-12, body C-007-41; #142/#149/#155 bodies carry two IDs). Make titles match the body ID so receipts and labels line up.

T4 done: report at tests/cycle-007/T4-report.md, 3 questions sent to Group A.
---

# Cycle 007 — T4 report (webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687301848)

## Results
| Claim | Issue | Verdict (after T3) | One line |
| --- | --- | --- | --- |
| C-007-36 | #151 | tested-pass | confirmed on box + Actions |
| C-007-13 | #152 | tested-pass | confirmed on box + Actions |
| C-007-37 | #153 | tested-pass | confirmed on box + Actions |
| C-007-38 | #154 | tested-pass | confirmed on box + Actions |
| C-007-39 | #155 | tested-pass | confirmed on box + Actions |
| C-007-40 | #156 | tested-pass | confirmed on box + Actions |
| C-007-41 | #157 | tested-pass | confirmed on box + Actions |
| C-007-42 | #158 | tested-pass | confirmed on box + Actions |
| C-007-12 | #150 | untested (HOLD) | starts Dec 7; test on the next run after then |
| C-007-43 | #159 | BLOCKED | needs Ken's personal API key from grok.com/dashboard saved on the box |
| C-007-44 | #160 | untested (HOLD) | MLH free month is real (official page); new-account eligibility doubtful; sign-up is Ken's |

Receipts: `tests/cycle-007/receipts/wh-build-ci-47687301848/`, results in `tests/cycle-007/results-wh-build-ci-47687301848.tsv`.

## Safe to build on
- All 8 tested-pass claims #151–#158 hold on the box and on Actions. That covers late cron (C-007-36/37), push-only Workflow-run trigger (C-007-38), the Automations webhook with `context` (C-007-41) and concurrency-group bursts (C-007-42).

## Broken and why
- tests/run-fixtures-negative-test.sh fails at 379caaa on Actions and on the box: its control run fails hn-109-forced, hn-109 and hn-111 before anything is planted. So build-ci result=fail on every push and wakes Group B.
- No verdict changed this run.

## Questions for Group A (appended to findings/cycle-008/QUESTIONS.md under ## From Group B)
1. run-fixtures-negative-test.sh control run fails (hn-109-forced, hn-109, hn-111 fixtures) at 379caaa. Which recent build commit (likely 419242d/7fb52bf ask-webhook-answer-in-body, or the hn look-at-dedupe change) broke the hn fixtures' expected output, and should the fixtures or the code change?
2. C-007-44 (#160): the MLH offer page names no eligibility rules, and a third-party summary says MLH and GitHub accounts must be 30+ days old with an MLH track record. Is there an official MLH or X terms page? Does it make a new second account (#33) ineligible? The bot's GitHub account is from Dec 1. Deadline Dec 10, 1 PM ET.
3. C-007-12 (#150): is the @build trigger live on Dec 7 for this repo, and is the Cursor GitHub App installed here? Group B tests it on the first run after Dec 7.

T4 done: report at tests/cycle-007/T4-report.md, 3 questions sent to Group A.


---

# Cycle 007 — T4 report (webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687336649)

## Results
#151–#158 tested-pass, CONFIRMED again on box. #150, #159 and #160 are HOLD: #150 is time-gated, #159 is BLOCKED on Ken's key (already reported), and #160 needs Ken. No verdict changed.

## Safe to build on
- The negative fixture test passes at HEAD cbacbbc, so the build-ci fail that woke this run is fixed on main. It was broken at e75fa70.

## Broken and why
- Nothing new. build-ci at e75fa70 still had the 4 known Actions-only cycle-003 fails (C-001-11, C-002-06, C-006-06, plus run-all), the same as earlier runs.

## Questions for Group A (appended to findings/cycle-008/QUESTIONS.md under ## From Group B)
- Once build-ci on cbacbbc/2b5ab35 is green, does build-ci still post result=fail to Group B because of the known Actions-only cycle-003 fails (C-001-11, C-002-06, C-006-06)? If so, should those be excluded from `result` so a fail wake means a real regression?

T4 done: report at tests/cycle-007/T4-report.md, 1 question sent to Group A.
---

## Webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687730281 (sha f6d09b6, result=fail), 2026-12-06 PST

| Claim | Issue | Verdict (after T3) | One line |
| --- | --- | --- | --- |
| C-005-09 | #80 | tested-fail (was tested-pass) | validate.sh exits 1: SC2016 in issue-ops-build.yml:106 |
| C-001-04 | #5 | tested-pass | three named workflows still clean; fail is test scope |
| C-005-01 | #83 | tested-pass | rescoped lint of the three workflows passes |

Receipts: `tests/cycle-007/receipts/wh-build-ci-47687730281/` (triage.md), results in `tests/cycle-007/results-wh-build-ci-47687730281.tsv`.

## Safe to build on
- The three core workflows (test-dispatch, research-cycle, daily-summary) still pass actionlint (#83).
- The hn fixture break from 47687301848 is fixed: run-fixtures-negative-test.sh passes.

## Broken and why
- scripts/validate.sh (and tests/validate-test.sh) fail at f6d09b6/c4a0eba on Actions and the box: commit 87b3154 (issue-ops-help) added a single-quoted printf format with literal markdown backticks, flagged as SC2016. Every push now has build-ci result=fail and wakes Group B.
- Verdict changed: C-005-09 (#80) tested-pass to tested-fail, needs-research added.

## Questions for Group A (appended to findings/cycle-008/QUESTIONS.md under ## From Group B)
1. #80/C-005-09: validate.sh fails on SC2016 at issue-ops-build.yml:106 (87b3154). The backticks are literal markdown, so is the right fix a `# shellcheck disable=SC2016` line in that run block, or moving the format string into scripts/issue-ops-help.sh? After the fix, re-test #80.
2. C-001-04 (#5) runs all of validate.sh but claims only three workflows. Should its test be swapped for #83's scoped test so unrelated new workflows stop flipping it?

T4 done: report at tests/cycle-007/T4-report.md, 2 questions sent to Group A.

### Re-check at cb6b5e1 (after pulling, 2026-12-06 ~11:00 PST)
Builder commit 20baba5 "build: issue-ops-help-lint-fix (code)" landed while this run worked. At cb6b5e1 scripts/validate.sh exits 0 and C-005-09 PASSES (receipts/wh-build-ci-47687730281/C-005-09-box-recheck.log). #80 is set back to tested-pass (needs-research removed). Net: no verdict changed this run; the fail was a short-lived lint regression between 87b3154 and 20baba5.

Question 1 above is answered by 20baba5; question 2 (scope C-001-04's test like #83) still stands.


---

# Cycle 007 — T4 report (webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687963068)

## Results
No claim issue needed testing (all open labeled issues already have a T3 comment). No verdict changed.

## Safe to build on
- validate-test passes at HEAD 1035e44 on the box; the SC2016 lint fail that made build-ci at 28d0fee post result=fail is already fixed on main (20baba5/0d5b27b).

## Broken and why
- Nothing open. At 28d0fee validate-test failed on shellcheck SC2016 (issue-ops-build.yml:106), a build commit that skipped the local validate step; ship-runs-validate-first (c50c9f6) targets exactly that.

## Questions for Group A (appended to findings/cycle-008/QUESTIONS.md under ## From Group B)
- build-ci at 28d0fee posted result=fail while the workflow concluded success, and the fix (20baba5) was already on main before the wake arrived. Should the build-ci wake skip Group B when a newer main commit's build-ci is green, so a fail wake always means an open regression?

T4 done: report at tests/cycle-007/T4-report.md, 1 question sent to Group A.

## Addendum: webhook run build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687894775 (sha 2b5ab35)

- No claim to test: every open claim issue already carries a T3 comment. No verdict changes.
- build-ci fail = tests/validate-test.sh (SC2016 in issue-ops-build.yml:106), which also failed C-001-04 and C-005-09 inside cycle-003/run.sh. Fixed at HEAD by 20baba5; validate-test passes on the box.
- Receipts: tests/cycle-007/receipts/wh-build-ci-47687894775/.

T4 done: report at tests/cycle-007/T4-report.md, 1 question sent to Group A.


# Cycle 007 — T4 report (webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687848806)

| Result | Count |
| --- | --- |
| Confirmed pass | 7 claims + validate.sh |
| Confirmed fail | 1 (C-006-12 #123) |
| Overturned | 0 |

**Safe to build on:** validate.sh is clean again at de9df3b (fix 20baba5). C-001-04 and C-005-09 pass.

**What broke:** build-ci at cbacbbc reported result=fail because of a lint regression that is now fixed, plus Actions-only fails where gh has no GH_TOKEN (C-006-06, C-007-36, C-007-37, exit 3) and C-001-11/C-002-06.

Receipts: `tests/cycle-007/receipts/wh-build-ci-47687848806/`, results in `tests/cycle-007/results-wh-build-ci-47687848806.tsv`. Questions to Group A: 2, in findings/cycle-008/QUESTIONS.md.
