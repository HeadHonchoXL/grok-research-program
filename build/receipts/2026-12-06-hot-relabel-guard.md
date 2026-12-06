# Receipt: hot-relabel-guard

Date: 2026-12-06 (PST)
Woken by: `{event:'look-at-seen-again', issue:109, rank:5, score:212}` from hn-frontpage run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685978629 (comment https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7462588348).

## What

Companion to **hot-skips-built-lines** (5af9b86, which removes `hot` from Look at: issues whose backlog line is checked). Without a guard, the very next seen-again on #109 (10 seen-again comments, line checked by look-at-the-bitter-lesson) would put `hot` straight back.

- `scripts/hn-watch-notify.sh`: before the seen-again-count-label step, grep `build/BACKLOG.md` for `- [x] ... (from issue #N`; when the line is built, print `seen-again: #N backlog line already built, not labeling hot (hot-skips-built-lines)` and skip the label/reopen.
- `tests/fixtures/hn-109.expect`: new required line `seen-again: #109 backlog line already built, not labeling hot`, so tests/run-fixtures.sh (run-all in build-ci) checks the guard on every push.

## Ran (tested, local)

```
NOTIFY_SKIP_COMMENT=true HN_WATCH_DRY=1 bash scripts/hn-watch-notify.sh tests/fixtures/hn-109.json
...
look-at-dedupe: HN item 50779419 already has issue #109, skipping (The bitter lesson for agent memory)
seen-again count on #109: 10
seen-again: #109 backlog line already built, not labeling hot (hot-skips-built-lines)

bash tests/run-fixtures.sh
PASS hn-109
PASS hn-climb
fixtures: 2 passed, 0 failed, 0 skipped
```

## Actions

The push of this commit runs build-ci.yml (run-all -> run-fixtures with the new expect line) and POSTs back to the HH builder webhook. Run URL: see the build-ci run for commit "build: hot-relabel-guard" on https://github.com/HeadHonchoXL/grok-research-program/actions/workflows/build-ci.yml (not captured at receipt time).
