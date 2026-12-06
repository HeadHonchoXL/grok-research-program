# Receipt: sweep-stale-deleted-file

Date: 2026-12-06 (Pacific), HH builder run woken by build-ci pass on 8082663 (run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688444683).

## What shipped
- `scripts/unshipped-builds.sh`: new `on_main_files` check and `--drop-shipped` flag (implies `--ship`).
  - A folder that would SKIP forever for non-data dirty files, is at least `UNSHIPPED_DROP_MIN_AGE` minutes old (default 60), and whose work is already on origin/main prints `sweep: DROP-CANDIDATE <slug> (already on main: <files>)`.
  - "On main" = its receipt `build/receipts/*-<slug>.md` on main, files from `build: <slug>` commits on main (BACKLOG and data/ ignored), or files its unpushed commits added that exist on main.
  - Receipts the folder holds that main lacks print `sweep: ORPHAN-RECEIPT <slug> <path>` so they can be salvaged before the drop.
  - With `--drop-shipped` the folder is removed via `scripts/builder-worktree.sh --remove <slug>` (`sweep: DROPPED <slug>`).
  - A 60m+ folder with nothing on main prints `sweep: no-drop <slug> (...)` and keeps the old SKIP.

## Runs (local, on this box)
```
$ bash scripts/unshipped-builds.sh --ship        # default 60m gate; keywords-from-issue-ops was ~22m old (last commit b0655ee 10:39 PT)
sweep: SKIP keywords-from-issue-ops (1 uncommitted tracked files: scripts/issue-ops-keyword.sh; 1 non-data file(s))
sweep: SKIP sweep-in-heartbeat-wake (0m old, under 20m, may still be in use)
sweep: shipped 0, refused 0, skipped 2

$ UNSHIPPED_DROP_MIN_AGE=15 SHIP_DRY=1 bash scripts/unshipped-builds.sh --ship
sweep: DROP-CANDIDATE keywords-from-issue-ops (already on main: .github/workflows/issue-ops-build.yml .github/workflows/issue-ops-keyword.yml scripts/issue-ops-keyword.sh tests/issue-ops-keyword-test.sh)
sweep: ORPHAN-RECEIPT keywords-from-issue-ops build/receipts/2026-12-06-keywords-from-issue-ops.md

$ UNSHIPPED_DROP_MIN_AGE=15 bash scripts/unshipped-builds.sh --drop-shipped
sweep: DROP-CANDIDATE keywords-from-issue-ops (already on main: ...same 4 files...)
sweep: ORPHAN-RECEIPT keywords-from-issue-ops build/receipts/2026-12-06-keywords-from-issue-ops.md
sweep: DROPPED keywords-from-issue-ops
$ ls -d /workspace/hh-builds/keywords-from-issue-ops
ls: cannot access '/workspace/hh-builds/keywords-from-issue-ops': No such file or directory
```
The age gate was lowered to 15m for the proof because the folder was not yet 60m old; the default 60m path was run too (above) and correctly left it alone.

## Salvage
Before dropping, the orphan receipt `build/receipts/2026-12-06-keywords-from-issue-ops.md` (from b0655ee) was copied into this commit, and the `keywords-from-issue-ops` backlog line is checked off pointing at it (its code 5c932b5 / 444db49 was already on main).

## Actions
Pushed with `bash scripts/ship-build.sh sweep-stale-deleted-file`; the push starts build-ci.yml, which posts back to the HH builder webhook.

## Follow-up (second builder run, same item)
Two builder runs took this item at once in the same worktree; b506dbd swept in the second run's half-finished duplicate block
(an `on_main` function plus a second DROP-CANDIDATE branch that read an unset `$dropship`). Removed it so only the shipped
`on_main_files` path remains. Checked: `bash -n` + shellcheck clean, `bash tests/unshipped-builds-test.sh` PASS,
`SHIP_DRY=1 bash scripts/unshipped-builds.sh --ship` ends `sweep: shipped 0, refused 0, skipped 1`.
