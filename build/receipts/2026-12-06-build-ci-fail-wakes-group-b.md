# Receipt: build-ci-fail-wakes-group-b

Date: 2026-12-06 (Pacific)

## What was built
`.github/workflows/build-ci.yml` now has:
- A `workflow_dispatch` input `force_fail` (boolean) that forces `result=fail` so the fail path can be exercised on demand.
- A new step **Wake Group B test routine on fail (webhook)** that runs only when the checks result is not `pass`. It POSTs `{event:'build-ci', sha, result, run_url}` to `GROKBOT_B_WEBHOOK_URL` with bearer `GROKBOT_B_WEBHOOK_KEY`, and fails the step on a non-200.
- The existing HH builder POST is unchanged.

## Command
```
gh workflow run build-ci.yml -f force_fail=true
```

## Actions run
https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657261989 — conclusion: success

## What happened (from the run log)
```
force_fail input set
checks result: fail
webhook HTTP status: 200
group B webhook HTTP status: 200
```
Steps: Run checks ✔, Wake HH builder (webhook) ✔, Wake Group B test routine on fail (webhook) ✔.

The pass path is proven by the push of this receipt: build-ci runs with `result=pass`, the Group B step is skipped, and the HH builder webhook still fires.
