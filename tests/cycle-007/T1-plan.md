# Cycle 007 — T1 test plan

Cycle 007 has no claims yet (findings/cycle-007/claims/ is empty), and every open needs-test / agent-test / tested-pass / tested-fail issue already has a T3 comment. This run was woken by build-ci webhook (sha 6fcd246, result=fail, https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686397347), so the plan is to re-run, on the box, the 6 claims that failed inside that Actions run and decide whether each fail is the claim or the CI environment.

| Claim | Issue | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- | --- |
| C-001-04 | (closed) | box | `bash scripts/run-claim.sh findings/cycle-001/claims/C-001-04.md` | exit 0, "actionlint: 0 problems" | yes |
| C-001-11 | (closed) | box | `bash scripts/run-claim.sh findings/cycle-001/claims/C-001-11.md` | exit 0, prints repo url + owner | yes |
| C-002-06 | #25 | box | `bash scripts/run-claim.sh findings/cycle-002/claims/C-002-06.md` | exit 0, latest research-cycle run success | yes |
| C-005-09 | #80 | box | `bash scripts/run-claim.sh findings/cycle-005/claims/C-005-09.md` | exit 0, "actionlint: 0 problems" | yes |
| C-006-06 | #117 | box | `bash scripts/run-claim.sh findings/cycle-006/claims/C-006-06.md` | exit 0, every scheduled run ≥10 min late | yes |
| C-006-12 | #123 | box | `bash scripts/run-claim.sh findings/cycle-006/claims/C-006-12.md` | exit 0 (expected fail, already tested-fail) | yes |

Receipt must contain: the claim's raw output and RESULT line, saved under `tests/cycle-007/receipts/wh-build-ci-47686397347/<id>-box.log`.


## Addendum: webhook run build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686795699 (sha e7eaa4e, result=fail)

Open issues with no T3 comment: #133–#138 (cycle-007 claims C-007-01..04 from Group A; #136 and #138 reuse the IDs C-007-01 and C-007-02). Their claim files are not on main (only untracked in /workspace/groupA-c007-1030), so each test runs from the issue body: `gh issue view <n> --json body --jq .body | bash scripts/run-claim.sh -`.

| Issue | Claim | Runs on | Pass when | Runnable now? |
| --- | --- | --- | --- | --- |
| #133 | C-007-01 | box + Actions (test-dispatch run 47686884883) | exit 0, every "found:" line from the claim's own source text, RESULT: PASS | yes |
| #134 | C-007-02 | box + Actions (test-dispatch run 47686890675) | exit 0, every "found:" line from the claim's own source text, RESULT: PASS | yes |
| #135 | C-007-03 | box + Actions (test-dispatch run 47686896440) | exit 0, every "found:" line from the claim's own source text, RESULT: PASS | yes |
| #136 | C-007-01 (dup ID) | box + Actions (test-dispatch run 47686899948) | exit 0, every "found:" line from the claim's own source text, RESULT: PASS | yes |
| #137 | C-007-04 | box + Actions (test-dispatch run 47686902594) | exit 0, every "found:" line from the claim's own source text, RESULT: PASS | yes |
| #138 | C-007-02 (dup ID) | box + Actions (test-dispatch run 47686905437) | exit 0, every "found:" line from the claim's own source text, RESULT: PASS | yes |

Webhook triage: the failed job is `fixture-dispatch` (not build-ci): hn-frontpage.yml had duplicate keys `force_unbuilt` / `SEEN_AGAIN_FORCE_UNBUILT`, so the dispatch got HTTP 422. Receipts: `tests/cycle-007/receipts/wh-build-ci-47686795699/`.



## Webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686837395 (sha b00a28d, result=fail), 2026-12-06 10:42 PST

Open issues with no T3 comment yet: #133 (C-007-01), #134 (C-007-02), #135 (C-007-03), #136 (C-007-30, title says C-007-01), #137 (C-007-04), #138 (C-007-31, title says C-007-02). All six already have a tested-pass result from test-dispatch on Actions. Plan: re-run each issue body's bash test block on the box, and re-run the six claims that failed inside build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686837395.

| Claim | Issue | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- | --- |
| C-007-01 | #133 | box + Actions | `gh issue view 133 --json body` > file; `bash scripts/run-claim.sh` | both sentences found on the grok.com post | yes |
| C-007-02 | #134 | box + Actions | same, issue 134 | both sentences found on API endpoints page | yes |
| C-007-03 | #135 | box + Actions | same, issue 135 | GitHub row + late-start sentence found, no label event | yes |
| C-007-30 | #136 | box + Actions | same, issue 136 | both sentences found on Automations page | yes |
| C-007-04 | #137 | box + Actions | same, issue 137 | n>=10 scheduled runs, all >=10 min late | yes |
| C-007-31 | #138 | box + Actions | same, issue 138 | Enterprise-only sentence found | yes |
| C-001-04, C-001-11, C-002-06, C-005-09, C-006-06, C-006-12 | CI re-check | box | `bash scripts/run-claim.sh findings/<cycle>/claims/<id>.md` | exit 0 (C-006-12 expected fail) | yes |

Receipts: `tests/cycle-007/receipts/wh-build-ci-47686837395/`.

---

# Cycle 007 — T1 plan (webhook run: test-dispatch #134, https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686890675)

Open claim issues with no T3 comment yet: #133–#149 (cycle-007 claims; their files exist only in the issue bodies, so T2 saves each body to `tests/cycle-007/claims-from-issues/issue-NNN.md`).

| Claim | Issue | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- | --- |
| C-007-01 | #133 | box + Actions | `bash tests/cycle-007/run-wh134.sh 133`; test-dispatch already ran it | exit 0 and output shows: post has @Build Dec 7 + CLI/API automations keep working | yes |
| C-007-02 | #134 | box + Actions | `bash tests/cycle-007/run-wh134.sh 134`; test-dispatch already ran it | exit 0 and output shows: API reads automations/changes model; create/edit/delete in dashboard | yes |
| C-007-03 | #135 | box + Actions | `bash tests/cycle-007/run-wh134.sh 135`; test-dispatch already ran it | exit 0 and output shows: GitHub row ends at assigned/CI; late-start sentence; no label event | yes |
| C-007-30 | #136 | box + Actions | `bash tests/cycle-007/run-wh134.sh 136`; test-dispatch already ran it | exit 0 and output shows: Automations page: editor or API; Terraform cursor_platform_workflow | yes |
| C-007-04 | #137 | box + Actions | `bash tests/cycle-007/run-wh134.sh 137`; test-dispatch already ran it | exit 0 and output shows: n>=10 scheduled runs, every one >=10 min late (31–44 min) | yes |
| C-007-31 | #138 | box + Actions | `bash tests/cycle-007/run-wh134.sh 138`; test-dispatch already ran it | exit 0 and output shows: service accounts Enterprise-only sentence found | yes |
| C-007-05 | #139 | box + Actions | `bash tests/cycle-007/run-wh134.sh 139`; test-dispatch already ran it | exit 0 and output shows: 3 bare curl POSTs, no wake-group-b.yml (fixes still unbuilt) | yes |
| C-007-32 | #140 | box + Actions | `bash tests/cycle-007/run-wh134.sh 140`; test-dispatch already ran it | exit 0 and output shows: first Connect links GitHub account sentence found | yes |
| C-007-06 | #141 | box + Actions | `bash tests/cycle-007/run-wh134.sh 141`; test-dispatch already ran it | exit 0 and output shows: run 47685591177 log: http=200 and cannot lock ref | yes |
| C-007-33 | #142 | box + Actions | `bash tests/cycle-007/run-wh134.sh 142`; test-dispatch already ran it | exit 0 and output shows: rename sentence found; no keep-working wording on 3 pages (see note) | yes |
| C-007-07 | #143 | box + Actions | `bash tests/cycle-007/run-wh134.sh 143`; test-dispatch already ran it | exit 0 and output shows: single push rejected; 3-try loop pushed on try 1 | yes |
| C-007-34 | #144 | box + Actions | `bash tests/cycle-007/run-wh134.sh 144`; test-dispatch already ran it | exit 0 and output shows: 'two to six' on chat page; no removal note in changelog | yes |
| C-007-08 | #145 | box + Actions | `bash tests/cycle-007/run-wh134.sh 145`; test-dispatch already ran it | exit 0 and output shows: all four saved-login sentences found | yes |
| C-007-09 | #146 | box + Actions | `bash tests/cycle-007/run-wh134.sh 146`; test-dispatch already ran it | exit 0 and output shows: default cancels pending; queue up to 100 sentences found | yes |
| C-007-10 | #147 | box + Actions | `bash tests/cycle-007/run-wh134.sh 147`; test-dispatch already ran it | exit 0 and output shows: cursor/plugins pstack lists skills, agents, automations, LICENSE | yes |
| C-007-35 | #149 | box + Actions | `bash tests/cycle-007/run-wh134.sh 149`; test-dispatch already ran it | exit 0 and output shows: at most one pending / up to 100 pending sentences found | yes |
| C-007-11 | #148 | Grok Bot app | add poteto's samwise Bot, point its routine at this repo, wait for its first run | a PR or issue from samwise naming a check for scripts/, no direct commit to main, usage cost noted | no: needs a new Bot added in the Grok Bot app (needs-grokbot-ui) |

T1 done: 17 planned, 16 runnable now.


## Webhook run test-dispatch 47686984572 (issue #157, 2026-12-06 10:45 PST)
Plan: every open labeled claim issue with no T3 comment. tested-pass/tested-fail issues with a `bash test` block: re-run on the box with `bash tests/cycle-007/wh-run.sh` (scripts/run-claim.sh on the issue body); pass = box exit matches the Actions label and the receipt shows the claim's text, not a nav match. Agent-test issues #148, #150, #159, #160: do what this run's tools can; #150 needs Dec 7+, #159 needs Ken's personal API key, #160 sign-up needs Ken.
---

## T1 plan: webhook run build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687301848 (sha 379caaa, result=fail), 2026-12-06 10:50 PST

Open needs-test/agent-test/tested-pass/tested-fail issues with no T3 comment: #150–#160 (11).

| Claim | Issue | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- | --- |
| C-007-36 | #151 | box + Actions | `bash tests/cycle-007/run-wh-build-ci-47687301848.sh 151` (run-claim.sh on the issue body); Actions test-dispatch already ran | exit 0 on box and Actions run green | yes |
| C-007-13 | #152 | box + Actions | `bash tests/cycle-007/run-wh-build-ci-47687301848.sh 152` (run-claim.sh on the issue body); Actions test-dispatch already ran | exit 0 on box and Actions run green | yes |
| C-007-37 | #153 | box + Actions | `bash tests/cycle-007/run-wh-build-ci-47687301848.sh 153` (run-claim.sh on the issue body); Actions test-dispatch already ran | exit 0 on box and Actions run green | yes |
| C-007-38 | #154 | box + Actions | `bash tests/cycle-007/run-wh-build-ci-47687301848.sh 154` (run-claim.sh on the issue body); Actions test-dispatch already ran | exit 0 on box and Actions run green | yes |
| C-007-39 | #155 | box + Actions | `bash tests/cycle-007/run-wh-build-ci-47687301848.sh 155` (run-claim.sh on the issue body); Actions test-dispatch already ran | exit 0 on box and Actions run green | yes |
| C-007-40 | #156 | box + Actions | `bash tests/cycle-007/run-wh-build-ci-47687301848.sh 156` (run-claim.sh on the issue body); Actions test-dispatch already ran | exit 0 on box and Actions run green | yes |
| C-007-41 | #157 | box + Actions | `bash tests/cycle-007/run-wh-build-ci-47687301848.sh 157` (run-claim.sh on the issue body); Actions test-dispatch already ran | exit 0 on box and Actions run green | yes |
| C-007-42 | #158 | box + Actions | `bash tests/cycle-007/run-wh-build-ci-47687301848.sh 158` (run-claim.sh on the issue body); Actions test-dispatch already ran | exit 0 on box and Actions run green | yes |
| C-007-12 | #150 | GitHub (@build comment) | post `@build` on a test issue, wait 15 min | agent reply/PR linked | no: claim starts Dec 7 |
| C-007-43 | #159 | box + Terraform | terraform apply cursor_platform_workflow with Ken's personal key | apply succeeds, label starts agent | no: needs Ken's API key |
| C-007-44 | #160 | web + X | open the post and MLH pages, read terms; the sign-up part is Ken's | offer + terms confirmed, $0 second account | partial: read part yes, sign-up needs Ken |

Also in scope: the webhook's result=fail. build-ci run green, but "Run checks" set result=fail because tests/run-fixtures-negative-test.sh failed plus the known 4 cycle-003 Actions-only fails. Re-run on the box.

T1 done: 11 planned, 8 runnable now (+1 partial).


---

## T1 plan: webhook run build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687336649 (sha e75fa70, result=fail), 2026-12-06 PST

Open labeled issues with no T3 comment: #150–#160 (11), the same set as run 47687301848 (whose T3 never commented on the issues).
- #151–#158: re-run on the box with `bash tests/cycle-007/run-wh-build-ci-47687336649.sh 150 … 160`; pass = exit 0 and Actions label tested-pass agree.
- #150, #159, #160 (agent-test): check whether anything changed (date, key on the box); else HOLD.
- Webhook result=fail: run `tests/run-fixtures-negative-test.sh` at e75fa70 and at current HEAD.

T1 done: 11 planned, 8 runnable now.
---

## Webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687730281 (sha f6d09b6, result=fail), 2026-12-06 PST

No open claim issue lacks a T3 comment, so the plan is the webhook's fail only. The checks step failed on scripts/validate.sh (actionlint SC2016 in issue-ops-build.yml:106).

| Claim | Issue | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- | --- |
| C-005-09 | #80 | box | `bash scripts/run-claim.sh findings/cycle-005/claims/C-005-09.md` | prints "actionlint: 0 problems", exit 0 | yes |
| C-001-04 | #5 | box | `bash scripts/run-claim.sh findings/cycle-001/claims/C-001-04.md` | validate.sh exit 0 | yes |
| C-005-01 rescope | #83 | box | run-claim.sh on the #83 issue body | exit 0 | yes |

T1 done: 3 planned, 3 runnable now.


## Webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687848806 (sha cbacbbc, result=fail), 2026-12-06 PST

No open needs-test/agent-test/tested-* issue lacked a T3 comment, so this run plans only what the webhook names: the 8 claims that FAILed inside that build-ci run, plus scripts/validate.sh (the build-level fail: tests/validate-test.sh failed on SC2016 at .github/workflows/issue-ops-build.yml:106).

| Claim | Runs on | How | Pass when |
| --- | --- | --- | --- |
| validate.sh | box, current main | `bash scripts/validate.sh` | exit 0 |
| C-001-04 #5, C-001-11 #12, C-002-06 #25, C-006-06 #117, C-006-12 #123, C-007-36 #151, C-007-37 #153 | box, current main | `bash scripts/run-claim.sh tests/cycle-007/claims-from-issues/issue-N.md` via tests/cycle-007/run-wh-build-ci-47687848806.sh | exit 0; verdict must match the issue's label |
| C-005-09 #80 | box, current main | `bash scripts/run-claim.sh findings/cycle-005/claims/C-005-09.md` (the file build-ci runs; C-005-09 is also #91, a reused ID) | exit 0 |
