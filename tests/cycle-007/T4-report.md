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
