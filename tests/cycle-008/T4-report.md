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
