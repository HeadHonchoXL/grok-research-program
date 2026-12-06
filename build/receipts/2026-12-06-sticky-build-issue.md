# Receipt: sticky-build-issue

- Date: 2026-12-06 (Pacific)
- Workflow: `.github/workflows/sticky-build-issue.yml` (on push to main touching `build/**`, plus `workflow_dispatch`)
- Script: `scripts/sticky-build-issue.sh`
- What it does: finds the open issue titled exactly "Build loop" (creates it if missing), then comments the commit link, the run URL, the latest receipt (newest file added under `build/receipts/` per `git log`) and every open backlog item with its slug and first sentence.

## Local runs

```
bash scripts/sticky-build-issue.sh
```

- Run 1: `created issue #59` → https://github.com/HeadHonchoXL/grok-research-program/issues/59, comment https://github.com/HeadHonchoXL/grok-research-program/issues/59#issuecomment-7458525253 (first-sentence cut broke on dots inside file names, and latest receipt used file mtime).
- Run 2 (fixed: sentence split on ". ", latest receipt from git log): https://github.com/HeadHonchoXL/grok-research-program/issues/59#issuecomment-7458528512 — latest receipt `2026-12-06-heartbeat.md`, 26 open items listed.

## Actions run

Triggered by pushing `build: sticky-build-issue` (d7e4399), which touched `build/**`:

- Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657609204 — success
- Log: `issue: https://github.com/HeadHonchoXL/grok-research-program/issues/59` / `comment: https://github.com/HeadHonchoXL/grok-research-program/issues/59#issuecomment-7458535578`
