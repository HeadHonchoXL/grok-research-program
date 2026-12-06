# Receipt: sweep-in-heartbeat-wake

- When: 2026-12-06 ~10:58 PST
- Woken by: build-ci webhook (sha 6bff0a6, result pass, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688365339, would_close [])
- Built: `scripts/sweep-log.sh [wake-event]` — runs `scripts/unshipped-builds.sh --ship`, then prepends a section (Pacific timestamp, wake event, `unshipped:` line, every `sweep:` line) to `data/unshipped-builds.md`, keeping the newest 48 sections. `SWEEP_PUSH=1` commits it as `data: unshipped sweep (<event>) [skip ci]` and pushes to main. BACKLOG header now tells every builder wake (heartbeat included) to run `SWEEP_PUSH=1 bash scripts/sweep-log.sh <wake event>` first.

## Commands run

```
bash scripts/sweep-log.sh build-ci
UNSHIPPED_NO_FETCH=1 bash scripts/sweep-log.sh heartbeat-test
```

## What happened

First run (real sweep over /workspace/hh-builds):

```
unshipped: 15 of 41 builder folders
sweep: shipping folders with unpushed commits, clean tracked tree, age >= 20m
sweep: SKIP keyword-hit-stats (0m old, under 20m, may still be in use)
sweep: SKIP keywords-from-issue-ops (1 uncommitted tracked files)
sweep: shipped 0, refused 0, skipped 2
sweep-log: wrote .../data/unshipped-builds.md (1 sections)
```

Second run prepended a new section on top (`2 sections`: `wake: heartbeat-test` above `wake: build-ci`), so newest-first ordering works. Both sections are in the committed `data/unshipped-builds.md`.

## Not yet proven

A real heartbeat-woken builder run writing its section with `SWEEP_PUSH=1` (this wake was build-ci). The next heartbeat wake that follows the BACKLOG header will do it; its commit will read `data: unshipped sweep (heartbeat) [skip ci]`.
