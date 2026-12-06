# Receipt: dashboard-snapshots-section

- Date: 2026-12-06 (PST)
- Woken by: build-ci pass webhook for eb80543 ("build: github-events-snapshot")
- Commits: b781ea3 (script), 32e341b (`fetch-depth: 0` in build-dashboard.yml so per-file commit times are real in Actions)

## What was built

`scripts/build-dashboard.sh` now writes a **Snapshots** section in `build/DASHBOARD.md`:

- **HN top 3**: title, score, link from `data/hn-frontpage.json` plus its fetched time.
- **Last chain**: Finished / Parent run / Overall from `data/chain-last.md`, plus one line per fan-out child (workflow, conclusion, run URL).
- **Snapshot age**: one row per `data/*.json` with last commit time (Pacific), age in minutes, and **STALE** when older than 2 hours.

## Commands

```
bash scripts/build-dashboard.sh          # local run, section rendered
git push                                 # b781ea3, 32e341b
gh workflow run build-dashboard.yml --ref main
gh run watch 47658982549 --exit-status   # success
```

## Actions runs

- https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658942892 — success (before fetch-depth fix)
- https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658982549 — success, committed 13d0ba2 "data: build dashboard" (Generated 2026-12-06 06:07:50 PST)

## Rendered section (from the Actions-committed DASHBOARD.md)

```
### Last chain
- Finished: 2026-12-06 06:06:05 PST
- Parent run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658773431
- Overall: success
- `github-status.yml`: success (.../runs/47658785605)
- `hn-frontpage.yml`: success (.../runs/47658788253)
- `repo-pulse.yml`: success (.../runs/47658790575)

### Snapshot age (stale = older than 2 hours, by last commit time)
| File | Last committed (PT) | Age | State |
| `data/github-events.json` | 2026-12-06 06:04 PST | 3 min | fresh |
| `data/github-status.json` | 2026-12-06 06:05 PST | 2 min | fresh |
| `data/hn-frontpage.json` | 2026-12-06 06:05 PST | 1 min | fresh |
| `data/repo-pulse.json` | 2026-12-06 06:05 PST | 1 min | fresh |
```

HN top 3 rendered: #1 OpenSSH composite ML-DSA 87 / ECDSA p384 (274), #2 How Hot Are Mitochondria? (62), #3 MAI Transcribe 2.5 (301).

## Notes

- chain-result-webhook and hn-watch-score-climb were already being built by parallel builder runs in the same checkout, so this run took the next free item. While reading, this run briefly overwrote the in-progress `scripts/hn-diff.sh`; it was rewritten to the `{new, climbing}` output (with `prev_score`, `gain`) that the in-progress `hn-watch-notify.sh` expects, and left uncommitted for that run.
