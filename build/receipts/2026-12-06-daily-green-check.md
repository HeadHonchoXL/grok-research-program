# Receipt: daily-green-check

- Date: 2026-12-06 (Pacific)
- Workflow: `.github/workflows/daily-green-check.yml` (daily at 16:15 UTC = 8:15 AM PT, plus `workflow_dispatch` and `workflow_call`)
- Script: `scripts/green-check.sh`
- What it does: lists every workflow through the Actions API, counts runs and successful runs in the last 24 hours (window set by `GREEN_CHECK_HOURS`, default 24), writes `data/green-check.md` with one row per workflow (runs, successes, verdict, link to latest success or last run), adds the table to the job summary, and commits it. When any workflow is NOT GREEN it opens the "Build self-check" issue, or comments on it if it is already open. The run counts itself green so a brand-new check doesn't flag itself.

## Runs

Local: `GREEN_CHECK_NO_ISSUE=1 bash scripts/green-check.sh` → `wrote data/green-check.md (not green: 0)`, 10 workflows all green.

`gh workflow run daily-green-check.yml`:

| Run | Conclusion | Result |
|---|---|---|
| https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656804599 | failure | `not green: 1` (daily-green-check itself had no success yet) → commented on the self-check issue https://github.com/HeadHonchoXL/grok-research-program/issues/42#issuecomment-7458423477; the job then failed on the commit step because two builder runs pushed the same file at once. Fixed by pressing the button again. |
| https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656833161 | success | table committed |
| https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656882245 | success | `not green: 0` |
| https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656991923 | success | `not green: 0` |
| https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657081568 | success | `not green: 0`, table in `data/green-check.md` |

Issue path proven: "Build self-check" issue https://github.com/HeadHonchoXL/grok-research-program/issues/42 (3 comments so far).

Note: two builder runs picked this item at the same time; the duplicate `scripts/daily-green-check.sh` was removed and `scripts/green-check.sh` is the one the workflow uses.

## Follow-up fixes (second HH builder run, 05:49 PST)

A second builder run built the same item in parallel; its duplicate script was folded into this one:

- Removed the duplicate `scripts/daily-green-check.sh`; `scripts/green-check.sh` is the single script the workflow runs.
- `green-check.sh` now honors `GREEN_CHECK_HOURS` (default 24), and the workflow has a `workflow_dispatch` input `hours` that feeds it.
- The check no longer flags itself: when running inside Actions, `daily-green-check.yml` is marked green as "this run" instead of NOT GREEN because its own run is still in progress (run 47656833161 had flagged itself).
- Issue path proved locally with a 1-hour window (`GREEN_CHECK_HOURS=1`, daily-summary and research-cycle went red): opened https://github.com/HeadHonchoXL/grok-research-program/issues/42, second run commented https://github.com/HeadHonchoXL/grok-research-program/issues/42#issuecomment-7458420225.

```
gh workflow run daily-green-check.yml --ref main
```

- Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657188111 — success, `Not green: 0`, self row reads `green | this run`.
