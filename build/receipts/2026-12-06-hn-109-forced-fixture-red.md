# Receipt: hn-109-forced-fixture-red

Date: 2026-12-06 (America/Los_Angeles)
Woken by: build-ci webhook, sha e75fa70, result fail, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687336649

## What was red
build-ci run 47687336649 "Test suite" step: `tests/run-fixtures-negative-test.sh | FAIL` — its control run printed `FAIL hn-109-forced` / `BAD: control run failed (exit 1)`, while plain `tests/run-fixtures.sh` in the same job passed 4/4.

## Cause
The negative test copies fixtures to a temp FIXTURE_DIR with `cp tests/fixtures/*.json tests/fixtures/*.expect`. The hn-109-forced fixture (added by notify-force-unbuilt-single-block) also needs `hn-109-forced.env` (SEEN_AGAIN_FORCE_UNBUILT=true). Without it the forced path never runs and the expect lines `treating built #109 as unbuilt` etc. are missing.

Second issue seen locally: scripts/hn-watch-notify.sh wrote scratch files to fixed /tmp names (/tmp/hn-diff-tagged.json, /tmp/hn-comment.md, ...). With several builder runs on this box, two fixture runs read each other's files (hn-111 / hn-climb failed with the wrong stories in the planted run).

## Fix
- tests/run-fixtures-negative-test.sh: also `cp tests/fixtures/*.env "$tmp"/`.
- scripts/hn-watch-notify.sh: `scratch="$(mktemp -d)"`, all /tmp/ scratch paths moved under it (nothing else in the repo reads those files).

## Runs (local, this box)
```
$ bash tests/run-fixtures-negative-test.sh   -> exit 0
ok: control run passed (exit 0)        (fixtures: 4 passed, 0 failed)
ok: planted run failed (exit 1)
ok: planted line reported as present
ok: hn-109 marked FAIL
PASS run-fixtures-negative-test

$ bash tests/run-all.sh   -> exit 0
### tests/run-all.sh: 10 passed, 0 failed
```

## Actions
Pushed as "build: hn-109-forced-fixture-red"; commit 36decd4. Its own build-ci run was folded into the next push; the first build-ci run containing it, https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688105201 (sha 0d5b27b), finished green: `tests/run-fixtures-negative-test.sh | PASS | 0 | 7s`, `### tests/run-all.sh: 12 passed, 0 failed`, `checks result: pass`.

Note: another builder run had shipped the same one-line .env copy in d531a41 a minute earlier; the rebase kept theirs, so this commit's code change is the per-run scratch dir in hn-watch-notify.sh.
