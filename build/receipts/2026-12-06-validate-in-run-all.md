# Receipt: validate-in-run-all

Date: 2026-12-06 (Pacific)
Item: validate-in-run-all
Code commit: 88bf13b `build: validate-in-run-all (code)` — adds `tests/validate-test.sh`, picked up by `tests/run-all.sh` with no workflow edit.

## What it does
Runs `scripts/validate.sh` (actionlint + shellcheck, YAML parse, `bash -n`) as a run-all test. A lint break now shows in the build-ci test table as `tests/validate-test.sh | FAIL` by name, not only as claim C-001-04 inside cycle-003. On failure the actionlint/shellcheck/parse problem lines are written to `$GITHUB_STEP_SUMMARY`.

## Run on Actions (pass path)
- build-ci run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686947414 (conclusion: success; jobs build-ci + fixture-dispatch success)
- Log lines:
  - `########## tests/validate-test.sh ##########`
  - `validate-test: PASS (actionlint 0 problems, YAML parse OK, bash -n OK)`
  - summary table row: `| tests/validate-test.sh | PASS | 0 | 1s |`
  - `checks result: pass`
  - `webhook HTTP status: 200` (this builder run was woken by that POST)

## Run locally (fail path, planted)
Command (in a throwaway detached worktree): planted `.github/workflows/zz-planted.yml` with an inline `${{ github.event.issue.title }}` and an unknown step key `bogus`, then
`GITHUB_STEP_SUMMARY=$t/sum.md bash tests/validate-test.sh`

Result: exit 1, `validate-test: FAIL (4 problem lines)`, and the summary file got:
```
### validate-test: FAIL (4 problem lines)
.github/workflows/zz-planted.yml:6:23: "github.event.issue.title" is potentially untrusted. ... [expression]
.github/workflows/zz-planted.yml:7:9: unexpected key "bogus" for step to run shell command. ... [syntax-check]
Traceback (most recent call last):
AttributeError: 'str' object has no attribute 'keys'
```
Worktree removed afterwards.

## Learned
The YAML-parse part of `validate.sh` crashes with a Python traceback on a malformed workflow instead of naming the file, so the summary shows a bare traceback. New backlog item: validate-parse-names-file.
