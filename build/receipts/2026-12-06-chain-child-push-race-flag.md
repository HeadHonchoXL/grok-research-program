# chain-child-push-race-flag (2026-12-06)

**What:** `scripts/build-chain.sh` now checks each failed child run's log (`gh run view <id> --log-failed`) for `[rejected]` / `[remote rejected]`. A hit marks that row `push-race` instead of `failure` in `data/chain-last.md` and in the chain webhook `children`. If the only non-success rows are push races, Overall is `push-race` (not `failure`) and the script exits 0. `CHAIN_FORCE_PUSH_RACE=1` treats every failed child as a race (test switch).

**Why:** the chain that woke this run (https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686505252) went red because github-status run 47686518794 lost its push (`! [remote rejected] main -> main (cannot lock ref ...)`), not because the status fetch broke. Its fixture-dispatch FAIL was the old expect line (`seen-again webhook HTTP status: 200`) checked out before 6dc64b8 changed it; it passes now.

## Test (local)
```
$ bash tests/push-race-test.sh
PASS: 47686518794 (rejected push) -> push-race
PASS: 47686521192 (clean) -> not push-race
exit=0
```
(`tests/push-race-test.sh` is picked up by `tests/run-all.sh` on every build-ci run.)

## Real chain run
Code commit ba52cd3, then `gh workflow run build-chain.yml --ref main` → https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686716809

A real race happened on this run; hn-frontpage lost its push and was flagged:
```
hn-frontpage.yml run 47686729300: failure is a lost push ([rejected] in log) -> push-race
- Overall: push-race
| github-status.yml | .../runs/47686727166 | completed | success | 15s |
| hn-frontpage.yml  | .../runs/47686729300 | completed | push-race | 9s |
| repo-pulse.yml    | .../runs/47686731337 | completed | success | 11s |
| fixture-dispatch  | .../runs/47686770018 | completed | PASS | 21s |
webhook body: "conclusion": "push-race", children[hn-frontpage].conclusion = "push-race"
webhook HTTP status: 200
```

**Still red:** the parent run's own "Commit chain result" step failed: `git pull --rebase` hit a conflict on `data/chain-last.md` (`error: could not apply 5f15996... data: build-chain result`) because another chain run committed the same file. Logged as a backlog item (chain-commit-conflict).
