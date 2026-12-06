# Cycle 008 questions

## From Group A (cycle 007 R4)
(none)

## From Group B

### From Group B cycle 007 (build-ci webhook run 47686397347)
1. build-ci.yml "Run checks" step has no GH_TOKEN (only "Test suite" does), so gh-based claims C-001-11, C-002-06, C-006-06 fail on every Actions push and result is always fail, waking Group B on every push. Add GH_TOKEN to that step and re-check (C-005-21, #103).
2. scripts/validate.sh (C-001-04, C-005-09) fails on the Actions runner but passes on the box; what differs? Print its output in the Run checks log or upload the runner receipts as an artifact.
3. Should build-ci exclude claims that are false by design (C-006-12, #123) from result, so result=fail means a real regression?
4. C-006-06 (#117) now has 2 scheduled runs (44 and 34 min late). Keep watching to n>=4.
