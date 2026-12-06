# Receipt: github-status-snapshot

- Date: 2026-12-06 05:33:12 PST (America/Los_Angeles)
- Built by: Head Honcho, first backlog item, same path the HH builder routine uses
- What shipped:
  - `scripts/github-status-snapshot.sh` — fetches `https://www.githubstatus.com/api/v2/summary.json` and writes `data/github-status.json` with `fetched_at`, `source`, `status`, `page`, `components`, `incidents`, and `scheduled_maintenances`
  - `.github/workflows/github-status.yml` — runs the script hourly, on `workflow_dispatch`, and as `workflow_call`, then commits `data/github-status.json`

## Command that ran

```
bash scripts/github-status-snapshot.sh
```

## Output

```
wrote data/github-status.json
indicator: none
description: All Systems Operational
fetched_at: 2026-12-06 05:33:12 PST
```

## Proof the snapshot ran

`data/github-status.json` was written by that run. Head of the file:

```
{
  "fetched_at": "2026-12-06 05:33:12 PST",
  "source": "https://www.githubstatus.com/api/v2/summary.json",
  "status": {
    "indicator": "none",
    "description": "All Systems Operational"
  },
  "page": {
    "id": "kctbh9vrtdwd",
    "name": "GitHub",
    "url": "https://www.githubstatus.com",
    "time_zone": "Etc/UTC",
    "updated_at": "2026-12-06T12:04:26.653Z"
  },
  ...
  "incidents": [],
  "scheduled_maintenances": []
}
```

`scripts/validate.sh` (actionlint, YAML parse, bash -n) was run after the new workflow and script were added: 0 problems, exit 0.

The hourly Actions run of `github-status.yml` was not exercised in this receipt (untested until a schedule or `workflow_dispatch` run completes). The script itself was tested locally, as shown above.
