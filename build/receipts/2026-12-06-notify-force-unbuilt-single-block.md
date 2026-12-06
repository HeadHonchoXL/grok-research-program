# notify-force-unbuilt-single-block

Date: 2026-12-06 (PST). Builder: HH builder (woken by build-ci fail, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687325490, sha 419242d).

## What was red
build-ci 47687325490 failed only on `tests/run-fixtures-negative-test.sh`: "BAD: control run failed (exit 1)" because `FAIL hn-109-forced`. The negative test copies `tests/fixtures/*.json` and `*.expect` into a temp dir but not `*.env`, so the new hn-109-forced fixture ran without `SEEN_AGAIN_FORCE_UNBUILT=true` and missed "treating built #109 as unbuilt". The normal `tests/run-fixtures.sh` passed 4/4 in the same run (it reads the real fixtures dir, env included).

## What shipped
- Code commit b94de55 (already on main): one SEEN_AGAIN_FORCE_UNBUILT block in `scripts/hn-watch-notify.sh` accepting `1` or `true`, bump skipped on forced runs, fixture `tests/fixtures/hn-109-forced.{json,env,expect}`.
- This commit: `tests/run-fixtures-negative-test.sh` also copies `tests/fixtures/*.env` into the temp dir.

## Run
- Local: `bash tests/run-fixtures-negative-test.sh` still red on the box, but for box-only reasons (hn-111 / hn-climb / hn-109-forced also fail locally in plain `tests/run-fixtures.sh`, which is 4/4 on Actions). Filed as backlog item local-fixtures-match-ci.
- Actions: pushed to main; build-ci result for this push is below.

## build-ci result
Run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687657393 (sha 013d02f): `tests/run-fixtures-negative-test.sh | PASS | 0 | 7s` (was FAIL in 47687325490). HH webhook HTTP 200. Checks still `fail` overall, now from a different script: `tests/validate-test.sh | FAIL` plus the standing research claim reds (C-001-04, C-001-11, C-002-06, C-005-09, C-006-06, C-006-12, C-007-36, C-007-37). That is the next red for the loop.
