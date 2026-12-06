# Cycle 001 — T2 results

Ran at: 2026-12-04 21:49 PST  ·  Where: box (`bash tests/cycle-001/run.sh`)  ·  Raw: `results.tsv`, `receipts/`

| Claim | Verdict | Exit | Receipt |
| --- | --- | --- | --- |
| C-001-01 | PASS | 0 | receipts/C-001-01.log |
| C-001-02 | PASS | 0 | receipts/C-001-02.log |
| C-001-03 | PASS | 0 | receipts/C-001-03.log |
| C-001-04 | PASS | 0 | receipts/C-001-04.log (also receipts/validate.log) |
| C-001-05 | PASS | 0 | receipts/C-001-05.log |
| C-001-06 | PASS | 0 | receipts/C-001-06.log |
| C-001-07 | PASS | 0 | receipts/C-001-07.log |
| C-001-08 | PASS | 0 | receipts/C-001-08.log |
| C-001-09 | PASS | 0 | receipts/C-001-09.log |
| C-001-10 | PASS | 0 | receipts/C-001-10.log |
| C-001-11 | PASS after rewrite | 0 | first box FAIL (no login) and first Actions FAIL (token 403) were test-design/bottleneck; rewritten claim passes on box and Actions, see github-live.md |
| C-001-12 | PASS | 0 | receipts/C-001-12.log |
| C-001-13 | PASS | 0 | receipts/C-001-13.log |
| C-001-14 | PASS | 0 | github-live.md (run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47632232940) |
| C-001-15 | PASS | 0 | receipts/C-001-15.log |
| C-001-16 | not run | – | needs live routines |
| C-001-17 | not run | – | needs GitHub account + Grok Build |

Totals (2026-12-06 update): 15 pass, 0 fail, 2 not run (C-001-16, C-001-17). The first box run on 2026-12-04 was 13 pass / 1 fail / 3 not run.

Extra runs on the box (receipts in `receipts/`):
- `validate.log`: actionlint v1.7.12 with shellcheck 0.11.0, 0 problems on all 3 workflows.
- `validate-fresh-runner-sim.log`: validate.sh in a scratch copy with no actionlint on PATH downloads the official binary and still reports 0 problems (what a GitHub runner will do for C-001-04).
- `workflow-sim.log`: the research-cycle "find latest cycle" step and the test-dispatch run step (claim body piped on stdin), run locally.
