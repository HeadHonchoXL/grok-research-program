# Receipt: builder-own-worktree

Date: 2026-12-06 (Pacific)
Woken by: label-to-backlog webhook for issue #111 ("Look at: How Hot Are Mitochondria?"), run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660027694

## Why
When this run woke, another HH builder run was mid-edit on `look-at-seen-again-comment` in the shared checkout
(/workspace/grok-research-program had an uncommitted `scripts/hn-watch-notify.sh` change and a new `tests/fixtures/`).
Instead of editing on top of its half-done work, this run shipped from its own worktree.

## What changed
- New `scripts/builder-worktree.sh <slug>`: fetches origin/main and makes `/workspace/hh-builds/<slug>` as a git worktree
  of the main checkout on branch `build/<slug>`, copies the repo's git identity, prints the folder on the last line.
  Re-running with the same slug pulls/rebases the existing folder. `--remove <slug>` deletes the worktree and branch.
  Env overrides: `BUILDER_MAIN_CHECKOUT`, `BUILDER_WORKTREE_BASE`.
- Ship from the worktree with `git pull --rebase origin main && git push origin HEAD:main`.

## Runs (local, on the box)
```
$ bash scripts/builder-worktree.sh builder-own-worktree
branch: build/builder-own-worktree at b82877c (data: hn frontpage snapshot)
identity: Head Honcho <theforeman@mail.grokbot.com>
/workspace/hh-builds/builder-own-worktree

$ bash scripts/builder-worktree.sh throwaway-test      # create
branch: build/throwaway-test at 76341ef (build: look-at-seen-again-comment)
$ bash scripts/builder-worktree.sh throwaway-test      # second call reuses + rebases
worktree exists, updating: /workspace/hh-builds/throwaway-test
$ bash scripts/builder-worktree.sh --remove throwaway-test
removed /workspace/hh-builds/throwaway-test
```
While this worktree was open, the other builder run committed and pushed `build: look-at-seen-again-comment` (76341ef, 82a0098)
from the shared checkout; this worktree rebased onto it with no conflict. This commit itself is pushed from
`/workspace/hh-builds/builder-own-worktree` with `git push origin HEAD:main` (the proof the item asked for).

Tested: create, reuse, remove, rebase and push from the worktree. The build-ci run started by this push is the Actions receipt.
