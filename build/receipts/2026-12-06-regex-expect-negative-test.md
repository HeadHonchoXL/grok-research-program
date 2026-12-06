# Receipt: regex-expect-negative-test (2026-12-06, PST)

Woken by build-ci on 7fb52bf (`build: ask-webhook-answer-in-body`, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687404288) with checks result fail.

## Why 7fb52bf was red (hn-109-forced-fixture-red)
- Failing rows: `FAIL hn-109-forced` inside `tests/run-fixtures-negative-test.sh` control run ("missing: treating built #109 as unbuilt", "present (must be absent): no wake, no bump").
- Cause: at 7fb52bf the negative test copied only `*.json` and `*.expect` into its temp dir, so `hn-109-forced.env` (`SEEN_AGAIN_FORCE_UNBUILT=true`) was missing and the forced fixture ran unforced. `git show 7fb52bf:tests/run-fixtures-negative-test.sh | grep -c '\.env'` = 0.
- Already fixed on main by d531a41 (copies `tests/fixtures/*.env`). build-ci run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687522569: `PASS tests/run-fixtures-negative-test.sh (exit 0, 9s)`, `PASS tests/run-fixtures.sh (exit 0, 5s)`. Backlog line checked off.

## New: tests/run-fixtures-regex-test.sh
Copies fixtures (json, expect, env) to a temp FIXTURE_DIR, plants on hn-109:
- `~zz-never-printed-[0-9]{9}-regex-plant` (cannot match)
- `!~look-at-dedupe: HN item 5077941[0-9]` (always matches)

and passes only when run-fixtures.sh exits 1, reports both lines, and marks hn-109 FAIL. Picked up by tests/run-all.sh with no workflow edit.

Command: `bash tests/run-fixtures-regex-test.sh` (local, worktree /workspace/hh-builds/regex-expect-negative-test)

```
  missing regex: zz-never-printed-[0-9]{9}-regex-plant
  regex present (must be absent): look-at-dedupe: HN item 5077941[0-9]
FAIL hn-109
ok: run-fixtures exited 1
ok: unmatched ~ line reported as missing regex
ok: matching !~ line reported as present
ok: hn-109 marked FAIL
run-fixtures-regex-test: PASS
EXIT=0
```

Local note: hn-111 and hn-climb also failed in that local run because other notify runs on the box were sharing /tmp scratch files at the same time (another run is moving hn-watch-notify.sh to a per-run scratch dir). The test only asserts on hn-109.

## Actions
Pushed as cbacbbc. build-ci run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687848806:
- `run-fixtures-regex-test: PASS` / `PASS tests/run-fixtures-regex-test.sh (exit 0, 4s)`
- `PASS tests/run-fixtures-negative-test.sh (exit 0, 9s)`, `PASS tests/run-fixtures.sh (exit 0, 4s)`
- One unrelated red row: `FAIL tests/validate-test.sh` (SC2016 in issue-ops-build.yml:106 from issue-ops-help 87b3154); already fixed on main by 20baba5 (issue-ops-help-lint-fix).
