# Receipt: unpushed-worktree-sweep

Date: 2026-12-06 (Pacific)
Woken by: hn-new-story webhook ("The bitter lesson for agent memory", run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685995121)

## What shipped
- `scripts/unshipped-builds.sh` — lists every `/workspace/hh-builds/<slug>` worktree with commits not on origin/main (`git cherry`, so rebased+pushed commits count as shipped) or uncommitted files, with slug, unpushed count, dirty count, last commit, age, and whether a receipt for the slug is already on main. `--all` also prints shipped folders.
- `tests/unshipped-builds-test.sh` — picked up by `tests/run-all.sh` (no workflow edit): builds 3 throwaway worktrees (shipped / one local commit / one dirty file) and checks only the last two are listed.
- BACKLOG header now tells the builder to run `scripts/unshipped-builds.sh` first on every wake and ship or drop what it lists.

## Commands and results
```
$ bash tests/unshipped-builds-test.sh
| ut-ahead | 1 | 0 | d92dee2 local only work | 0m | no |
| ut-dirty | 0 | 1 | 530c6d1 data: workflow map [skip ci] | 0m | no |
unshipped: 2 of 3 builder folders
PASS ahead listed with 1 unpushed
PASS dirty listed with 1 dirty file
PASS shipped not listed
PASS count line
unshipped-builds test: PASS
```

Live run on the box (10:40 PT):
```
$ bash scripts/unshipped-builds.sh
| slug | unpushed | dirty | last commit | age | receipt on main |
| fixture-expect-absent | 0 | 4 | 1a8bc2e data: hn frontpage snapshot | 0m | no |
| forced-look-at-autoclose | 1 | 0 | b8a8244 build: forced-look-at-autoclose (code) | 4h7m | yes |
| keywords-from-issue-ops | 0 | 1 | 0672196 build: bump-test-live-issue-from-hot | 4h8m | no |
| seen-again-bump-in-workflow | 1 | 0 | 8d57466 build: seen-again-bump-in-workflow | 4h8m | yes |
| unpushed-worktree-sweep | 0 | 3 | 530c6d1 data: workflow map [skip ci] | 0m | no |
unshipped: 5 of 14 builder folders
```

Acted on it: forced-look-at-autoclose and seen-again-bump-in-workflow already had receipts on main (shipped by later runs), so both were dropped with `scripts/builder-worktree.sh --remove`. After: `unshipped: 3 of 12 builder folders` (fixture-expect-absent = a parallel builder run in progress, keywords-from-issue-ops = 1 uncommitted file from 4h ago, this folder).

CI: the push of this commit runs build-ci, whose test-suite step now includes `tests/unshipped-builds-test.sh` (see the build-ci run for this commit).

## Actions proof
build-ci run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686437542 (first build-ci run containing f2c0ce0; the f2c0ce0 push run itself was superseded by parallel pushes): success. Log: `PASS tests/unshipped-builds-test.sh (exit 0, 1s)`, `tests/run-all.sh: 4 passed, 0 failed`, HH webhook HTTP status 200.
