# Receipt: fixture-dispatch-in-ci

Date: 2026-12-06 (Pacific)
Woken by: build-ci webhook for 61c0ed9 (result pass, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685855966)

## What was built
- `scripts/fixture-dispatch-check.sh [fixture] [expect]`: runs `gh workflow run hn-frontpage.yml -f fixture=tests/fixtures/hn-109.json`, finds the dispatched run, waits for it, and passes only if the child concluded `success` and its log has `seen-again webhook HTTP status: 200`. Writes a table row (fixture, child run, conclusion, line) to `$GITHUB_STEP_SUMMARY`.
- `build-ci.yml`: new job `fixture-dispatch`. On push it runs only when the push touched `scripts/hn-*.sh` (`git diff before..sha`); on `workflow_dispatch` it runs when the new `fixture_dispatch=true` input is set. Added `actions: write` so the job's token can dispatch.

## Runs
1. Local: `bash scripts/fixture-dispatch-check.sh`
   - child https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685995121 → success, `seen-again webhook HTTP status: 200`, `fixture-dispatch: PASS`
2. Actions: `gh workflow run build-ci.yml --ref main -f fixture_dispatch=true`
   - build-ci run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686149458 → success (jobs build-ci + fixture-dispatch both green; HH webhook HTTP 200)
   - child hn-frontpage run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686159306 → `seen-again webhook HTTP status: 200`, `fixture-dispatch: PASS`

## Notes
Each fixture dispatch posts a real seen-again comment on #109, fires the look-at-seen-again HH webhook, and can commit a `backlog: bump #109` line, so it adds one more wake per hn-script push.
