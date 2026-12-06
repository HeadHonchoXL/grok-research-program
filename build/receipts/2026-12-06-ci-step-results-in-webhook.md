# Receipt: ci-step-results-in-webhook

Date: 2026-12-06 (PT)
Woken by: hn-new-story webhook (run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688311413)

## What changed
- `.github/workflows/build-ci.yml`: the "Run checks" step now tracks each check on its own (validate, cycle003, dupkeys, run_all, hn_fixture), derives `result` from them, writes a "build-ci checks" table to `$GITHUB_STEP_SUMMARY`, and outputs `checks` as JSON.
- The run-all step tees its output to /tmp/run-all.out so `hn_fixture` is read from the `PASS|FAIL tests/hn-*|tests/run-fixtures*` lines.
- The HH webhook body now carries `checks: {...}` and the step logs `webhook body checks: ...`.

## Local checks
- `bash tests/validate-test.sh` -> `validate-test: PASS (actionlint 0 problems, YAML parse OK, bash -n OK)`
- `python3 scripts/workflow-dup-keys.py .` -> 23 files, 0 duplicates, 0 parse errors

## Actions run
PENDING (filled in after push)
