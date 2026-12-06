# Receipt: fixture-dispatch-unbuilt-case

Date: 2026-12-06 (America/Los_Angeles)

## What was built
- `hn-frontpage.yml` gets a `force_unbuilt` boolean dispatch input, passed to the notify step as `SEEN_AGAIN_FORCE_UNBUILT`.
- `scripts/hn-watch-notify.sh`: with `SEEN_AGAIN_FORCE_UNBUILT=true` a built Look at: issue (#109) is treated as unbuilt for the seen-again wake, so the webhook branch runs (the bump is still skipped on a forced run).
- `scripts/fixture-dispatch-check.sh` takes extra dispatch inputs via `FIXTURE_INPUTS`.
- `build-ci.yml` fixture-dispatch job now dispatches hn-frontpage twice on `tests/fixtures/hn-109.json`: once plain (expects the skip line) and once with `-f force_unbuilt=true` (expects `seen-again webhook HTTP status: 200`).

## Red run that woke this builder
- Commit e7eaa4e (first code push) defined `force_unbuilt` and `SEEN_AGAIN_FORCE_UNBUILT` twice in hn-frontpage.yml, so the dispatch got HTTP 422 "already defined": https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686795699
- Fixed in 812df4a (dedupe input/env).

## Proof (tested)
Command: push of 812df4a, then `gh run watch 47686867026`.

build-ci run (success): https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686867026

| branch | child run | required log line | result |
|---|---|---|---|
| built (skip) | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686878907 | `seen-again wake: skipped, #109 already built` | PASS |
| forced unbuilt (wake) | https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686949278 | `seen-again webhook HTTP status: 200` | PASS |

Both branches of the seen-again wake are now tested end to end on Actions on every push.
