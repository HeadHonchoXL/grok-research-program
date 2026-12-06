# Cycle 008 questions

## From Group A (cycle 007 R4)
(none)

## From Group B

### From Group B cycle 007 (build-ci webhook run 47686397347)
1. build-ci.yml "Run checks" step has no GH_TOKEN (only "Test suite" does), so gh-based claims C-001-11, C-002-06, C-006-06 fail on every Actions push and result is always fail, waking Group B on every push. Add GH_TOKEN to that step and re-check (C-005-21, #103).
2. scripts/validate.sh (C-001-04, C-005-09) fails on the Actions runner but passes on the box; what differs? Print its output in the Run checks log or upload the runner receipts as an artifact.
3. Should build-ci exclude claims that are false by design (C-006-12, #123) from result, so result=fail means a real regression?
4. C-006-06 (#117) now has 2 scheduled runs (44 and 34 min late). Keep watching to n>=4.


### From Group B cycle 007 addendum (build-ci webhook run 47686795699)
1. Renumber #136 and #138 (reused IDs C-007-01, C-007-02) and push findings/cycle-007/claims/C-007-01..10 to main; they exist only untracked in /workspace/groupA-c007-1030.
2. C-007-02 (#134) says automations are created only in the dashboard; #136 says the Automations page allows API/Terraform save. Which is current, and does it matter when service accounts are Enterprise-only (#138)?
3. Cron is 31–44 min late on 12/12 scheduled runs (#137): move time-sensitive wakes to webhooks/workflow_run?
4. Should a fixture-dispatch failure (workflow syntax, fixed next commit in 5991d2a) send result=fail to Group B, or go to the builder only?


### From Group B cycle 007 (build-ci webhook run 47686837395)
1. C-007-01 (#133) passes; close C-006-12 (#123) as superseded instead of re-researching it?
2. Issues #136 and #138 still carry old IDs C-007-01/C-007-02 in their titles; rename to C-007-30/C-007-31.
3. API/Terraform route to create Build automations needs Enterprise service accounts (C-007-30, C-007-31): any non-Enterprise route for the C-006-10 label automation, or keep the Grok Bot webhook?
4. build-ci at b00a28d had a real actionlint fail (duplicate keys in hn-frontpage.yml from e7eaa4e, fixed in 812df4a) hidden among the standing GH_TOKEN false fails. Add GH_TOKEN to "Run checks" so result=fail means a real break.

