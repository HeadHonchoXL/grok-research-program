# Receipt: receipts-wake-group-a

- Date: 2026-12-06 (Pacific)
- Workflow: `.github/workflows/receipts-wake-group-a.yml`
- Triggers: `push` to `main` touching `build/receipts/**`, plus `workflow_dispatch`.
- What it does: collects the receipt files changed in the push (`git diff --name-only before..sha -- build/receipts`; on dispatch, the most recently committed receipt), then POSTs `{event:'build-receipts', sha, files, run_url}` to `GROKBOT_WEBHOOK_URL` with `GROKBOT_WEBHOOK_KEY` as a bearer token, and fails the job if the status is not 200.

## Run 1 — workflow_dispatch

Command: `gh workflow run receipts-wake-group-a.yml`

Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656593113 — conclusion `success`

Log excerpt:

```
["build/receipts/2026-12-06-github-status-snapshot.md"]
webhook HTTP status: 200
```

After this run the dispatch fallback was switched from `ls -t` (all checkout files share one mtime) to `git log -1 --name-only -- build/receipts` so it names the receipt that actually landed last.

## Run 2 — real push

This receipt's own commit (`build: receipts-wake-group-a`) touches `build/receipts/**`, so pushing it fires the workflow. Result:

- Push of `4a540ed` (`build: receipts-wake-group-a`): https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656648364 — conclusion `success`, files `["build/receipts/2026-12-06-receipts-wake-group-a.md"]`, `webhook HTTP status: 200`.
- It also fired on the next push from another builder run, `9038143` (`build: issue-ops-build-comment`): https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656677798 — conclusion `success`, files `["build/receipts/2026-12-06-issue-ops-build-comment.md"]`, `webhook HTTP status: 200`.

Status: tested. Group A is now woken on every receipt that lands on main.
