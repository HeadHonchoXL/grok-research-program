# Receipt: keyword-hit-stats

Date: 2026-12-06 (PT)
Code commit: f99a80d (shipped with `bash scripts/ship-build.sh keyword-hit-stats`: validate-test PASS, workflow-dup-keys-test PASS, offline fixtures 4/4)

## What was built
- `scripts/hn-watch-notify.sh`: every keyword hit appends one TSV row (Pacific time, keyword, HN id, title, run URL) to `data/hn-keyword-hits.tsv` (header row created if missing). Live runs write the repo file; dry runs (fixture suite) only write when `HN_KEYWORD_HITS_FILE` is set, and `tests/fixtures/hn-109.expect` now has `!keyword-hits: appended` so the fixture suite can never touch the data file.
- `scripts/hn-commit-keyword-hits.sh` + new "Commit keyword hits" step in `hn-frontpage.yml`: commits and pushes the TSV; on a rebase conflict it unions both sides' rows.
- `scripts/build-dashboard.sh`: new "HN keyword hits (last 7 days)" section, one row per keyword in `data/hn-keywords.txt` with 7-day hit count, `(dead)` at 0, and last-hit time.

## Commands
```
for i in 1 2; do HN_KEYWORD_HITS_FILE=/tmp/kh.tsv RUN_URL=local-run-$i NOTIFY_SKIP_COMMENT=true HN_WATCH_DRY=1 bash scripts/hn-watch-notify.sh tests/fixtures/hn-109.json; done
gh workflow run hn-frontpage.yml --ref main -f fixture=tests/fixtures/hn-109.json   # twice
bash scripts/build-dashboard.sh
```

## Actions runs (both success)
- https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688544216
- https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688592780
- A concurrent fixture dispatch (https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688548800) wrote a row at the same moment, so the conflict path ran for real: `keyword hits: rebase conflict (attempt 1), merging rows` then `keyword hits: pushed 41f149b (2 rows, attempt 2)`. The second dispatch logged `keyword hits: pushed 5c72607 (3 rows, attempt 1)`.

## data/hn-keyword-hits.tsv on main after the runs
```
time_pt	keyword	hn_id	title	run_url
2026-12-06T10:59:05-0800	agent	50779419	The bitter lesson for agent memory	https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688544216
2026-12-06T10:59:10-0800	agent	50779419	The bitter lesson for agent memory	https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688548800
2026-12-06T10:59:34-0800	agent	50779419	The bitter lesson for agent memory	https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688592780
```

## Rendered dashboard section (local render on main, 4 rows by then)
### HN keyword hits (last 7 days)

| Keyword | Hits (7d) | Last hit (PT) |
|---|---|---|
| `github actions` | 0 (dead) | never |
| `webhook` | 0 (dead) | never |
| `agent` | 4 | 2026-12-06T10:59:50-0800 |
| `\bMCP\b` | 0 (dead) | never |
| `\bLLMs?\b` | 0 (dead) | never |
| `\bcron\b` | 0 (dead) | never |
| `\bCI\b` | 0 (dead) | never |

## Learned
- Every hit so far is the hn-109 fixture replay (`agent`), so fixture dispatches inflate the counts and hide that every real keyword is dead today.
