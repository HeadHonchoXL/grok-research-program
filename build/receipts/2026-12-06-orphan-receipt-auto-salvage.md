# Receipt: orphan-receipt-auto-salvage

Date: 2026-12-06 (Pacific)

## What shipped
- `scripts/salvage-receipt.sh <slug> <receipt-path>`: reads the receipt from `$BUILDER_WORKTREE_BASE/<slug>` (working tree, else the last commit on its branch that touched it), makes a fresh `salvage-<slug>` builder worktree from origin/main, copies the receipt in, checks off the `- [ ] **<slug>**` backlog line (if one is still unchecked) with "Shipped in `<path>` (salvaged from dropped folder <slug>)", commits `build: salvage <slug> receipt`, ships with `scripts/ship-build.sh salvage-<slug>`, and removes the salvage worktree. Prints `salvage: SHIPPED|ALREADY|FAILED`.
- `scripts/unshipped-builds.sh --drop-shipped`: for every `sweep: ORPHAN-RECEIPT <slug> <path>` it now runs salvage-receipt.sh first and prints `sweep: SALVAGED` or `sweep: SALVAGE-FAILED ... (keeping folder)`. The folder is only DROPPED when every orphan receipt landed.

## Command (planted folder, isolated base so no live builder folder is touched)
Planted `/workspace/hh-builds-plant/zz-orphan-plant`: a worktree at `bf24033~1` with one unpushed commit (`build: zz-orphan-plant (planted)`) adding `scripts/sweep-log.sh` (already on main -> DROP-CANDIDATE) and `build/receipts/2026-12-06-zz-orphan-plant.md` (not on main -> ORPHAN-RECEIPT), plus a dirty README.md.

```
BUILDER_WORKTREE_BASE=/workspace/hh-builds-plant BUILDER_MAIN_CHECKOUT=/workspace/hh-builds/orphan-receipt-auto-salvage \
  UNSHIPPED_DROP_MIN_AGE=0 bash scripts/unshipped-builds.sh --drop-shipped
```

## Output (verbatim)
```
| slug | unpushed | dirty | last commit | age | receipt on main |
|---|---|---|---|---|---|
| zz-orphan-plant | 1 | 1 | c5cab67 build: zz-orphan-plant (planted) | 0m | no |

unshipped: 1 of 1 builder folders

sweep: shipping folders with unpushed commits, clean tracked tree, age >= 20m
sweep: DROP-CANDIDATE zz-orphan-plant (already on main: scripts/sweep-log.sh)
sweep: ORPHAN-RECEIPT zz-orphan-plant build/receipts/2026-12-06-zz-orphan-plant.md
  salvage: no unchecked backlog line for **zz-orphan-plant** (left backlog as is)
    ship-build: /workspace/hh-builds-plant/salvage-zz-orphan-plant on build/salvage-zz-orphan-plant at 4559b77
    ship-build: tests/validate-test.sh PASS
    ship-build: tests/workflow-dup-keys-test.sh PASS
    ship-build: no scripts/hn-*.sh or tests/fixtures/ change, fixtures skipped
    To https://github.com/HeadHonchoXL/grok-research-program.git
       50b5c58..4559b77  HEAD -> main
    ship-build: SHIPPED 4559b77 to main
  salvage: SHIPPED zz-orphan-plant build/receipts/2026-12-06-zz-orphan-plant.md 4559b77
sweep: SALVAGED zz-orphan-plant build/receipts/2026-12-06-zz-orphan-plant.md
sweep: DROPPED zz-orphan-plant
sweep: shipped 0, refused 0, skipped 1
```

## Result
- The planted receipt landed on main: commit 4559b77 `build: salvage zz-orphan-plant receipt` -> https://github.com/HeadHonchoXL/grok-research-program/blob/main/build/receipts/2026-12-06-zz-orphan-plant.md
- The planted folder was dropped after the salvage (`sweep: DROPPED zz-orphan-plant`), and the salvage worktree was removed.
- Backlog check-off path: the plant had no backlog line, so it printed "no unchecked backlog line"; the check-off branch runs when a real slug's line is still unchecked.
- The 4559b77 push started build-ci on main (Actions: https://github.com/HeadHonchoXL/grok-research-program/actions/workflows/build-ci.yml).
- Tested: yes (real push to main). Not yet run: --drop-shipped on the live /workspace/hh-builds sweep (that is drop-shipped-in-builder-header).
