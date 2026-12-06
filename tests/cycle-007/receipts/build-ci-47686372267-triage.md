# build-ci 47686372267 triage (webhook result=fail, sha 444db49)

Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686372267
Run conclusion: success (job green; checks step set result=fail)

## Actions log: failing lines
^[[36;1mecho "checks result: $result"^[[0m
C-001-01 PASS (exit 0)
C-001-02 PASS (exit 0)
C-001-03 PASS (exit 0)
C-001-04 FAIL (exit 1)
C-001-05 PASS (exit 0)
C-001-06 PASS (exit 0)
C-001-07 PASS (exit 0)
C-001-08 PASS (exit 0)
C-001-09 PASS (exit 0)
C-001-10 PASS (exit 0)
C-001-11 FAIL (exit 4)
C-001-12 PASS (exit 0)
C-001-13 PASS (exit 0)
C-001-15 PASS (exit 0)
C-002-01 PASS (exit 0)
C-002-02 PASS (exit 0)
C-002-03 PASS (exit 0)
C-002-04 PASS (exit 0)
C-002-05 PASS (exit 0)
C-002-06 FAIL (exit 1)
C-002-07 PASS (exit 0)
C-002-08 PASS (exit 0)
C-002-09 PASS (exit 0)
C-002-10 PASS (exit 0)
C-002-11 PASS (exit 0)
C-004-01 PASS (exit 0)
C-004-02 PASS (exit 0)
C-004-03 PASS (exit 0)
C-004-04 PASS (exit 0)
C-004-05 PASS (exit 0)
C-004-06 PASS (exit 0)
C-004-07 PASS (exit 0)
C-004-08 PASS (exit 0)
C-004-09 PASS (exit 0)
C-004-10 PASS (exit 0)
C-004-11 PASS (exit 0)
C-004-12 PASS (exit 0)
C-004-13 PASS (exit 0)
C-004-14 PASS (exit 0)
C-004-15 PASS (exit 0)
C-004-16 PASS (exit 0)
C-005-01 PASS (exit 0)
C-005-02 PASS (exit 0)
C-005-03 PASS (exit 0)
C-005-04 PASS (exit 0)
C-005-05 PASS (exit 0)
C-005-06 PASS (exit 0)
C-005-07 PASS (exit 0)
C-005-08 PASS (exit 0)
C-005-09 FAIL (exit 1)
C-006-01 PASS (exit 0)
C-006-02 PASS (exit 0)
C-006-03 PASS (exit 0)
C-006-04 PASS (exit 0)
C-006-05 PASS (exit 0)
C-006-06 FAIL (exit 3)
C-006-07 PASS (exit 0)
C-006-08 PASS (exit 0)
C-006-09 PASS (exit 0)
C-006-11 PASS (exit 0)
C-006-12 FAIL (exit 1)
C-006-20 PASS (exit 0)
C-006-21 PASS (exit 0)
C-006-22 PASS (exit 0)
C-006-23 PASS (exit 0)
checks result: fail

## Box re-run 2026-12-06 10:39 PST
### C-001-04
```
tests/cycle-006/run.sh OK
tests/cycle-007/run.sh OK
RESULT: PASS
exit=0
```
### C-001-11
```
https://github.com/HeadHonchoXL/grok-research-program owner=HeadHonchoXL
RESULT: PASS
exit=0
```

Read: both claims pass on the box (their stated environment). The Actions fails are runner-environment (no box gh login for C-001-11 exit 4; C-001-04 in the runner), same pattern triaged in tests/cycle-004/receipts/build-ci-*-triage.md and tests/cycle-005/receipts/build-ci-47658234527-recheck.log. No verdict change.
