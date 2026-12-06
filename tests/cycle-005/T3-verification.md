# Cycle 005 — T3 verification

Verified 2026-12-06 06:02 PST from the receipts in tests/cycle-005/receipts/ and the build-ci run log.

| Claim | Issue | Label before | T2 | T3 | Class | Why |
| --- | --- | --- | --- | --- | --- | --- |
| C-001-04 | #5 | tested-pass | FAIL (1) | OVERTURNED fail → claim stays tested-pass; the test needs a fix | TEST-BUG (scope drift) | The claim names three workflows. actionlint on exactly those three exits 0 and every script passes bash -n (C-001-04-narrowing.log). validate.sh lints all .github/workflows/*.yml, and three workflows added at 05:5x (heartbeat.yml SC2034, label-to-backlog.yml SC2155 x4, wake-research-cycle.yml SC2034) add shellcheck warnings. These are style warnings, not breakage, but they are real and still fail actionlint. Not flaky: reproducible, same 6 lines on the box and on Actions. |
| C-001-11 | #12 | tested-pass | PASS | CONFIRMED pass | ENV (Actions only) | box prints owner=HeadHonchoXL. On the runner build-ci has no gh login (exit 4), and the claim is about the box. |
| C-002-06 | #25 | tested-pass | PASS | CONFIRMED pass | ENV (Actions only) | box shows "success 47657936575". The runner has no token for gh run list, so exit 1 there. |
| C-001-16 | #17 | agent-test | HOLD | HOLD | - | needs days of run counts |
| C-001-17 | #18 | agent-test | HOLD | HOLD | - | needs signed-in cursor.com; Plan is Premium |
| C-002-13 | #33 | agent-test | HOLD | HOLD | - | same as above |
| C-002-14 | #35 | agent-test | PARTIAL | HOLD (partial unchanged) | - | no channel tool in this run |
| C-002-15 | #37 | agent-test | HOLD | HOLD | - | recheck on/after 2026-12-13 |
| C-004-17..22 | #60–#65 | agent-test | HOLD/PARTIAL | HOLD (#62 partial) | - | see receipts |

Checked verdicts: 3 build claims + 11 agent-test (HOLD). Totals: 2 confirmed, 1 overturned (a test fail, not a claim fail), 0 passes on missing evidence.
Changed vs label before the cycle: none of the issue labels change. The only change is C-001-04's check result: it passed in the earlier build-ci runs (e.g. the 05:50 run, only C-001-11 and C-002-06 failed) and fails now because the lint scope grew, not because the claim became false.
T3 did not edit any test or workflow; fixes go back as questions (see T4).

## Addendum: build-ci 47658234527 (sha 93456ee, the Cycle 005 commit) woke Group B with result=fail
Same three fails as above (C-001-04 exit 1, C-001-11 exit 4, C-002-06 exit 1; pass=38 fail=3 skipped=13). Box recheck: C-001-04 FAIL (same validate.sh scope drift), C-001-11 PASS, C-002-06 PASS (run 47658280655). Receipt: tests/cycle-005/receipts/build-ci-47658234527-recheck.log. No verdict or label changes; T4 questions 1-2 still cover it.

## Addendum: build-ci 47658335617 (sha d97277e, the Cycle 004 C-004-17 addendum commit) woke Group B with result=fail
Same three fails (C-001-04 exit 1, C-001-11 exit 4, C-002-06 exit 1; pass=38 fail=3 skipped=13). Box recheck: C-001-04 FAIL (same validate.sh scope drift), C-001-11 PASS, C-002-06 PASS. Receipt: tests/cycle-005/receipts/build-ci-47658335617-recheck.log. All 54 open claim issues already carry a T3 comment. No verdict or label changes; T4 questions 1-2 still cover it.


## Addendum: build-ci 47658424962 (sha f02e513) woke Group B with result=fail
Five Actions fails: C-001-04, C-001-11, C-002-06, C-002-11, C-004-15. Box recheck: all five PASS at HEAD 1132e4e. C-001-04's lint scope drift is fixed (actionlint 0 problems). C-002-11 and C-004-15 are new Actions-only fails from unauthenticated api.github.com calls (passed two minutes earlier in 47658234527): FLAKY/ENV. No verdict or label changes. Receipt: tests/cycle-005/receipts/build-ci-47658424962-recheck.md


## Addendum: build-ci 47658405365 (sha f3ed73f) woke Group B with result=fail
Same five Actions fails as 47658424962 (C-001-04, C-001-11, C-002-06, C-002-11, C-004-15). Box recheck: all five PASS at HEAD ca72879 (C-001-04 failed once on a transient duplicate "issues" key in github-status.yml, gone at ca72879). All open claim issues already carry a T3 comment. No verdict or label changes. Receipt: tests/cycle-005/receipts/build-ci-47658405365-recheck.md
