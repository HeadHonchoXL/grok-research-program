# Receipt: group-a-wake-count-in-dashboard

- Date: 2026-12-06 (PT)
- Woken by: build-ci pass webhook for f99a80d (keyword-hit-stats code)
- Code: `scripts/build-dashboard.sh` new "## Group A wakes" section (commit b40bab8, shipped as 25e22b8 via `bash scripts/ship-build.sh group-a-wake-count-in-dashboard`: validate-test PASS, workflow-dup-keys-test PASS)

## What it does

Reads `data/group-a-wakes.log` (one line per receipt-push wake of the Group A research routine), counts lines whose Pacific timestamp is in the last 24h, counts those whose `http=` value is not 200, and prints the latest line verbatim.

## Commands and results

Local run:

```
$ bash scripts/build-dashboard.sh
wrote build/DASHBOARD.md (open: 113, done: 87)
## Group A wakes
- Wakes in the last 24h: 45
- Non-200 in the last 24h: 0
- Latest: `2026-12-06 11:01:35 PST | sha=1081472 | ... | http=200 | http_b=200 | .../actions/runs/47688810313`
```

Planted non-200 line (appended `http=500` line, ran, then `git checkout -- data/group-a-wakes.log`):

```
- Wakes in the last 24h: 46
- Non-200 in the last 24h: 1
- Latest: `2026-12-06 11:02:23 PST | sha=planted | files=x | http=500 | https://example.invalid`
```

Actions dispatch:

```
$ gh workflow run build-dashboard.yml --ref main
https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688948469  -> success (head 25e22b8)
```

The dashboard commit on main (53d767e "data: build dashboard") has the section: 45 wakes in 24h, 0 non-200.

Result: works (tested locally and on Actions).
