# Receipt: repo-pulse

- Date: 2026-12-06 05:52 PST (America/Los_Angeles)
- Built by: HH builder routine, woken by build-ci pass on a9b37f6 (build: daily-green-check fixes receipt)
- What shipped:
  - `scripts/repo-pulse.sh` — uses `gh api` / `gh run list` to write `data/repo-pulse.json`: open issue count (search API), open issues+PRs count, latest commit on main (sha, first line of message, author, date), latest tag (null — repo has no tags yet), and the last 10 workflow runs (workflow, status, conclusion, created_at, url)
  - `.github/workflows/repo-pulse.yml` — hourly at :45, `workflow_dispatch`, and `workflow_call`; commits `data/repo-pulse.json` with `[skip ci]`

## Local run

```
bash scripts/repo-pulse.sh
wrote data/repo-pulse.json fetched_at: 2026-12-06 05:51:01 PST
open issues: 35  latest: 70f98b5 data: build dashboard  tag: null
  issue-ops-build: completed/skipped
  build-dashboard: completed/success
  receipts-wake-group-a: completed/success
  build-ci: completed/success
  ... (10 runs total)
```

`scripts/validate.sh`: exit 0.

## Actions run

```
gh workflow run repo-pulse.yml --ref main
```

- Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47657407957
- Conclusion: success (13:51:27Z → 13:51:38Z, ~11 s)
- Log: `wrote data/repo-pulse.json fetched_at: 2026-12-06 05:51:34 PST`, `open issues: 35 latest: 3b790e9 ...`, then pushed `36b8f06 data: repo pulse [skip ci]` to main.

Tested: script locally and the workflow via dispatch. The hourly schedule is untested until it fires.

Note: a second builder run was working in /workspace/grok-research-program at the same time (rebasing a "repo-pulse: add open PRs, stars, conclusion counts" commit and building heartbeat), so this receipt and backlog update were pushed from a fresh clone at /workspace/hh-builder-wt.
