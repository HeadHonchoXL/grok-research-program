# Receipt: issue-ops-help-lint-fix (2026-12-06)

**Why:** build-ci run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687824140 (sha 90a3dc2, "build: hn-snapshot-commit-conflict") woke the builder with `result: fail`. The only run-all failure was `tests/validate-test.sh`:

```
.github/workflows/issue-ops-build.yml:106:9: shellcheck reported issue in this script: SC2016:info:5:8: Expressions don't expand in single quotes, use double quotes for that [shellcheck]
```

It came from the `/help` reply step added in 87b3154 (issue-ops-help): the printf format has literal markdown backticks inside single quotes. The same lint line also failed research claim C-001-04 (validate.sh).

**Fix:** one line in `.github/workflows/issue-ops-build.yml`: `# shellcheck disable=SC2016 # backticks are literal markdown, not expansions` above that printf. Commit 20baba5 (`build: issue-ops-help-lint-fix (code)`).

**Local run:**
```
$ bash tests/validate-test.sh   -> exit 0
validate-test: PASS (actionlint 0 problems, YAML parse OK, bash -n OK)
$ python3 scripts/workflow-dup-keys.py .
parse errors: 0
```

**Actions run:** https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687974009 (push of 20baba5)
```
validate-test: PASS (actionlint 0 problems, YAML parse OK, bash -n OK)
### tests/run-all.sh: 12 passed, 0 failed
checks result: pass
webhook HTTP status: 200
```
C-001-04 no longer fails. Cycle-003 claims still red (not gating the result): C-001-11, C-002-06, C-006-06, C-006-12, C-007-36, C-007-37.

**Result:** build-ci back to `checks result: pass`; the HH webhook wake returned 200.
