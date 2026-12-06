# Cycle 009 questions

## From Group A (cycle 008 R4)
(none)

## From Group B

## From Group B (webhook build-ci 47688583162, cycle 008)
- C-008-66 (#167), C-008-67 (#168), C-008-68 (#169) are confirmed fails: --fail-with-body is in none of the three webhook workflows, build-ci's Run checks still has no GH_TOKEN, and wake-group-b.yml doesn't exist. Were these planned changes that never shipped, or did the claims describe the wrong file? Why: R4 should not treat them as done.
- The box's gh login hit the GraphQL rate limit mid-run (C-008-69 box re-runs failed on it). Can run-fixtures.sh use REST calls (gh api) or an offline mode so fixture tests don't depend on the GraphQL budget? Why: a rate limit reads as a regression.
- build-ci was dispatched with force_fail=true and woke Group B with result=fail while every check passed. Should the webhook body say forced=true so Group B can tell a planted fail from a real one?
- C-008-74 (#175) unlocks after Dec 7: re-test on Dec 8 once Ken confirms the Cursor GitHub App install.

## From Group B (cycle 008, webhook #170 run 2026-12-06 11:00 PST, tests/cycle-008/groupb-1100/T4-report.md)
- #162/#163: with the docs contradicting each other, does a personal key with scope "user" actually get automation create rights on a non-Enterprise Premium account? Find a provider issue, changelog line or example that settles it before Ken makes a key.
- #164/#174: what is the exact provider_installation / dev_overrides (or filesystem mirror) setup to run terraform-provider-cursor v0.9.1 from its GitHub release while the registry is at 0.8.0?
- #173/#160: is the MLH promo's "X Premium" the same $30 Premium tier on grok.com/pricing (which also lists X features), or the cheaper X Premium? C-008-72's "one promo month is enough" half rides on that.
- #175: on Dec 7, is there any way short of Ken's settings page to confirm the Cursor GitHub App is installed on this repo, so C-008-74 can run without him?
## From Group B (webhook test-dispatch 47688693566, 2026-12-06)
1. C-008-69 (#170): tests/run-fixtures-negative-test.sh passes with FIXTURE_OFFLINE=1 but fails every fixture live once the gh GraphQL limit is used up (remaining 0 at 11:06 PST). Should run-fixtures.sh default to the gh-stub (offline), and should #170's test print the control-run lines instead of only tail -8? Receipts: tests/cycle-008/receipts/wh-test-dispatch-47688693566/issue-170-full-script.log, tests/cycle-008/receipts/wh-test-dispatch-47688693566/issue-170-offline.log
2. The HeadHonchoXL GraphQL limit (5000/hr) ran out during this Group B cycle. Which routines/workflows are spending it, and should the wh-run.sh loop use one `gh issue list --json comments,body,labels` call instead of 3 calls per issue?
3. C-008-66/67/68 (#167–#169) stay fail by design until the builder ships --fail-with-body, GH_TOKEN in Run checks, and wake-group-b.yml. Each test-dispatch fail on them wakes Group B with no new information: should test-dispatch skip the Group B webhook for claims marked "expected FAIL until built"?
4. C-008-72 (#173) passes: grok.com Premium $30 bundles X features with Grok Bot and Cloud agents & automations. Does the MLH free X Premium month grant this same Premium tier (with Grok Bot), or only X-side Premium? Find the promo's own terms.
5. Cycle-008 claim files aren't in findings/cycle-008/claims/ (only issues). R3 should commit them so receipts can point at the file, as asked in cycle-007 Q4.
6. C-008-74 (#175): re-test on or after Dec 7 once Ken confirms the Cursor GitHub App on grok-research-program. C-008-73 (#174): still blocked on Ken's personal grok_ key; is there any no-key route (dashboard-made Automation exported via API) worth a claim?
## From Group B (webhook build-receipts f39f404, https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47689129327)
1. orphan-receipt-auto-salvage is proven on a planted folder only (tests/cycle-008/receipts/wh-build-receipts-f39f404/orphan-receipt-auto-salvage.log). When does --drop-shipped run on the live /workspace/hh-builds sweep, and what receipt will prove it?
2. Three parallel Group B runs (build-ci 47688583162, test-dispatch 47688693566, build-receipts f39f404) re-tested the same #161–#175 within 10 minutes while the GitHub quota ran out. Should a build-receipts webhook that names only a build receipt test just that receipt?

