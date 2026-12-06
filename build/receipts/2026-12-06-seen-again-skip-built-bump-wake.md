# seen-again-skip-built-bump-wake — 2026-12-06

**What:** `scripts/hn-watch-notify.sh` now checks whether a Look at: issue's `(from issue #N` backlog line is already `- [x]`. If it is, the seen-again comment still posts (with an "Already built: <receipt>" line) but the `look-at-seen-again` builder wake and the backlog bump are skipped. #109 had woken the builder 10+ times after it was built.

**Files:** `scripts/hn-watch-notify.sh`, `tests/fixtures/hn-109.expect` (new expect line + `!seen-again bump`, `!seen-again webhook`), `scripts/fixture-dispatch-check.sh` (default expect is now `seen-again wake: skipped, #109 already built`, since built #109 no longer POSTs).

**Woken by:** `look-at-seen-again` webhook for #109 (rank 5, 212 points, run 47686425738) — the exact wake this item stops.

## Local
```
bash tests/run-fixtures.sh
→ hn-109: seen-again: #109 already built (build/receipts/2026-12-06-look-at-the-bitter-lesson.md), no wake, no bump
  ok absent: seen-again bump / ok absent: seen-again webhook → PASS hn-109
fixtures: 3 passed, 0 failed, 0 skipped
```

## On Actions (end to end)
```
bash scripts/fixture-dispatch-check.sh
child run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686581681
child conclusion: success
log line: seen-again wake: skipped, #109 already built
fixture-dispatch: PASS
```
Child log:
```
look-at-dedupe: HN item 50779419 already has issue #109, skipping (The bitter lesson for agent memory)
seen-again: #109 already built (build/receipts/2026-12-06-look-at-the-bitter-lesson.md), no wake, no bump
seen-again comment: https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7462675862
seen-again wake: skipped, #109 already built
seen-again count on #109: 16
seen-again: #109 backlog line already built, not labeling hot (hot-skips-built-lines)
```
No `seen-again webhook HTTP status` line and no `backlog: bump #109` commit.

Earlier dispatch https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686529935 ran on the pre-change sha (05dbcee) and failed on an hn-frontpage.json snapshot rebase conflict with a concurrent snapshot, not on this change.
