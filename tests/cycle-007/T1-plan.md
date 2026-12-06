# Cycle 007 — T1 test plan

Cycle 007 has no claims yet (findings/cycle-007/claims/ is empty), and every open needs-test / agent-test / tested-pass / tested-fail issue already has a T3 comment. This run was woken by build-ci webhook (sha 6fcd246, result=fail, https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686397347), so the plan is to re-run, on the box, the 6 claims that failed inside that Actions run and decide whether each fail is the claim or the CI environment.

| Claim | Issue | Runs on | How | Pass when | Runnable now? |
| --- | --- | --- | --- | --- | --- |
| C-001-04 | (closed) | box | `bash scripts/run-claim.sh findings/cycle-001/claims/C-001-04.md` | exit 0, "actionlint: 0 problems" | yes |
| C-001-11 | (closed) | box | `bash scripts/run-claim.sh findings/cycle-001/claims/C-001-11.md` | exit 0, prints repo url + owner | yes |
| C-002-06 | #25 | box | `bash scripts/run-claim.sh findings/cycle-002/claims/C-002-06.md` | exit 0, latest research-cycle run success | yes |
| C-005-09 | #80 | box | `bash scripts/run-claim.sh findings/cycle-005/claims/C-005-09.md` | exit 0, "actionlint: 0 problems" | yes |
| C-006-06 | #117 | box | `bash scripts/run-claim.sh findings/cycle-006/claims/C-006-06.md` | exit 0, every scheduled run ≥10 min late | yes |
| C-006-12 | #123 | box | `bash scripts/run-claim.sh findings/cycle-006/claims/C-006-12.md` | exit 0 (expected fail, already tested-fail) | yes |

Receipt must contain: the claim's raw output and RESULT line, saved under `tests/cycle-007/receipts/wh-build-ci-47686397347/<id>-box.log`.
