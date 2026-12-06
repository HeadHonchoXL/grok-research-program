# Receipt: pulse-in-dashboard

Date: 2026-12-06 (PT)
Builder: HH builder routine, woken by build-ci pass on a8a7dc2 ("build: issue-ops-ack", run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659257469)

## What was built
`scripts/build-dashboard.sh` now writes a **## Pulse** section (before ## Snapshots) from `data/repo-pulse.json`:
open issues, latest commit (short sha, message, author, date), latest tag, and a success / failure / skipped / other count over the last 10 runs, plus the pulse fetch time.

## Commands run
```
bash scripts/build-dashboard.sh            # local run, section rendered
git commit -m "build: pulse-in-dashboard (script)"   # landed on main as 6b75378
gh workflow run build-dashboard.yml -R HeadHonchoXL/grok-research-program
```

## Actions run
- Dispatch: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659469542 — conclusion **success** (head 8c2514d), committed the dashboard (a848bf3).

## Rendered section (from build/DASHBOARD.md on main)
```
## Pulse

- Open issues: 60
- Latest commit: `53e6929` data: github status snapshot (github-actions[bot], 2026-12-06T14:05:50Z)
- Latest tag: none
- Last 10 runs: 3 success / 1 failure / 2 skipped / 4 other (in progress, cancelled)
- Pulse fetched: 2026-12-06 06:05:56 PST
```

## Note
Two builder runs were sharing /workspace/grok-research-program at the same time (rebase conflict there), so this run built from its own clone at /workspace/hh-builder-pulse.
