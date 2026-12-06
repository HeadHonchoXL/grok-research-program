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

