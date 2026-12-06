# Receipt: ci-tests-dir-runner

Date: 2026-12-06 (America/Los_Angeles)
Woken by: `event-ask` webhook (issue #109, query `"bitter lesson"`, 8 hits, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685595021). The top item (look-at-the-bitter-lesson) was being finished live by another builder run, so this run took the next items.

## What was built
- `tests/run-all.sh`: runs every `tests/*-test.sh`, `tests/run-*.sh` and `tests/hn-*.sh` (skips thin wrappers that just `exec` run-fixtures.sh, so the suite runs once), prints `PASS/FAIL <script>` per script, writes a table to `$GITHUB_STEP_SUMMARY`, exits 1 if any script fails. A new test is now a one-file drop.
- `build-ci.yml`: the two per-script steps (HN fixture suite, bump-look-at test) are replaced by one "Test suite" step (`id: tests`); "Run checks" fails the result when it fails.
- Also landed the lost receipt for **seen-again-bump-in-workflow** (code shipped earlier, receipt/backlog commit 8d57466 never reached main): `build/receipts/2026-12-06-seen-again-bump-in-workflow.md`.

## Commands
```
GITHUB_STEP_SUMMARY=/tmp/hh-runall-summary.md bash tests/run-all.sh   # local: exit 0, 2 passed
git push origin HEAD:main   # 839bae3 build: ci-tests-dir-runner (code) -> starts build-ci
```

## Actions run
https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685771977 — success. Log:
```
SKIP tests/hn-notify-fixture.sh (wrapper for run-fixtures.sh)
PASS tests/bump-look-at-test.sh (exit 0, 1s)
PASS tests/run-fixtures.sh (exit 0, 2s)
### tests/run-all.sh: 2 passed, 0 failed
| `tests/bump-look-at-test.sh` | PASS | 0 | 1s |
| `tests/run-fixtures.sh` | PASS | 0 | 2s |
checks result: pass
webhook HTTP status: 200
```
