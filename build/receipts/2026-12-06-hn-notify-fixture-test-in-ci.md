# Receipt: hn-notify-fixture-test-in-ci

Date: 2026-12-06 (Pacific)
Woken by: build-ci pass on a1cdc16 ("build: look-at-dedupe (Actions proof)"), run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660256959
Note: the top item (seen-again-wake-event) was already being shipped by a parallel wake (d817099 / 43ef5b1), so this run took the next one.

## What changed
- `tests/hn-notify-fixture.sh`: runs `env -u BUILD_HH_WEBHOOK_URL NOTIFY_SKIP_COMMENT=true HN_WATCH_DRY=1 bash scripts/hn-watch-notify.sh tests/fixtures/hn-109.json` and fails unless the output has `look-at-dedupe: HN item 50779419 already has issue #109`. Posts nothing.
- `.github/workflows/build-ci.yml`: new step "HN notify fixture test (look-at-dedupe on #109)" (with `GH_TOKEN`, job gets `issues: read`); a non-zero exit sets checks `result=fail`, which also wakes Group B.
- Fixture `tests/fixtures/hn-109.json` was already in the repo.

## Run (tested)
Local: `GH_TOKEN=$(gh auth token) bash tests/hn-notify-fixture.sh`
```
look-at-dedupe: HN item 50779419 already has issue #109, skipping (The bitter lesson for agent memory)
hn-watch-notify exit: 0
PASS hn-notify-fixture: dedupe path found #109
```

Actions: push of 4b35028 ("build: hn-notify-fixture-test-in-ci") -> build-ci run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660437064 (conclusion: success)
```
look-at-dedupe: HN item 50779419 already has issue #109, skipping (The bitter lesson for agent memory)
PASS hn-notify-fixture: dedupe path found #109
checks result: pass
webhook HTTP status: 200
```
Result: the dedupe path is now checked on every push to main.
