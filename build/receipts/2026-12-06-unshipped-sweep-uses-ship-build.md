# Receipt: unshipped-sweep-uses-ship-build

Date: 2026-12-06 (Pacific)
Woken by: hn-new-story webhook ("The bitter lesson for agent memory", run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688165137)

## What was built
`scripts/unshipped-builds.sh --ship`: after the usual table, every builder folder with unpushed commits, no uncommitted tracked changes,
and age >= `UNSHIPPED_SHIP_MIN_AGE` minutes (default 20) is sent through `scripts/ship-build.sh <slug>`. Each prints
`sweep: SHIPPED <slug>`, `sweep: REFUSED <slug> (exit N)` (rebase aborted on a failed pull) or `sweep: SKIP <slug> (why)`, then a total line.
BACKLOG.md's header now tells every wake to run it with `--ship`.

## Commands
```
# planted: two worktrees in /tmp/uss-base on origin/main, one harmless commit, one with a duplicated on: key
BUILDER_WORKTREE_BASE=/tmp/uss-base SHIP_DRY=1 UNSHIPPED_SHIP_MIN_AGE=0 bash scripts/unshipped-builds.sh --ship
# real sweep over /workspace/hh-builds
bash scripts/unshipped-builds.sh --ship
```

## Output (planted run, before the "(SHIP_DRY=1, not pushed)" label was added to the SHIPPED line)
```
| slug | unpushed | dirty | last commit | age | receipt on main |
|---|---|---|---|---|---|
| plant-bad | 1 | 0 | 6f86a26 plant bad | 0m | no |
| plant-ok | 1 | 0 | fea23ca plant ok | 0m | no |

unshipped: 2 of 2 builder folders

sweep: shipping folders with unpushed commits, clean tracked tree, age >= 0m
  ship-build: /tmp/uss-base/plant-bad on uss/plant-bad at 6f86a26
  ship-build: tests/validate-test.sh FAIL (exit 1)
    .github/workflows/zz-uss-dup.yml:4:3: key "workflow_dispatch" is duplicated in "on" section. previously defined at line:3,col:3 [syntax-check]
    .github/workflows/zz-uss-dup.yml OK jobs=a triggers=workflow_dispatch
    validate-test: FAIL (1 problem lines)
      .github/workflows/zz-uss-dup.yml:4:3: key "workflow_dispatch" is duplicated in "on" section. previously defined at line:3,col:3 [syntax-check]
  ship-build: tests/workflow-dup-keys-test.sh FAIL (exit 1)
    DUPLICATE .github/workflows/zz-uss-dup.yml:4 key 'workflow_dispatch' (first at line 3)
    duplicates: 1
    FAIL: real tree has duplicate keys (exit 1)
    == planted duplicate ==
    DUPLICATE .github/workflows/zz-planted-dup.yml:7 key 'force_unbuilt' (first at line 5)
    DUPLICATE .github/workflows/zz-uss-dup.yml:4 key 'workflow_dispatch' (first at line 3)
    duplicates: 2
    planted duplicate: caught (exit 1, file:line and key named)
    workflow-dup-keys-test: FAIL
  ship-build: no scripts/hn-*.sh or tests/fixtures/ change, fixtures skipped
  ship-build: REFUSED to push (fix the lines above, then rerun)
sweep: REFUSED plant-bad (exit 1)
  ship-build: /tmp/uss-base/plant-ok on uss/plant-ok at fea23ca
  ship-build: tests/validate-test.sh PASS
  ship-build: tests/workflow-dup-keys-test.sh PASS
  ship-build: no scripts/hn-*.sh or tests/fixtures/ change, fixtures skipped
  ship-build: gate green, SHIP_DRY=1 so not pushing (1 commits ahead)
sweep: SHIPPED plant-ok
sweep: shipped 1, refused 1, skipped 0

# real sweep
unshipped: 12 of 39 builder folders

sweep: shipping folders with unpushed commits, clean tracked tree, age >= 20m
sweep: SKIP keywords-from-issue-ops (1 uncommitted tracked files)
sweep: shipped 0, refused 0, skipped 1

```

## Result
- Tested: plant-bad REFUSED (exit 1, validate + dup-key gate named zz-uss-dup.yml:4), plant-ok passed the gate (dry run, not pushed).
- Real sweep: the only folder with unpushed commits, keywords-from-issue-ops, was SKIPped for 1 uncommitted tracked file (follow-up: sweep-skip-reason-detail).
- Pushed with `bash scripts/ship-build.sh unshipped-sweep-uses-ship-build`; the push starts build-ci, which wakes the builder again.
