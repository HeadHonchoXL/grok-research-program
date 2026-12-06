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
