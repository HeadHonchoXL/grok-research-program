# Receipt: fixture-dispatch-in-chain

- Date: 2026-12-06 (Pacific)
- Item: build-chain (every 3 hours) now runs `scripts/fixture-dispatch-check.sh` after the fan-out and adds a `fixture-dispatch` row (PASS/FAIL + child run URL) to `data/chain-last.md` and to the chain webhook `children`.

## What changed
- `scripts/build-chain.sh`: new step 5. After the three children finish, it dispatches hn-frontpage on `tests/fixtures/hn-109.json` via fixture-dispatch-check.sh (run after the fan-out so its run lookup can't grab the chain's own hn-frontpage child), parses `child run:` and `fixture-dispatch:`, appends the row, and a FAIL turns Overall to failure. `CHAIN_FIXTURE_DISPATCH=0` turns it off.
- `.github/workflows/build-chain.yml`: header comment updated. The existing webhook step already turns every table row into `children`, so no change was needed there.

## Commands
```
git push origin HEAD:main            # 1dc4825 build: fixture-dispatch-in-chain (code)
gh workflow run build-chain.yml --ref main
```

## Runs
1. https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686505252 (sha 1dc4825): row written, webhook HTTP 200 with `"workflow": "fixture-dispatch"` in children, but fixture-dispatch FAIL. Cause: seen-again-skip-built-bump-wake shipped at the same time and stopped the seen-again webhook for built #109, so the old expected line `seen-again webhook HTTP status: 200` no longer appears (child https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686554201 logged `seen-again wake: skipped, #109 already built`). Another run already updated the default expect line on main.
2. https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686685439 (sha e298abe): **fixture-dispatch: PASS**, webhook HTTP 200.

```
| `github-status.yml` | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686696841 | completed | failure | 10s |
| `hn-frontpage.yml` | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686699604 | completed | success | 10s |
| `repo-pulse.yml` | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686702089 | completed | success | 12s |
| `fixture-dispatch` | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686740567 | completed | PASS | 21s |
```
log line: `seen-again wake: skipped, #109 already built`

Overall was failure only because the github-status child lost its push to main (`! [remote rejected] main -> main (cannot lock ref 'refs/heads/main' ...)`), the case the open chain-child-push-race-flag item covers.
