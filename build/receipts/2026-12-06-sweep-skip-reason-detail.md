# sweep-skip-reason-detail (2026-12-06)

Woken by: `hn-new-story` webhook ("The bitter lesson for agent memory", run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688377636).

## What changed
`scripts/unshipped-builds.sh --ship`:
- SKIP lines now name the dirty tracked files and why (`N non-data file(s)` or `only data/ dirty but Xm old, under 60m`).
- When a folder's only dirty tracked files are `data/*` and it is at least `UNSHIPPED_DATA_RESET_MIN_AGE` minutes old (default 60), it prints `sweep: RESET <slug> ... git checkout -- data/ [files]` and ships it through `scripts/ship-build.sh`.

## Runs (local, on this box)
```
$ SHIP_DRY=1 bash scripts/unshipped-builds.sh --ship
sweep: SKIP keywords-from-issue-ops (1 uncommitted tracked files: scripts/issue-ops-keyword.sh; 1 non-data file(s))
sweep: RESET zz-sweep-data-fixture (only data/ snapshots dirty, 90m old >= 60m): git checkout -- data/ [data/heartbeat.log]
  ship-build: tests/validate-test.sh PASS
  ship-build: tests/workflow-dup-keys-test.sh PASS
  ship-build: gate green, SHIP_DRY=1 so not pushing (1 commits ahead)
sweep: SHIPPED zz-sweep-data-fixture (SHIP_DRY=1, not pushed)
sweep: shipped 1, refused 0, skipped 1
```
Fresh data edit on the same fixture:
```
sweep: SKIP zz-sweep-data-fixture (1 uncommitted tracked files: data/heartbeat.log; only data/ dirty but 0m old, under 60m)
```
`zz-sweep-data-fixture` was a throwaway worktree (one commit backdated 90m + a dirty data/heartbeat.log); removed after the run, never pushed.

## Finding
keywords-from-issue-ops is stuck because its dirty file is a **deleted** `scripts/issue-ops-keyword.sh` (not a data snapshot), so the data reset correctly leaves it alone. New backlog item `sweep-stale-deleted-file` covers it.

## Status
Tested locally (both branches). Actions: build-ci runs on this push (`tests/validate-test.sh`, shellcheck clean).
