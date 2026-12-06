# Receipt: seen-again-bump-in-workflow

Date: 2026-12-06 (America/Los_Angeles)
Woken by: `hn-new-story` webhook from fixture run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660566849

## What was built
- `scripts/hn-watch-notify.sh`: right after a seen-again comment (and its webhook POST), it now pulls main, runs `NO_COMMIT=1 python3 scripts/bump-look-at.py <issue> build/BACKLOG.md`, and when the backlog changed commits `backlog: bump #N (seen again)` and pushes it from the same hn-frontpage job. Toggle: `SEEN_AGAIN_BUMP=false`.
- Fixtures can now carry `"forced_keyword": true` per story, so a fixture can drive the Look at: path for a story whose title has no keyword.
- New fixture `tests/fixtures/hn-111.json` (HN item 50716565, issue #111).

Note: the top unchecked item (look-at-the-bitter-lesson) was being built live by another builder run in the main checkout (scripts/event-log.py, event-log.yml), so this run took the next item instead.

## Commands
```
# local dry runs
NOTIFY_SKIP_COMMENT=true HN_WATCH_DRY=1 bash scripts/hn-watch-notify.sh tests/fixtures/hn-111.json
#  -> look-at-dedupe: HN item 50716565 already has issue #111, skipping (How Hot Are Mitochondria?)
NOTIFY_SKIP_COMMENT=true HN_WATCH_DRY=1 bash scripts/hn-watch-notify.sh tests/fixtures/hn-109.json
#  -> look-at-dedupe: HN item 50779419 already has issue #109, skipping (...)   (CI fixture still passes)

# real run on Actions
gh workflow run hn-frontpage.yml -f fixture=tests/fixtures/hn-111.json
```

## Actions runs
- https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660697350 — first try: no Look at: match (title has no keyword), so no bump. Led to the per-fixture `forced_keyword` field.
- https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660771603 — success. Log:
```
look-at-dedupe: HN item 50716565 already has issue #111, skipping (How Hot Are Mitochondria?)
seen-again comment: https://github.com/HeadHonchoXL/grok-research-program/issues/111#issuecomment-7458984853
seen-again webhook HTTP status: 200
bump-look-at: moved issue #111 line from line 189 to line 53
seen-again bump: committed bbbb99a 'backlog: bump #111 (seen again)' pushed=yes
seen-again count on #111: 1
webhook HTTP status: 200
```
- Commit on main: bbbb99a `backlog: bump #111 (seen again)`.

## Afterwards
#111 is a forced-test story, so this build commit moves its line back to the bottom of the backlog (it would otherwise jump ahead of real work and trip the new bump-look-at-in-ci check that expects #109 on top). Follow-up backlog item: fixture-forced-look-at-no-bump.
