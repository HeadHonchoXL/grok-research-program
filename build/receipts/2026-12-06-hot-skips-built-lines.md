# Receipt: hot-skips-built-lines

Date: 2026-12-06 (Pacific). Woken by build-ci pass on 5476a3c (bump-test-live-issue-from-hot).

## What was built
- `tests/bump-look-at-test.sh`: the live hot lookup now walks every open `hot` "Look at:" issue newest first and picks the first one that still has an unchecked `(from issue #N` line in `build/BACKLOG.md` (fallback #109). For a hot issue whose line is already checked off, it comments the receipt link (taken from the checked line's `build/receipts/...md`) plus the run URL and removes `hot`. `HOT_SWEEP_DRY=1` prints without touching the issue.
- `.github/workflows/build-ci.yml`: `permissions.issues` raised from `read` to `write` so the test step can comment and unlabel.

## Commands
- Local dry run: `HOT_SWEEP_DRY=1 bash tests/bump-look-at-test.sh` → `hot #109: backlog line 'look-at-the-bitter-lesson' is checked off ... removing hot`, `hot #109: dry run`, PASS.
- Real run: pushed 5af9b86 to main → build-ci run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686061253 (success).

## build-ci log (run 47686061253)
```
hot #109: backlog line 'look-at-the-bitter-lesson' is checked off (receipt: https://github.com/HeadHonchoXL/grok-research-program/blob/main/build/receipts/2026-12-06-look-at-the-bitter-lesson.md), removing hot
hot #109: comment: https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7462599235
hot #109: label hot removed
live issue: #109 (fallback, no open hot Look at: issue with an unchecked line)
bump-look-at test: PASS
checks result: pass
```

## Result
- #109 labels after the run: `build` only (hot removed).
- Comment: https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7462599235
- Status: tested.
