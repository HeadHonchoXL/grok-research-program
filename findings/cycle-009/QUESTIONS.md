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
