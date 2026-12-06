# group-b-wake-count-in-dashboard — 2026-12-06

Woken by build-ci pass on b8be797 (dead-keyword-weekly-issue), run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47689227331.

## What changed
`scripts/build-dashboard.sh` "Group A wakes" section now also parses the `http_b=` field (the Group B fan-out) from `data/group-a-wakes.log` and prints:
- Group B wakes (http_b=) in the last 24h
- Group B non-200 in the last 24h

Older log lines without `http_b=` are skipped for the Group B count (the grep is `|| true` so `set -euo pipefail` doesn't kill the section on them — the first local run died silently right after the heading until that was added).

## Run (local, tested)
The box's gh token was at 0/5000 core API calls (reset 11:26 PST), so `gh run list` inside the dashboard 403'd; ran it with a stub `gh` on PATH that prints `[]` to exercise everything else.

Planted line: `... | http=200 | http_b=500 | https://example.invalid/plant` appended to data/group-a-wakes.log, then `PATH=/tmp/gbw-stub:$PATH bash scripts/build-dashboard.sh`:

```
## Group A wakes

- Wakes in the last 24h: 50
- Non-200 in the last 24h: 0
- Group B wakes (http_b=) in the last 24h: 7
- Group B non-200 in the last 24h: 1
```

Real log (plant removed):

```
- Wakes in the last 24h: 49
- Non-200 in the last 24h: 0
- Group B wakes (http_b=) in the last 24h: 6
- Group B non-200 in the last 24h: 0
```

## Actions
`gh workflow run build-dashboard.yml` was not possible this wake (API rate limit 0/5000 until 11:26 PST). The push of this receipt under `build/` triggers build-dashboard on its own path filter; that run is the Actions proof (see the next DASHBOARD.md commit on main).
