# Receipt: build-dashboard

- Date: 2026-12-06 05:41 PST (America/Los_Angeles)
- Built by: HH builder routine, woken by build-ci pass on 8ab9ab6 (build: hn-frontpage-snapshot), run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656248581
- What shipped:
  - `scripts/build-dashboard.sh` — writes `build/DASHBOARD.md` with open/done backlog counts and open item names, the last 10 receipts, the last 10 Actions runs (`gh run list`), and the GitHub status indicator from `data/github-status.json`
  - `.github/workflows/build-dashboard.yml` — hourly at :45, on pushes to main touching `build/**` or `data/**` (ignoring `build/DASHBOARD.md`), `workflow_dispatch`, and `workflow_call`; commits the dashboard

## Local run

```
bash scripts/build-dashboard.sh
wrote build/DASHBOARD.md (open: 16, done: 3)
```

Head of the generated dashboard (Actions version):

```
# Build dashboard

Generated: 2026-12-06 05:40:29 PST by scripts/build-dashboard.sh

## Backlog

- Open items: 16
- Done items: 3

Open items:

- build-dashboard
```

`scripts/validate.sh`: OK.

## Actions run

```
gh workflow run build-dashboard.yml --ref main
```

- Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656339085
- Conclusion: success (13:40:23Z → 13:40:34Z, ~11 s)
- Pushed commit `142a95c data: build dashboard` to main.

Tested: script locally and the workflow via dispatch. The push trigger fires with this commit (build/ changes); the hourly schedule is untested until it fires.
