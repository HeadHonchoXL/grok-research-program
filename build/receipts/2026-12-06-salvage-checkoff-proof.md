# Receipt: salvage-checkoff-proof

- Code: c9dda21 `tests/salvage-receipt-test.sh` (picked up by tests/run-all.sh as a *-test.sh drop-in).
- build-ci run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47689266842 — webhook to HH builder reported result: pass, checks validate/cycle003/dupkeys/run_all/hn_fixture all pass.
- What the test does: temp bare origin + main checkout + planted worktree zz-plant under a temp BUILDER_WORKTREE_BASE, with `- [ ] **zz-plant**` on the temp origin's BACKLOG; runs `unshipped-builds.sh --drop-shipped`; checks the receipt landed on origin, the zz-plant line is `- [x]`, a neighboring line stays unchecked, and the folder was dropped.

## Local run (`bash tests/salvage-receipt-test.sh`, exit 0)

```
| slug | unpushed | dirty | last commit | age | receipt on main |
|---|---|---|---|---|---|
| zz-plant | 1 | 1 | e73def2 build: zz-plant receipt | 0m | no |

unshipped: 1 of 1 builder folders

sweep: shipping folders with unpushed commits, clean tracked tree, age >= 0m
sweep: DROP-CANDIDATE zz-plant (already on main: scripts/zz-plant.sh)
sweep: ORPHAN-RECEIPT zz-plant build/receipts/2026-12-06-zz-plant.md
  salvage: checked off backlog line **zz-plant**
    ship-build: /tmp/tmp.3g89cfIdkl/hh-builds/salvage-zz-plant on build/salvage-zz-plant at 14e096e
    ship-build: tests/validate-test.sh missing, skipped
    ship-build: tests/workflow-dup-keys-test.sh missing, skipped
    ship-build: no scripts/hn-*.sh or tests/fixtures/ change, fixtures skipped
    To /tmp/tmp.3g89cfIdkl/origin.git
       beccafd..14e096e  HEAD -> main
    ship-build: SHIPPED 14e096e to main
  salvage: SHIPPED zz-plant build/receipts/2026-12-06-zz-plant.md 14e096e
sweep: SALVAGED zz-plant build/receipts/2026-12-06-zz-plant.md
sweep: DROPPED zz-plant
sweep: shipped 0, refused 0, skipped 1
--- origin/main build/BACKLOG.md after sweep:
# Build backlog

- [x] **zz-plant** — Shipped in `build/receipts/2026-12-06-zz-plant.md` (salvaged from dropped folder zz-plant). Original: planted test line for salvage-checkoff-proof.

- [ ] **zz-other** — must stay unchecked.
--- origin/main log:
14e096e build: salvage zz-plant receipt
beccafd build: zz-plant (code)
24a99bb seed
PASS sweep flagged drop candidate
PASS sweep saw orphan receipt
PASS salvage checked off line
PASS sweep SALVAGED
PASS sweep DROPPED folder
PASS temp origin has receipt
PASS line is [x] on origin
PASS other line untouched
PASS salvage commit on origin
PASS salvage worktree removed
salvage-receipt test: PASS
```
