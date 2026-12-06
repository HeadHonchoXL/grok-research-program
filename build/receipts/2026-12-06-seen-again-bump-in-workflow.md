# Receipt: seen-again-bump-in-workflow

Date: 2026-12-06 (Pacific)
Status: tested (real Actions run)

## What it is
`scripts/hn-watch-notify.sh` now runs `NO_COMMIT=1 python3 scripts/bump-look-at.py <issue>` right after it posts a seen-again comment on a "Look at:" issue, and commits/pushes the moved backlog line from the same hn-frontpage job as `backlog: bump #N (seen again)`. A returning story jumps the queue even when the builder is asleep. Turn off with `SEEN_AGAIN_BUMP=false`. Code landed in 6ff257a; this receipt was written on a later builder wake (the code shipped without one).

## Command
`gh workflow run hn-frontpage.yml` (workflow_dispatch, real HN diff that re-surfaced story 50716565)

## Run
https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660771603 (conclusion: success)

## What happened (Actions log, step "Comment HN watch + wake HH builder")
```
look-at-dedupe: HN item 50716565 already has issue #111, skipping (How Hot Are Mitochondria?)
seen-again comment: https://github.com/HeadHonchoXL/grok-research-program/issues/111#issuecomment-7458984853
seen-again webhook HTTP status: 200
bump-look-at: moved issue #111 line from line 189 to line 53
seen-again bump: committed bbbb99a 'backlog: bump #111 (seen again)' pushed=yes
seen-again count on #111: 1
```
Commit on main: bbbb99a by github-actions[bot], message `backlog: bump #111 (seen again)` with `Run: …/runs/47660771603`.
