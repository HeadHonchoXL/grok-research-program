# Receipt: seen-again-wake-handler

- Date: 2026-12-06 (Pacific)
- Woken by: build-ci pass for 43ef5b1 ("build: seen-again-wake-event"), run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660410412

## What shipped
- `scripts/bump-look-at.sh <issue>` — wrapper: runs the mover, commits `backlog: bump #N (seen again)`, pushes to main. `NO_COMMIT=1` skips commit/push.
- `scripts/bump-look-at.py <issue> [backlog]` — finds the unchecked line containing `(from issue #N`, moves it to the first unchecked slot. Exit 2 if no line, exit 0 (no change) if it's already on top.

When the HH builder is woken by `{event:'look-at-seen-again', issue}` it runs `bash scripts/bump-look-at.sh <issue>`.

## Run (real, on main)
```
$ bash scripts/bump-look-at.sh 109
bump-look-at: moved issue #109 line from line 171 to line 53
- [ ] **look-at-the-bitter-lesson** — Look at: The bitter lesson for agent memory. ... (from issue #109: https://github.com/HeadHonchoXL/grok-research-program/issues/109, label build)
[main 3f68855] backlog: bump #109 (seen again)
   04e2956..3f68855  HEAD -> main
```
Commit: https://github.com/HeadHonchoXL/grok-research-program/commit/3f68855

Result: `look-at-the-bitter-lesson` is now the first unchecked item in build/BACKLOG.md, so the next builder wake builds it.
