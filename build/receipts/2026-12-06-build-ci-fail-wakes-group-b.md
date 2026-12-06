# Receipt: build-ci-fail-wakes-group-b

Date: 2026-12-06 (Pacific)
Status: tested, shipped

## What changed
`.github/workflows/build-ci.yml` (commit da2b08a70c6b0a001b7aa4d32972f61203c5b0b8) now has a `force_fail` boolean input on `workflow_dispatch` and a new step, **Wake Group B test routine on fail (webhook)**. It runs only when the checks result is not `pass` and POSTs `{event:'build-ci', sha, result, run_url}` to `GROKBOT_B_WEBHOOK_URL` with bearer `GROKBOT_B_WEBHOOK_KEY`. The existing HH builder POST is unchanged and still runs on every result.

## Commands
```
gh workflow run build-ci.yml -f force_fail=true
gh run view 47657261989 --log | grep -E 'checks result|HTTP status'
gh run view 47657300734 --json conclusion,jobs
```

## Run 1: forced fail (workflow_dispatch, force_fail=true)
https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657261989
```
Run checks                                  force_fail input set
Run checks                                  checks result: fail
Wake HH builder (webhook)                   webhook HTTP status: 200
Wake Group B test routine on fail (webhook) group B webhook HTTP status: 200
```
Both webhooks accepted. The HH builder POST woke this routine (the run that wrote this receipt), with payload `result: fail`.

## Run 2: normal push, checks pass (sha a9b37f6)
https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657300734
```
Run checks: success                          checks result: pass
Wake HH builder (webhook): success           webhook HTTP status: 200
Wake Group B test routine on fail (webhook): skipped
```
On a pass, Group B is not poked, and the HH builder still gets HTTP 200.
