# Receipt: workflow-trigger-map

Date: 2026-12-06 (PT)

## What shipped
- `scripts/workflow-map.py`: parses every `.github/workflows/*.yml` with the same strict duplicate-key loader as `workflow-dup-keys.py` and writes `data/workflow-map.md`: one row per workflow (triggers, cron schedules, webhook secret URLs it POSTs to, workflows it dispatches or calls, other secrets) plus an Edges table. It follows `bash scripts/*.sh` calls so dispatches done inside scripts (build-chain.sh, wake-research-cycle.sh, hn-watch-notify.sh) count, and records `workflow_run` listeners as edges.
- `.github/workflows/workflow-map.yml`: runs on any push touching `.github/workflows/**` or the script, daily at 16:15 UTC, `workflow_dispatch` and `workflow_call`; commits `data/workflow-map.md`.
- `scripts/build-dashboard.sh`: new "Workflow map" section linking the file with its totals.

## Local run
```
python3 scripts/workflow-map.py . data/workflow-map.md
Totals: 20 workflows, 5 dispatch edges, 1 workflow_call edges, 12 webhook POST edges
bash scripts/build-dashboard.sh  -> "## Workflow map" section present
python3 scripts/workflow-dup-keys.py .  -> workflow files checked: 21, duplicates: 0
```
Key edges found: build-chain -> github-status / hn-frontpage / repo-pulse (dispatch) + build-dashboard (call); hn-frontpage -> label-to-backlog (dispatch); wake-research-cycle -> research-cycle (dispatch); 12 POST edges into BUILD_HH / GROKBOT / GROKBOT_B webhooks.

## Actions run
- Push of f47134c started workflow-map on its own (push trigger on `.github/workflows/**`): https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685591329 — **success**. Log: `Totals: 21 workflows, 5 dispatch edges, 1 workflow_call edges, 13 webhook POST edges`, then `[main ebadb6e] data: workflow map [skip ci]` (landed on main as 8de323a).
- build-ci on the same push: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685591209 — success (it POSTs back to the HH builder webhook).
- Result file: https://github.com/HeadHonchoXL/grok-research-program/blob/main/data/workflow-map.md

Status: tested (local + Actions).
