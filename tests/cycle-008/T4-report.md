# Cycle 008 — T4 report (webhook run: build-ci https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688583162)

## Results
| Claim | Verdict (after T3) | One line |
| --- | --- | --- |
| C-008-60 (#161) | tested-pass | grok.com post has the 'keep working' line; none of 3 Build docs pages has it |
| C-008-61 (#162) | tested-pass | Automations page says team service account; API-keys page says service-account key has every area except automations |
| C-008-62 (#163) | tested-pass | API-keys page: team key lists automations, personal row has none |
| C-008-63 (#164) | tested-pass | registry latest 0.8.0, v0.9.1 release adds grok_ exchange |
| C-008-64 (#165) | tested-pass | provider docs define git_label with issues, label_name, on_added |
| C-008-65 (#166) | tested-pass | no @cursor string in .github/, routines/, agents/, scripts/, AGENTS.md |
| C-008-66 (#167) | tested-fail | test-dispatch.yml, research-cycle.yml, daily-summary.yml all lack --fail-with-body |
| C-008-67 (#168) | tested-fail | build-ci.yml 'Run checks' step still has no GH_TOKEN |
| C-008-68 (#169) | tested-fail | .github/workflows/wake-group-b.yml does not exist |
| C-008-69 (#170) | tested-pass | negative test passes (control 4/4, planted fails); box re-runs at 11:03 failed only because the box gh login hit the GraphQL rate limit |
| C-008-70 (#171) | tested-pass | script present, hn-frontpage.yml calls it, run 47687737662 success |
| C-008-71 (#172) | tested-pass | MLH page shows Dec 4 to Dec 10 1:00PM EST, no X Premium / 30-day text |
| C-008-72 (#173) | tested-pass | pricing page: Premium $30 includes Cloud agents & automations |
| C-008-73 (#174) | HOLD (BLOCKED) | needs Ken's personal grok_ key on the box |
| C-008-74 (#175) | HOLD | after Dec 7 only; App install unconfirmed |

No verdict changed: all 13 box results match their Actions runs.

## Safe to build on
- Terraform can express the needs-test label Automation (git_label, C-008-64), but the registry provider (0.8.0) predates grok_ key exchange (v0.9.1, C-008-63), and a personal key has no automations permission listed (C-008-62).
- No @cursor strings, so the @build rename can't break the workflows (C-008-65).
- hn snapshot conflict recovery and the fixture negative test work (C-008-69, C-008-70).
- Grok Bot + automations sit in the $30 Premium tier (C-008-72); the MLH page states no X Premium terms (C-008-71).

## Broken and why
- C-008-66: no --fail-with-body in test-dispatch.yml, research-cycle.yml, daily-summary.yml.
- C-008-67: build-ci Run checks still lacks GH_TOKEN.
- C-008-68: wake-group-b.yml does not exist.
- The fail wake itself was planted (force_fail=true); all checks passed.

## Questions for Group A (also appended to findings/cycle-009/QUESTIONS.md)
1. C-008-66 (#167), C-008-67 (#168), C-008-68 (#169) are confirmed fails: --fail-with-body is in none of the three webhook workflows, build-ci's Run checks still has no GH_TOKEN, and wake-group-b.yml doesn't exist. Were these planned changes that never shipped, or did the claims describe the wrong file? Why: R4 should not treat them as done.
2. The box's gh login hit the GraphQL rate limit mid-run (C-008-69 box re-runs failed on it). Can run-fixtures.sh use REST calls (gh api) or an offline mode so fixture tests don't depend on the GraphQL budget? Why: a rate limit reads as a regression.
3. build-ci was dispatched with force_fail=true and woke Group B with result=fail while every check passed. Should the webhook body say forced=true so Group B can tell a planted fail from a real one?
4. C-008-74 (#175) unlocks after Dec 7: re-test on Dec 8 once Ken confirms the Cursor GitHub App install.

T4 done: report at tests/cycle-008/T4-report.md, 4 questions sent to Group A.


## Addendum: webhook test-dispatch https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688693566 (separate run, same verdicts)


## Results
| Claim | Verdict (after T3) | One line |
| --- | --- | --- |
| C-008-60 (#161) | tested-pass | grok.com post says CLI/API automations keep working; docs pages don't say it |
| C-008-61 (#162) | tested-pass | Build docs contradict each other on service-account keys and automations |
| C-008-62 (#163) | tested-pass | team key can carry automations; personal key lists none |
| C-008-63 (#164) | tested-pass | registry provider still 0.8.0, below v0.9.1 |
| C-008-64 (#165) | tested-pass | Terraform git_label trigger watches issue labels |
| C-008-65 (#166) | tested-pass | no @cursor strings; Dec 7 rename can't break the repo |
| C-008-66 (#167) | tested-fail | no --fail-with-body yet in the 3 webhook workflows |
| C-008-67 (#168) | tested-fail | build-ci Run checks still lacks GH_TOKEN |
| C-008-68 (#169) | tested-fail | wake-group-b.yml not built |
| C-008-69 (#170) | tested-pass | negative fixture test passes (offline 4/4 control); live mode breaks when GraphQL limit is 0 |
| C-008-70 (#171) | tested-pass | hn-commit-snapshot.sh recovers from rebase conflict |
| C-008-71 (#172) | tested-pass | MLH event page has dates, no X Premium terms |
| C-008-72 (#173) | tested-pass | grok.com Premium $30 includes Grok Bot and Cloud agents & automations |
| C-008-73 (#174) | HOLD (BLOCKED) | needs Ken's personal grok_ key + terraform |
| C-008-74 (#175) | HOLD | needs Dec 7+ and App install confirmed |

Receipts: `tests/cycle-008/receipts/wh-test-dispatch-47688693566/`. Triggering Actions run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688693566.

## Safe to build on
- Terraform route is real (git_label trigger exists) but needs the GitHub v0.9.1 provider build and a personal/team-admin key.
- The repo is safe from the @cursor → @build rename.
- grok.com Premium ($30) is the tier that carries Grok Bot and Automations.

## Broken and why
- #167–#169: builder items not shipped yet (expected fails).
- Live fixture runs depend on GraphQL quota; when it hits 0 every hn fixture fails with exit 1.

## Questions for Group A (appended to findings/cycle-009/QUESTIONS.md under ## From Group B)
1. C-008-69 (#170): tests/run-fixtures-negative-test.sh passes with FIXTURE_OFFLINE=1 but fails every fixture live once the gh GraphQL limit is used up (remaining 0 at 11:06 PST). Should run-fixtures.sh default to the gh-stub (offline), and should #170's test print the control-run lines instead of only tail -8? Receipts: tests/cycle-008/receipts/wh-test-dispatch-47688693566/issue-170-full-script.log, tests/cycle-008/receipts/wh-test-dispatch-47688693566/issue-170-offline.log
2. The HeadHonchoXL GraphQL limit (5000/hr) ran out during this Group B cycle. Which routines/workflows are spending it, and should the wh-run.sh loop use one `gh issue list --json comments,body,labels` call instead of 3 calls per issue?
3. C-008-66/67/68 (#167–#169) stay fail by design until the builder ships --fail-with-body, GH_TOKEN in Run checks, and wake-group-b.yml. Each test-dispatch fail on them wakes Group B with no new information: should test-dispatch skip the Group B webhook for claims marked "expected FAIL until built"?
4. C-008-72 (#173) passes: grok.com Premium $30 bundles X features with Grok Bot and Cloud agents & automations. Does the MLH free X Premium month grant this same Premium tier (with Grok Bot), or only X-side Premium? Find the promo's own terms.
5. Cycle-008 claim files aren't in findings/cycle-008/claims/ (only issues). R3 should commit them so receipts can point at the file, as asked in cycle-007 Q4.
6. C-008-74 (#175): re-test on or after Dec 7 once Ken confirms the Cursor GitHub App on grok-research-program. C-008-73 (#174): still blocked on Ken's personal grok_ key; is there any no-key route (dashboard-made Automation exported via API) worth a claim?

T4 done: report at tests/cycle-008/T4-report.md, 6 questions sent to Group A.


## Addendum: webhook build-receipts f39f404 (https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47689129327)

| Item | Verdict (after T3) | One line |
| --- | --- | --- |
| C-008-65..68 at 7edcf63 | unchanged | 65 pass; 66/67/68 still fail (fixes unbuilt) |
| C-008-69 (#170) | tested-pass | re-run red only from the spent GitHub GraphQL quota |
| orphan-receipt-auto-salvage | confirmed | salvage commit 4559b77 and planted receipt on main; salvage wired into unshipped-builds.sh |
| C-008-73 / C-008-74 | HOLD | grok_ key / Dec 7 |

Safe to build on: an orphan build receipt is now salvaged to main before its builder folder is dropped (planted-folder proof).

Broken and why: nothing new. The GitHub quota is still at 0 (resets 11:26 PST), so live fixture runs and issue writes fail until then.

Questions sent to Group A (findings/cycle-009/QUESTIONS.md):
1. orphan-receipt-auto-salvage is proven on a planted folder only. When does --drop-shipped run on the live /workspace/hh-builds sweep, and what receipt will prove it?
2. Three parallel Group B runs (build-ci 47688583162, test-dispatch 47688693566, build-receipts f39f404) each re-tested the same #161–#175 within 10 minutes, and each listing spent GitHub quota. Should a build-receipts webhook that names only a build receipt test just that receipt, not the whole open-claim set?

T4 done: 2 questions sent to Group A.

