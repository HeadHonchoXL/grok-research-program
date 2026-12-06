# Receipt: drop-shipped-in-builder-header

Date: 2026-12-06 11:07 PST
Woken by: build-ci webhook for f39f404 (`build: orphan-receipt-auto-salvage`, result pass, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47689129355)

## What changed

- `scripts/sweep-log.sh` now runs `scripts/unshipped-builds.sh --drop-shipped` by default (`SWEEP_MODE=--ship` gives the old ship-only sweep) and stamps each section header with the mode.
- `scripts/unshipped-builds.sh`: besides the old DROP-CANDIDATE path (unpushed commits + stale non-data edits already on main), a **fully shipped** folder (0 unpushed commits, its `build/receipts/*-<slug>.md` on origin/main, no non-data tracked edits, untouched for `UNSHIPPED_DROP_MIN_AGE`=60 min) is now a DROP-CANDIDATE, and `--drop-shipped` removes it (`sweep: DROPPED <slug>`). New last line: `sweep: dropped N, drop-candidates M`.
- `build/BACKLOG.md` header now says to run the sweep with `--drop-shipped`.
- `scripts/build-dashboard.sh` has a new "Last worktree sweep" section: the newest section of `data/unshipped-builds.md` with the unshipped/shipped/dropped counts and every DROP-CANDIDATE / DROPPED / SALVAGED / SHIPPED / REFUSED line.

## Commands run (box, /workspace/hh-builds/drop-shipped-in-builder-header)

```
UNSHIPPED_NO_FETCH=1 bash scripts/unshipped-builds.sh --ship     # dry: 4 DROP-CANDIDATE, dropped 0
bash scripts/sweep-log.sh build-ci-f39f404                        # real wake sweep, mode --drop-shipped
PATH=/tmp/dsh-stub:$PATH bash scripts/build-dashboard.sh          # gh stubbed: live gh hit HTTP 403 API rate limit
```

## Wake sweep output (real, 4 folders removed from /workspace/hh-builds)

## 2026-12-06 11:07 PST — wake: build-ci-f39f404 (mode --drop-shipped)

```
unshipped: 17 of 51 builder folders
sweep: shipping folders with unpushed commits, clean tracked tree, age >= 20m
sweep: SKIP dead-keyword-suggest-from-history (0m old, under 20m, may still be in use)
sweep: shipped 0, refused 0, skipped 1
sweep: DROP-CANDIDATE builder-own-worktree (fully shipped, receipt on main, 287m old)
sweep: DROPPED builder-own-worktree
sweep: DROP-CANDIDATE bump-look-at-in-ci (fully shipped, receipt on main, 281m old)
sweep: DROPPED bump-look-at-in-ci
sweep: DROP-CANDIDATE bump-test-live-issue-from-hot (fully shipped, receipt on main, 281m old)
sweep: DROPPED bump-test-live-issue-from-hot
sweep: DROP-CANDIDATE seen-again-count-label (fully shipped, receipt on main, 285m old)
sweep: DROPPED seen-again-count-label
sweep: dropped 4, drop-candidates 4
```


## Dashboard section produced

```
### Last worktree sweep

- 2026-12-06 11:07 PST — wake: build-ci-f39f404 (mode --drop-shipped)
- unshipped: 17 of 51 builder folders
- sweep: shipped 0, refused 0, skipped 1
- sweep: dropped 4, drop-candidates 4
  - sweep: DROP-CANDIDATE builder-own-worktree (fully shipped, receipt on main, 287m old)
  - sweep: DROPPED builder-own-worktree
  ... (one pair per dropped folder)
```

## Notes

- The live `gh run list` call in build-dashboard.sh returned HTTP 403 (API rate limit for the HeadHonchoXL token) on the box, and under `set -e` that stops the whole dashboard. Queued as `dashboard-gh-403-tolerant`.
- Only 4 of ~35 fully shipped folders qualified: the rest have no receipt named after the folder slug (scratch names, or receipts filed under another slug). Queued as `drop-shipped-no-receipt-name`.
- build-ci for this push will post back to the HH webhook; its run URL is in the next wake.
