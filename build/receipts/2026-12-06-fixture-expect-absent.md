# Receipt: fixture-expect-absent

Date: 2026-12-06 (America/Los_Angeles)
Woken by: `build-ci` webhook (pass, sha c7841ef "build: ci-tests-dir-runner", run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685866172). The top item (fixture-dispatch-in-ci) was being built live by another builder run in the main checkout, so this run took the next item in its own worktree (`/workspace/hh-builds/fixture-expect-absent`).

## What was built
- `tests/run-fixtures.sh`: an `.expect` line starting with `!` now means "the rest must NOT appear in the output"; a hit prints `present (must be absent): ...` and fails the fixture.
- `tests/fixtures/hn-109.expect`: added `!dry run: would open`, so a regression that re-opens a Look at: issue for #109's story fails CI.
- `tests/fixtures/hn-111.json` + `hn-111.expect` (Mitochondria story, from `tests/manual/hn-111-forced.json`, run without FORCE_KEYWORD): must show `### New` and the title, and must NOT show `keyword hit:`, `dry run: would open` or `look-at-dedupe:`.

## Commands
```
bash tests/run-fixtures.sh                       # local: fixtures: 3 passed, 0 failed
echo '!look-at-dedupe: HN item 50779419' >> tests/fixtures/hn-109.expect && bash tests/run-fixtures.sh
                                                 # negative check: exit 1, "present (must be absent): look-at-dedupe: HN item 50779419", FAIL hn-109 (then reverted)
git push origin HEAD:main                        # e9314d4 build: fixture-expect-absent
```

## Actions run
https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686149458 — success. Log:
```
  ok absent: dry run: would open
PASS hn-109
  ok absent: keyword hit:
  ok absent: dry run: would open
  ok absent: look-at-dedupe:
PASS hn-111
PASS hn-climb
fixtures: 3 passed, 0 failed, 0 skipped
### tests/run-all.sh: 2 passed, 0 failed
checks result: pass
webhook HTTP status: 200
```
