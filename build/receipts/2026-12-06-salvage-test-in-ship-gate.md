# Receipt: salvage-test-in-ship-gate

Date: 2026-12-06 (Pacific)
Woken by: build-ci webhook for a83230c ("Cycle 008: T1-T4", result pass, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47689328127)

## What was built
`scripts/ship-build.sh` now runs `tests/salvage-receipt-test.sh` as part of its local gate whenever the push (committed vs origin/main, working tree, or untracked) touches `scripts/unshipped-builds.sh`, `scripts/salvage-receipt.sh` or `scripts/builder-worktree.sh`. `SHIP_FORCE_SALVAGE=1` runs it regardless. A FAIL refuses the push and prints the test's FAIL/salvage/sweep lines.

Found while proving it: the first planted run failed for the wrong reason. `SHIP_DRY=1` leaked into the nested test, so its inner salvage did not push to the temp origin and every check failed. The gate now runs the test under `env -u SHIP_DRY -u SHIP_FORCE_SALVAGE`.

## Proof 1: planted break refused (SHIP_DRY=1)
Plant: in `scripts/salvage-receipt.sh`, the check-off writes `- [~]` instead of `- [x]` (working tree only, reverted after).
Command: `SHIP_DRY=1 bash scripts/ship-build.sh salvage-test-in-ship-gate`
```
ship-build: tests/validate-test.sh PASS
ship-build: tests/workflow-dup-keys-test.sh PASS
ship-build: no scripts/hn-*.sh or tests/fixtures/ change, fixtures skipped
ship-build: sweep/salvage path touched, running tests/salvage-receipt-test.sh:
  scripts/salvage-receipt.sh
ship-build: tests/salvage-receipt-test.sh FAIL (exit 1)
  ...
  FAIL line is [x] on origin
  salvage-receipt test: FAIL
ship-build: REFUSED to push (fix the lines above, then rerun)
exit=1
```

## Proof 2: clean tree green
Command: `SHIP_DRY=1 SHIP_FORCE_SALVAGE=1 bash scripts/ship-build.sh salvage-test-in-ship-gate` (code commit bc310fe)
```
ship-build: sweep/salvage path touched, running tests/salvage-receipt-test.sh:
  (forced by SHIP_FORCE_SALVAGE=1)
ship-build: tests/salvage-receipt-test.sh PASS
ship-build: gate green, SHIP_DRY=1 so not pushing (1 commits ahead)
exit=0
```

## Ship
Shipped with `bash scripts/ship-build.sh salvage-test-in-ship-gate`; the push starts build-ci.yml, which posts back to the HH builder webhook.
