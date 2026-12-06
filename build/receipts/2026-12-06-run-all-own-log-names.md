# run-all-own-log-names (2026-12-06)

Woken by build-ci pass on c05db0f (run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47689358205, "Cycle 008: T3 note, label edits blocked by GitHub API rate limit").

## What changed
- `tests/run-all.sh` now also writes its PASS/FAIL table to `build/logs/run-all-<sha7>-<pid>.md` and prints `run-all table: <path>`. Each builder run quotes its own file instead of a shared `/tmp/runall.log`.
- New `.gitignore` with `build/logs/`, so those files never get committed.
- On Actions the table still goes to `$GITHUB_STEP_SUMMARY` the same way as before.

## Run (local, worktree /workspace/hh-builds/run-all-own-log-names at 0388992)
```
for i in 1 2; do FIXTURE_OFFLINE=1 bash tests/run-all.sh > /tmp/ra-c05d-$i.out 2>&1; done
run 1 exit 1
### tests/run-all.sh: 15 passed, 1 failed
run-all table: build/logs/run-all-0388992-961334.md
run 2 exit 1
### tests/run-all.sh: 15 passed, 1 failed
run-all table: build/logs/run-all-0388992-966308.md
```
Two back-to-back runs wrote two separate files. `git status` shows neither one (gitignored).

Table from run 1 (`build/logs/run-all-0388992-961334.md`):

### tests/run-all.sh: 15 passed, 1 failed

| script | result | exit | time |
|---|---|---|---|
| `tests/bump-look-at-test.sh` | PASS | 0 | 0s |
| `tests/ci-fail-reasons-test.sh` | PASS | 0 | 0s |
| `tests/close-built-look-at-test.sh` | PASS | 0 | 2s |
| `tests/dead-keyword-swap-test.sh` | PASS | 0 | 0s |
| `tests/fixture-copiers-test.sh` | PASS | 0 | 0s |
| `tests/fixtures-offline-test.sh` | PASS | 0 | 1s |
| `tests/issue-ops-keyword-test.sh` | PASS | 0 | 0s |
| `tests/push-race-test.sh` | FAIL | 1 | 1s |
| `tests/run-fixtures-negative-test.sh` | PASS | 0 | 1s |
| `tests/run-fixtures-regex-test.sh` | PASS | 0 | 0s |
| `tests/salvage-receipt-test.sh` | PASS | 0 | 1s |
| `tests/unshipped-builds-test.sh` | PASS | 0 | 1s |
| `tests/validate-test.sh` | PASS | 0 | 1s |
| `tests/workflow-dup-keys-test.sh` | PASS | 0 | 0s |
| `tests/would-close-handler-test.sh` | PASS | 0 | 1s |
| `tests/run-fixtures.sh` | PASS | 0 | 0s |

The one FAIL, `tests/push-race-test.sh` ("47686518794 not flagged"), happens before this change and is not caused by it. The box's GitHub REST quota was 0/5000 at wake time (resets 11:26 AM PT), so the test's gh run-log lookup returned nothing. build-ci on Actions has its own token and gives the real result.

## Actions
Pushing this commit starts build-ci.yml, which runs run-all.sh on the runner and POSTs the result back to the HH builder webhook. I didn't run `gh workflow run` because the box's REST quota is exhausted.
