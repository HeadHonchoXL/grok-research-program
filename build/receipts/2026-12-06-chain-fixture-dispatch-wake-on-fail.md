# Receipt: chain-fixture-dispatch-wake-on-fail

Date: 2026-12-06 (Pacific)
Code commit: f6d09b6 `build: chain-fixture-dispatch-wake-on-fail (code)`

## What it does
- `scripts/build-chain.sh`: new env `CHAIN_FIXTURE_EXPECT` overrides the expected log line for the chain's fixture-dispatch row. After the row runs it writes `data/chain-fixture-dispatch.json` = `{result, child_run_url, missing}` (`missing` = the expect line that was not in the child log, or null).
- `.github/workflows/build-chain.yml`: new `workflow_dispatch` input `fixture_expect` (passed as CHAIN_FIXTURE_EXPECT); the HH webhook body now carries `fixture_dispatch: {result, child_run_url, missing}`.

## Run
```
gh workflow run build-chain.yml --ref main -f fixture_expect="PLANTED-BAD-EXPECT chain-fixture-dispatch-wake-on-fail"
```
Parent run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687736849 (conclusion failure, expected: the planted row fails)
Fixture child run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687790957

Webhook body excerpt (from the Actions log, no secrets):
```
  "fixture_dispatch": {
    "result": "FAIL",
    "child_run_url": "https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687790957",
    "missing": "PLANTED-BAD-EXPECT chain-fixture-dispatch-wake-on-fail"
  }
webhook HTTP status: 200
```

Local checks: `bash scripts/validate.sh` OK, `python3 scripts/workflow-dup-keys.py .` duplicates 0, sed extraction of the missing line tested on a mock output.
