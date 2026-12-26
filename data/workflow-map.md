# Workflow trigger map

Generated: 2026-12-26 08:47 PT by scripts/workflow-map.py (26 workflows)

| Workflow | Triggers | Schedules | POSTs to (secret URL) | Dispatches / calls | Other secrets |
|---|---|---|---|---|---|
| `backlog-spec.yml` | push[3 paths], schedule, workflow_dispatch | `20 */6 * * *` | - | - | - |
| `build-chain.yml` | schedule, workflow_dispatch | `15 */3 * * *` | BUILD_HH_WEBHOOK_URL | github-status.yml, hn-frontpage.yml, repo-pulse.yml, build-dashboard.yml (call) | BUILD_HH_WEBHOOK_KEY |
| `build-ci.yml` | push, workflow_dispatch | - | BUILD_HH_WEBHOOK_URL, GROKBOT_B_WEBHOOK_URL | hn-frontpage.yml | BUILD_HH_WEBHOOK_KEY, GROKBOT_B_WEBHOOK_KEY |
| `build-dashboard.yml` | schedule, push[3 paths], workflow_dispatch, workflow_call | `45 * * * *` | - | - | - |
| `close-built-look-at.yml` | push[1 paths], schedule, workflow_dispatch | `17 */3 * * *` | - | - | - |
| `daily-green-check.yml` | schedule, workflow_dispatch, workflow_call | `15 16 * * *` | - | - | - |
| `daily-summary.yml` | schedule, workflow_dispatch | `0 15 * * *` | GROKBOT_WEBHOOK_URL | - | GROKBOT_WEBHOOK_KEY |
| `dead-keywords.yml` | schedule, workflow_dispatch | `0 16 * * 1` | BUILD_HH_WEBHOOK_URL | - | BUILD_HH_WEBHOOK_KEY |
| `event-ask.yml` | issue_comment(created), workflow_dispatch | - | BUILD_HH_WEBHOOK_URL | - | BUILD_HH_WEBHOOK_KEY |
| `event-log.yml` | schedule, workflow_dispatch, workflow_run(completed) | `17 * * * *` | - | - | - |
| `event-search.yml` | schedule, workflow_dispatch, workflow_call | `35 * * * *` | - | - | - |
| `github-events.yml` | schedule, workflow_dispatch, workflow_call | `45 * * * *` | BUILD_HH_WEBHOOK_URL | - | BUILD_HH_WEBHOOK_KEY |
| `github-status.yml` | schedule, workflow_dispatch, workflow_call | `0 * * * *` | - | - | - |
| `heartbeat.yml` | schedule, workflow_dispatch | `0,30 * * * *` | BUILD_HH_WEBHOOK_URL | - | BUILD_HH_WEBHOOK_KEY |
| `hn-frontpage.yml` | schedule, workflow_dispatch, workflow_call | `15 * * * *` | BUILD_HH_WEBHOOK_URL | label-to-backlog.yml | BUILD_HH_WEBHOOK_KEY |
| `issue-ops-build.yml` | issue_comment(created), workflow_dispatch | - | BUILD_HH_WEBHOOK_URL | - | BUILD_HH_WEBHOOK_KEY |
| `issue-ops-keyword.yml` | issue_comment(created) | - | - | - | - |
| `label-to-backlog.yml` | issues(labeled), workflow_dispatch | - | BUILD_HH_WEBHOOK_URL | - | BUILD_HH_WEBHOOK_KEY |
| `model-inventory.yml` | schedule, workflow_dispatch | `35 */6 * * *` | BUILD_HH_WEBHOOK_URL | - | BUILD_HH_WEBHOOK_KEY |
| `receipts-wake-group-a.yml` | push[1 paths], workflow_dispatch | - | BUILD_HH_WEBHOOK_URL, GROKBOT_B_WEBHOOK_URL, GROKBOT_WEBHOOK_URL | - | BUILD_HH_WEBHOOK_KEY, GROKBOT_B_WEBHOOK_KEY, GROKBOT_WEBHOOK_KEY |
| `repo-pulse.yml` | schedule, workflow_dispatch, workflow_call | `45 * * * *` | - | - | - |
| `research-cycle.yml` | schedule, workflow_dispatch | `0 */6 * * *` | GROKBOT_WEBHOOK_URL | - | GROKBOT_WEBHOOK_KEY |
| `sticky-build-issue.yml` | push[1 paths], workflow_dispatch | - | - | - | - |
| `test-dispatch.yml` | issues(labeled), workflow_dispatch | - | GROKBOT_B_WEBHOOK_URL | - | GROKBOT_B_WEBHOOK_KEY |
| `wake-research-cycle.yml` | push[1 paths], workflow_dispatch | - | - | research-cycle.yml | - |
| `workflow-map.yml` | push[2 paths], schedule, workflow_dispatch, workflow_call | `15 16 * * *` | - | - | - |

## Edges

| From | How | To |
|---|---|---|
| `build-chain.yml` | dispatch | `github-status.yml` |
| `build-chain.yml` | dispatch | `hn-frontpage.yml` |
| `build-chain.yml` | dispatch | `repo-pulse.yml` |
| `build-chain.yml` | workflow_call | `build-dashboard.yml` |
| `build-chain.yml` | POST | `BUILD_HH_WEBHOOK_URL` |
| `build-ci.yml` | dispatch | `hn-frontpage.yml` |
| `build-ci.yml` | POST | `BUILD_HH_WEBHOOK_URL` |
| `build-ci.yml` | POST | `GROKBOT_B_WEBHOOK_URL` |
| `daily-summary.yml` | POST | `GROKBOT_WEBHOOK_URL` |
| `dead-keywords.yml` | POST | `BUILD_HH_WEBHOOK_URL` |
| `event-ask.yml` | POST | `BUILD_HH_WEBHOOK_URL` |
| `build-ci` | workflow_run -> | `event-log.yml` |
| `github-events.yml` | POST | `BUILD_HH_WEBHOOK_URL` |
| `heartbeat.yml` | POST | `BUILD_HH_WEBHOOK_URL` |
| `hn-frontpage.yml` | dispatch | `label-to-backlog.yml` |
| `hn-frontpage.yml` | POST | `BUILD_HH_WEBHOOK_URL` |
| `issue-ops-build.yml` | POST | `BUILD_HH_WEBHOOK_URL` |
| `label-to-backlog.yml` | POST | `BUILD_HH_WEBHOOK_URL` |
| `model-inventory.yml` | POST | `BUILD_HH_WEBHOOK_URL` |
| `receipts-wake-group-a.yml` | POST | `BUILD_HH_WEBHOOK_URL` |
| `receipts-wake-group-a.yml` | POST | `GROKBOT_B_WEBHOOK_URL` |
| `receipts-wake-group-a.yml` | POST | `GROKBOT_WEBHOOK_URL` |
| `research-cycle.yml` | POST | `GROKBOT_WEBHOOK_URL` |
| `test-dispatch.yml` | POST | `GROKBOT_B_WEBHOOK_URL` |
| `wake-research-cycle.yml` | dispatch | `research-cycle.yml` |

Totals: 26 workflows, 6 dispatch edges, 1 workflow_call edges, 17 webhook POST edges
