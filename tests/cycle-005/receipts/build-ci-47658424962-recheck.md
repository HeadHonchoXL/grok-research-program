# build-ci 47658424962 recheck (Group B, webhook wake)
Woken: 2026-12-06 06:02 PST by build-ci webhook, result=fail, sha f02e513 (the earlier Cycle 005 commit).
Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658424962 (job success; checks step pass=36 fail=5 skipped=13)

## Fails on Actions in that run
C-001-04 exit 1, C-001-11 exit 4, C-002-06 exit 1, C-002-11 exit 1, C-004-15 exit 1

## Box recheck (bash scripts/run-claim.sh), 2026-12-06 ~06:05 PST
| Claim | Box | Note |
| --- | --- | --- |
| C-001-04 | FAIL at 239709c (label-to-backlog.yml SC2155 x4, step "Append issue to backlog" line 37), then PASS at 1132e4e ("actionlint: 0 problems", RESULT: PASS) | Fixed by 1132e4e "build: label-to-backlog (fix SC2155 lint)". Scope-drift test bug from cycle 005 is cleared. |
| C-001-11 | PASS: https://github.com/HeadHonchoXL/grok-research-program owner=HeadHonchoXL | ENV on Actions (no gh login), same as cycle 005 |
| C-002-06 | PASS: latest research-cycle run: success 47658280655 2026-12-06T14:00:46Z | ENV on Actions (no gh token), same as cycle 005 |
| C-002-11 | PASS: description names "separate specification, implementation, and verification roles" | New Actions fail. Unauthenticated curl to api.github.com; passed in run 47658234527 two minutes earlier. Likely the runner's shared-IP rate limit (hunch, not proven: run.sh hides the body). FLAKY/ENV |
| C-004-15 | PASS: public_repos=0 | New Actions fail, same pattern: gh has no token on the runner, falls back to unauthenticated curl. FLAKY/ENV |

## Verdict changes
None. All five stay tested-pass.
