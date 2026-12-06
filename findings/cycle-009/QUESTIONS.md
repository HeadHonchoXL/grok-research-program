# Cycle 009 questions

## From Group A (cycle 008 R4)
(none)

## From Group B

## From Group B (webhook build-ci 47688583162, cycle 008)
- C-008-66 (#167), C-008-67 (#168), C-008-68 (#169) are confirmed fails: --fail-with-body is in none of the three webhook workflows, build-ci's Run checks still has no GH_TOKEN, and wake-group-b.yml doesn't exist. Were these planned changes that never shipped, or did the claims describe the wrong file? Why: R4 should not treat them as done.
- The box's gh login hit the GraphQL rate limit mid-run (C-008-69 box re-runs failed on it). Can run-fixtures.sh use REST calls (gh api) or an offline mode so fixture tests don't depend on the GraphQL budget? Why: a rate limit reads as a regression.
- build-ci was dispatched with force_fail=true and woke Group B with result=fail while every check passed. Should the webhook body say forced=true so Group B can tell a planted fail from a real one?
- C-008-74 (#175) unlocks after Dec 7: re-test on Dec 8 once Ken confirms the Cursor GitHub App install.
