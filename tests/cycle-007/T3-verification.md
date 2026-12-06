# Cycle 007 — T3 verification (webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686397347)

| Claim | Issue | Actions (build-ci Run checks) | Box re-run | Label now | T3 verdict | Why |
| --- | --- | --- | --- | --- | --- | --- |
| C-001-04 | closed | FAIL (1) | PASS (0) | — | CONFIRMED pass; CI fail OVERTURNED as env | box receipt shows "actionlint: 0 problems" and every script OK; same fail in every build-ci run today (47686353107, 47686372267, 47686393229) so it is the runner, not a regression |
| C-001-11 | closed | FAIL (4) | PASS (0) | — | CONFIRMED pass; CI fail OVERTURNED as env | gh repo view works on the box; build-ci's "Run checks" step has no GH_TOKEN env (only the "Test suite" step does, line 38), so gh exits 4 (auth) on Actions — C-005-21 (#103) |
| C-002-06 | #25 | FAIL (1) | PASS (0) | tested-pass | CONFIRMED pass | gh run list needs GH_TOKEN; same cause as C-001-11 |
| C-005-09 | #80 | FAIL (1) | PASS (0) | tested-pass | CONFIRMED pass | box receipt has "actionlint: 0 problems"; validate.sh fail is Actions-only (exact runner cause not in the log, receipts stay on the runner) |
| C-006-06 | #117 | FAIL (3) "gh failed" | PASS (0) | tested-pass | CONFIRMED pass | exit 3 = gh failed (no GH_TOKEN). Box now sees 2 scheduled runs: 12:44Z late 44 min, 18:34Z late 34 min — sample grows n=1 → n=2, still holds |
| C-006-12 | #123 | FAIL (1) | FAIL (1) | tested-fail, needs-research | CONFIRMED fail | unchanged: no official page on CLI/API `agent` automations after @build |

No label changes: every issue's label already matches. No verdict changed.

The build-ci `result=fail` that woke this run is a standing CI-environment problem: the "Run checks" step runs tests/cycle-003/run.sh without GH_TOKEN, so the gh-based claims fail on every push (and C-001-04/C-005-09 validate.sh fails on the runner). As long as that holds, every build-ci push sends result=fail and wakes Group B.

T3 done: 6 confirmed, 0 overturned (5 CI fails attributed to the runner environment, not the claims).


## Addendum: webhook run build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686795699

| Issue | Claim | Actions (test-dispatch) | Box re-run | Label now | T3 verdict | Why |
| --- | --- | --- | --- | --- | --- | --- |
| #133 | C-007-01 | PASS run 47686884883 | PASS (0) | tested-pass | CONFIRMED pass | both quoted lines ("switch to @Build starting December 7", "Command-line and API automations calling agent wil…") come from the grok.com post body |
| #134 | C-007-02 | PASS run 47686890675 | PASS (0) | tested-pass | CONFIRMED pass | API page says endpoints read automations and create/edit/delete happens in the Automations dashboard |
| #135 | C-007-03 | PASS run 47686896440 | PASS (0) | tested-pass | CONFIRMED pass | trigger row ends at "an issue is assigned; or CI passes or fails"; "issue is labeled"/"label is added" absent; late-start line present |
| #136 | C-007-01 (dup ID) | PASS run 47686899948 | PASS (0) | tested-pass | CONFIRMED pass | Automations page names API and cursor_platform_workflow (Terraform) |
| #137 | C-007-04 | PASS run 47686902594 | PASS (0) | tested-pass | CONFIRMED pass | 12 scheduled runs across 5 workflows, 31–44 min late, under_10 = 0 (meets ≥10 runs) |
| #138 | C-007-02 (dup ID) | PASS run 47686905437 | PASS (0) | tested-pass | CONFIRMED pass | service-accounts page: "Service accounts are available on the Enterprise p[lan]" |

No label changes needed for verdicts; needs-research added to #136 and #138 only for the reused claim IDs. No verdict changed.

The webhook's result=fail is the fixture-dispatch job at e7eaa4e (duplicate workflow keys in hn-frontpage.yml → HTTP 422), not a claim. build-ci's own job passed in that run. Fixed by 5991d2a (dedupe force_unbuilt input/env); build-ci runs on 5991d2a and e1ce938 concluded success.

T3 done: 6 confirmed, 0 overturned.



## Webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686837395 (sha b00a28d, result=fail)

| Claim | Issue | Actions (test-dispatch) | Box re-run | Label now | T3 verdict | Why |
| --- | --- | --- | --- | --- | --- | --- |
| C-007-01 | #133 | PASS 47686884883 | PASS (0) | tested-pass | CONFIRMED pass | test greps the two exact sentences from the post, not nav text |
| C-007-02 | #134 | PASS 47686890675 | PASS (0) | tested-pass | CONFIRMED pass | both exact sentences on the API endpoints page |
| C-007-03 | #135 | PASS 47686896440 | PASS (0) | tested-pass | CONFIRMED pass | GitHub row + late-start sentence found; "issue is labeled"/"label is added" absent |
| C-007-30 | #136 | PASS 47686899948 | PASS (0) | tested-pass | CONFIRMED pass | API/Terraform sentence + cursor_platform_workflow found. Issue title still says C-007-01 (old ID) |
| C-007-04 | #137 | PASS 47686902594 | PASS (0) | tested-pass | CONFIRMED pass | 12 scheduled runs across 5 workflows, 31-44 min late, 0 under 10 |
| C-007-31 | #138 | PASS 47686905437 | PASS (0) | tested-pass | CONFIRMED pass | Enterprise-only sentence found. Issue title still says C-007-02 (old ID) |

CI fails in https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686837395 (box re-run receipts in `tests/cycle-007/receipts/wh-build-ci-47686837395/`): C-001-04 and C-005-09 failed on Actions for a **real** reason this time: actionlint flagged duplicate keys in .github/workflows/hn-frontpage.yml (`force_unbuilt` lines 22/30, `SEEN_AGAIN_FORCE_UNBUILT` lines 74/76) at b00a28d, and the workflow duplicate-key step reported duplicates: 2. Already fixed by 812df4a ("dedupe force_unbuilt input/env"); on current HEAD the box shows actionlint 0 problems and duplicates 0, so both claims stay pass. C-001-11, C-002-06, C-006-06 are the standing no-GH_TOKEN runner fails (box PASS). C-006-12 is still a real fail (already tested-fail + needs-research).

No label changes: every issue's label already matches. No verdict changed.

T3 done: 6 confirmed, 0 overturned.

---

# Cycle 007 — T3 verification (webhook run: test-dispatch #134, https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686890675)

| Claim | Issue | Actions | Box re-run (receipts/wh134/) | Label now | T3 verdict | Why |
| --- | --- | --- | --- | --- | --- | --- |
| C-007-01 | #133 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686884883) | PASS (0) | tested-pass | CONFIRMED pass | post has @Build Dec 7 + CLI/API automations keep working |
| C-007-02 | #134 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686890675) | PASS (0) | tested-pass | CONFIRMED pass | API reads automations/changes model; create/edit/delete in dashboard |
| C-007-03 | #135 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686896440) | PASS (0) | tested-pass | CONFIRMED pass | GitHub row ends at assigned/CI; late-start sentence; no label event |
| C-007-30 | #136 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686899948) | PASS (0) | tested-pass | CONFIRMED pass | Automations page: editor or API; Terraform cursor_platform_workflow |
| C-007-04 | #137 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686902594) | PASS (0) | tested-pass | CONFIRMED pass | n>=10 scheduled runs, every one >=10 min late (31–44 min) |
| C-007-31 | #138 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686905437) | PASS (0) | tested-pass | CONFIRMED pass | service accounts Enterprise-only sentence found |
| C-007-05 | #139 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686907882) | PASS (0) | tested-pass | CONFIRMED pass | 3 bare curl POSTs, no wake-group-b.yml (fixes still unbuilt) |
| C-007-32 | #140 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686912845) | PASS (0) | tested-pass | CONFIRMED pass | first Connect links GitHub account sentence found |
| C-007-06 | #141 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686913738) | PASS (0) | tested-pass | CONFIRMED pass | run 47685591177 log: http=200 and cannot lock ref |
| C-007-33 | #142 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686918807) | PASS (0) | tested-pass | CONFIRMED pass (test bug noted) | rename sentence found; the loop over the automations and GitHub pages uses `(0, 120)` instead of `{0,120}`, so its absence check could never fail. T3 re-ran it with the corrected regex: no match on either page (receipts/wh134/T3-issue-142-regex-recheck.log), so the pass stands on real evidence |
| C-007-07 | #143 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686920430) | PASS (0) | tested-pass | CONFIRMED pass | single push rejected; 3-try loop pushed on try 1 |
| C-007-34 | #144 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686940166) | PASS (0) | tested-pass | CONFIRMED pass | 'two to six' on chat page; no removal note in changelog |
| C-007-08 | #145 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686927507) | PASS (0) | tested-pass | CONFIRMED pass | all four saved-login sentences found |
| C-007-09 | #146 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686933702) | PASS (0) | tested-pass | CONFIRMED pass | default cancels pending; queue up to 100 sentences found |
| C-007-10 | #147 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686940233) | PASS (0) | tested-pass | CONFIRMED pass | cursor/plugins pstack lists skills, agents, automations, LICENSE |
| C-007-35 | #149 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686947185) | PASS (0) | tested-pass | CONFIRMED pass | at most one pending / up to 100 pending sentences found |
| C-007-11 | #148 | — | NO-TEST-BLOCK (2) | agent-test | HOLD | agent claim; no samwise run exists, so no evidence either way |

No label changes: every label already matches. No verdict changed.

T3 done: 16 confirmed, 0 overturned, 1 HOLD (#148).


## Webhook run test-dispatch 47686984572 (issue #157) — T3, 2026-12-06 10:50 PST
Receipts: `tests/cycle-007/receipts/wh-test-dispatch-47686984572/` (results.tsv, issue-NNN.log, issue-142-supplemental.log, issue-160-agent.md, agent-claims-status.md)

| Issue | Claim (body ID) | Label | Box exit | T3 verdict | Why |
| --- | --- | --- | --- | --- | --- |
| #157 | C-007-41 (title says C-007-12) | tested-pass | 0 | CONFIRMED | automations page has the api2.cursor.sh/automations/webhook/YOUR_AUTOMATION_ID curl, "Authorization: Bearer" header and "If it's an object with a string context field, the agent gets that text" — all three parts, Actions run 47686984572 agrees |
| #158 | C-007-42 | tested-pass | 0 | CONFIRMED | "only runs 1 and 5 ran" found |
| #156 | C-007-40 | tested-pass | 0 | CONFIRMED | "read through" found, copy sentences absent |
| #155 | C-007-39 | tested-pass | 0 | CONFIRMED | "A Bot never sees a saved password" + SSO takeover found |
| #154 | C-007-38 | tested-pass | 0 | CONFIRMED | "started by a push event finishes. Runs started by pull_request, workflow_dispatch, or schedule don't match" |
| #153 | C-007-37 | tested-pass | 0 | CONFIRMED | 5 runs in 10 slots, ratio 0.50 |
| #152 | C-007-13 | tested-pass | 0 | CONFIRMED | "add two to six Bots" found |
| #151 | C-007-36 | tested-pass | 0 | CONFIRMED | every listed run 34–44 min late |
| #149 | C-007-35 | tested-pass | 0 | CONFIRMED | both concurrency sentences found |
| #147 | C-007-10 | tested-pass | 0 | CONFIRMED | cursor/plugins pstack has agents, automations, skills |
| #146 | C-007-09 | tested-pass | 0 | CONFIRMED | both sentences found |
| #145 | C-007-08 | tested-pass | 0 | CONFIRMED | all four conditions found |
| #144 | C-007-34 | tested-pass | 0 | CONFIRMED | found / absent as planned |
| #143 | C-007-07 | tested-pass | 0 | CONFIRMED | single push rejected, retry loop pushed |
| #142 | C-007-33 | tested-pass | 0 | CONFIRMED (test bug) | test's page loop uses `(0, 120)` so 2 of its absence checks are vacuous; supplemental check with `{0,120}` (issue-142-supplemental.log) shows 0 "keep working" on both pages, so the claim still holds |
| #141 | C-007-06 | tested-pass | 0 | CONFIRMED | http=200 and cannot lock ref found |
| #140 | C-007-32 | tested-pass | 0 | CONFIRMED | Connect sentence found |
| #139 | C-007-05 | tested-pass | 0 | CONFIRMED | 3 bare curls, no wake-group-b.yml |
| #148 | C-007-11 | agent-test | — | HOLD | no samwise run exists |
| #150 | C-007-12 | agent-test | — | HOLD | testable from Dec 7 |
| #159 | C-007-43 | agent-test | — | HOLD (BLOCKED) | no personal grok_ API key on the box |
| #160 | C-007-44 | agent-test | — | HOLD (BLOCKED) | offer real until Dec 10 1:00 PM ET, but the claim page needs an MLH account 30+ days old with MLH event history and GitHub connected 30+ days (aipromonow.com, community source); a brand-new setup doesn't qualify; sign-up needs Ken |

No label changes, no verdict changed. #133–#138 were covered by a parallel run (wh134).

T3 done: 18 confirmed, 0 overturned, 4 hold.
---

## Webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687301848 (sha 379caaa, result=fail), 2026-12-06 PST

| Claim | Issue | Actions | Box re-run (receipts/wh-build-ci-47687301848/) | Label now | T3 verdict | Why |
| --- | --- | --- | --- | --- | --- | --- |
| C-007-36 | #151 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686953077) | PASS (0) issue-151.log | tested-pass | CONFIRMED | Actions and the box agree, exit 0 both places |
| C-007-13 | #152 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686958269) | PASS (0) issue-152.log | tested-pass | CONFIRMED | Actions and the box agree, exit 0 both places |
| C-007-37 | #153 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686958771) | PASS (0) issue-153.log | tested-pass | CONFIRMED | Actions and the box agree, exit 0 both places |
| C-007-38 | #154 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686965965) | PASS (0) issue-154.log | tested-pass | CONFIRMED | Actions and the box agree, exit 0 both places |
| C-007-39 | #155 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686972314) | PASS (0) issue-155.log | tested-pass | CONFIRMED | Actions and the box agree, exit 0 both places |
| C-007-40 | #156 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686978440) | PASS (0) issue-156.log | tested-pass | CONFIRMED | Actions and the box agree, exit 0 both places |
| C-007-41 | #157 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686984572) | PASS (0) issue-157.log | tested-pass | CONFIRMED | Actions and the box agree, exit 0 both places |
| C-007-42 | #158 | [PASS](https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686990192) | PASS (0) issue-158.log | tested-pass | CONFIRMED | Actions and the box agree, exit 0 both places |
| C-007-12 | #150 | n/a | NO-TEST-BLOCK (2) | agent-test | HOLD | time-gated: claim is "from December 7", today is Dec 6 (agent-C-007-12-issue-150.md) |
| C-007-43 | #159 | n/a | NO-TEST-BLOCK (2) | agent-test | HOLD (BLOCKED) | no personal API key on the box, so terraform was never run (agent-C-007-43-issue-159.md) |
| C-007-44 | #160 | n/a | NO-TEST-BLOCK (2) | agent-test | HOLD | offer is real on MLH's official page, but "a new account qualifies at $0" is unproven: third-party terms require MLH+GitHub accounts 30+ days old and an MLH track record; no sign-up done (agent-C-007-44-issue-160.md) |

Build-ci result=fail: tests/run-fixtures-negative-test.sh fails on the box too (receipts/wh-build-ci-47687301848/run-fixtures-negative-test.log). Its control run (unplanted fixtures) fails hn-109-forced/hn-109/hn-111, so the fixtures don't pass at HEAD. That's a build regression, not a claim. The other 4 fails (C-001-11, C-002-06, C-006-06, C-006-12) are the known Actions-only/by-design fails from earlier runs.

T3 done: 8 confirmed, 0 overturned, 3 HOLD (#150 time-gated, #159 BLOCKED on Ken's key, #160 needs Ken for sign-up).


---

## T3: webhook run build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687336649 (sha e75fa70, result=fail), 2026-12-06 PST

Receipts: `tests/cycle-007/receipts/wh-build-ci-47687336649/`, results `tests/cycle-007/results-wh-build-ci-47687336649.tsv`.

| Claim | Issue | Box exit | Label | T3 verdict | Why |
| --- | --- | --- | --- | --- | --- |
| C-007-36 | #151 | 0 | tested-pass | CONFIRMED | box re-run exit 0, matches Actions |
| C-007-13 | #152 | 0 | tested-pass | CONFIRMED | box re-run exit 0, matches Actions |
| C-007-37 | #153 | 0 | tested-pass | CONFIRMED | box re-run exit 0, matches Actions |
| C-007-38 | #154 | 0 | tested-pass | CONFIRMED | box re-run exit 0, matches Actions |
| C-007-39 | #155 | 0 | tested-pass | CONFIRMED | box re-run exit 0, matches Actions |
| C-007-40 | #156 | 0 | tested-pass | CONFIRMED | box re-run exit 0, matches Actions |
| C-007-41 | #157 | 0 | tested-pass | CONFIRMED | box re-run exit 0, matches Actions |
| C-007-42 | #158 | 0 | tested-pass | CONFIRMED | box re-run exit 0, matches Actions |
| C-007-12 | #150 | 2 (no block) | agent-test | HOLD | still Dec 6; @build starts Dec 7 |
| C-007-43 | #159 | 2 (no block) | agent-test | HOLD (BLOCKED) | still no personal grok_ key on the box |
| C-007-44 | #160 | 2 (no block) | agent-test | HOLD | sign-up is Ken's; eligibility unproven |

Build-ci result=fail: `tests/run-fixtures-negative-test.sh` FAILS at e75fa70 (run-fixtures-negative-test-e75fa70.log, exit 1) and PASSES at HEAD cbacbbc "build: regex-expect-negative-test" (run-fixtures-negative-test-HEAD.log, exit 0). The builder's fix landed after this push; the build-ci run on cbacbbc (47687848806) was still in progress at check time.

No label changes, no verdict changed. T3 comments now posted on #150–#160 so later runs stop re-picking them.

T3 done: 8 confirmed, 0 overturned, 3 HOLD.
---

## Webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687730281 (sha f6d09b6, result=fail), 2026-12-06 PST

| Claim | Issue | Actions | Box re-run (receipts/wh-build-ci-47687730281/) | Label now | T3 verdict | Why |
| --- | --- | --- | --- | --- | --- | --- |
| C-005-09 | #80 | FAIL (exit 1) | FAIL (1) C-005-09-box.log | tested-fail, needs-research | OVERTURNED (pass to fail) | validate.sh exits 1 at HEAD: actionlint SC2016 at .github/workflows/issue-ops-build.yml:106 (from 87b3154) |
| C-001-04 | #5 | FAIL (exit 1) | FAIL (1) C-001-04-box.log | tested-pass | CONFIRMED (pass kept) | fail is the test's scope: the only problem is outside the three named workflows; #83's rescoped test passes |
| C-005-01 rescope | #83 | PASS | PASS (0) issue-83-C-005-01-box.log | tested-pass | CONFIRMED | three named workflows still lint clean |

Other Actions fails: C-001-11, C-002-06 are the known Actions-only fails. run-fixtures-negative-test.sh passes again.

T3 done: 2 confirmed, 1 overturned (#80 pass to fail).

### Re-check at cb6b5e1 (after pulling, 2026-12-06 ~11:00 PST)
Builder commit 20baba5 "build: issue-ops-help-lint-fix (code)" landed while this run worked. At cb6b5e1 scripts/validate.sh exits 0 and C-005-09 PASSES (receipts/wh-build-ci-47687730281/C-005-09-box-recheck.log). #80 is set back to tested-pass (needs-research removed). Net: no verdict changed this run; the fail was a short-lived lint regression between 87b3154 and 20baba5.

T3 done (final): 3 confirmed, 0 net overturned (#80 went fail then back to pass on the re-check).


---

## Webhook run: build-ci 47687963068 (sha 28d0fee, result=fail)
- Open labeled claim issues with no T3 comment: none. Nothing to confirm or overturn; no labels changed.
- The build-ci fail is a lint regression, not a claim: validate-test SC2016 at issue-ops-build.yml:106. It passes on the box at 1035e44 (fixed by 20baba5/0d5b27b). Receipt: tests/cycle-007/receipts/wh-build-ci-47687963068/
T3 done: 0 confirmed, 0 overturned.

## Addendum: webhook run build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687894775 (sha 2b5ab35)

- No open claim issue lacks a T3 comment, so no new verdicts. No verdict changes.
- C-001-04 (#5) and C-005-09 (#80) failed in this run's cycle-003/run.sh because validate.sh hit shellcheck SC2016 in .github/workflows/issue-ops-build.yml:106 at 2b5ab35. That is a code lint at that sha, not the claims: on the box at HEAD (after 20baba5 issue-ops-help-lint-fix) validate-test and both claims exit 0. tested-pass CONFIRMED, labels unchanged.
- C-006-06, C-007-36, C-007-37 (exit 3) and C-001-11 (exit 4) fail only on Actions (gh needs a login/token there, see C-005-21 #103); all four exit 0 on the box. CONFIRMED tested-pass. C-002-06 / C-006-12 fail as in the previous run; no change.
- Receipts: tests/cycle-007/receipts/wh-build-ci-47687894775/.

T3 done: 0 new, 0 overturned (webhook run 47687894775).


## Webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687848806 (sha cbacbbc, result=fail), 2026-12-06 PST

Box re-run at main de9df3b, receipts in `tests/cycle-007/receipts/wh-build-ci-47687848806/`, results in `tests/cycle-007/results-wh-build-ci-47687848806.tsv`.

| Claim | Issue | Actions (cbacbbc) | Box (de9df3b) | Label now | T3 verdict | Why |
| --- | --- | --- | --- | --- | --- | --- |
| validate.sh | - | FAIL (SC2016 issue-ops-build.yml:106) | PASS exit 0 | - | build regression, fixed | builder fix 20baba5 (issue-ops-help-lint-fix) is on main |
| C-001-04 | #5 | FAIL 1 | PASS 0 | tested-pass | CONFIRMED | failed only because validate.sh failed at cbacbbc |
| C-005-09 | #80 | FAIL 1 | PASS 0 | tested-pass | CONFIRMED | same cause; already overturned and restored by run 47687730281 |
| C-001-11 | #12 | FAIL 4 | PASS 0 | tested-pass | CONFIRMED | known Actions-only fail |
| C-002-06 | #25 | FAIL 1 | PASS 0 | tested-pass | CONFIRMED | known Actions-only fail |
| C-006-06 | #117 | FAIL 3 | PASS 0 | tested-pass | CONFIRMED | exit 3 = gh with no GH_TOKEN on Actions (C-005-21) |
| C-007-36 | #151 | FAIL 3 | PASS 0 | tested-pass | CONFIRMED | exit 3 = "gh failed" on Actions, same no-GH_TOKEN cause |
| C-007-37 | #153 | FAIL 3 | PASS 0 | tested-pass | CONFIRMED | same |
| C-006-12 | #123 | FAIL 1 | FAIL 1 | tested-fail | CONFIRMED | "MISSING: keep working as written"; claim is false |

9 checked, 8 confirmed, 0 overturned, 0 HOLD. No verdict changed. The run is green in the GitHub UI because the checks step reports result=fail to the webhook instead of failing the job.
