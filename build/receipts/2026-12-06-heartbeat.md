# Receipt: heartbeat

- Date: 2026-12-06 (Pacific)
- Workflow: `.github/workflows/heartbeat.yml`
- Triggers: `schedule` (`0,30 * * * *`, twice an hour) plus `workflow_dispatch`.
- What it does: POSTs `{event:'heartbeat', sha, run_url}` to `BUILD_HH_WEBHOOK_URL` (bearer `BUILD_HH_WEBHOOK_KEY`), appends one line (Pacific time, event, webhook status, run URL) to `data/heartbeat.log`, commits it with `[skip ci]`, and fails the job if the webhook did not return 200.

## Run 1 — workflow_dispatch

Command: `gh workflow run heartbeat.yml`

Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657480919 — conclusion `success` (8s)

Log excerpt:

```
webhook HTTP status: 200
2026-12-06 05:52:18 PST workflow_dispatch webhook=200 https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657480919
```

`data/heartbeat.log` on main after the run:

```
2026-12-06 05:52:18 PST workflow_dispatch webhook=200 https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657480919
```

Status: tested. From the next :00/:30 on, the builder gets a heartbeat poke every 30 minutes even when nothing else pushes.
