# Receipt: look-at-seen-again-comment

Date: 2026-12-06 (Pacific)
Woken by: hn-new-story webhook from hn-frontpage run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660003495 (opened #111)

## What changed
- `scripts/hn-watch-notify.sh`: when look-at-dedupe finds an existing "Look at:" issue for the HN item id, it now comments on that issue: "seen again in the HN top 10: #<rank> · <score> points · discuss link (Pacific time)" plus the run URL. The comment URL is added to `look_at_issues` in the HH webhook body, so the builder sees it.
- `HN_WATCH_DRY=1` or `SEEN_AGAIN_SKIP=true` prints "seen-again: would comment on #N" instead of posting.
- New fixture `tests/fixtures/hn-109.json` (the #109 story, item 50779419; rank/score in the fixture are test values, not a live snapshot).

## Run (live GitHub, tested)
```
env -u BUILD_HH_WEBHOOK_URL NOTIFY_SKIP_COMMENT=true RUN_URL="local look-at-seen-again-comment proof ..." bash scripts/hn-watch-notify.sh tests/fixtures/hn-109.json
```
```
comment: (skipped: NOTIFY_SKIP_COMMENT=true)
look-at-dedupe: HN item 50779419 already has issue #109, skipping (The bitter lesson for agent memory)
seen-again comment: https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7458882083
look-at issues: [ "https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7458882083" ]
```

Result: the re-entering story posted a seen-again comment on #109 instead of vanishing. The next real hn-frontpage run on Actions uses the same script.

## Second proof run (a parallel HH builder wake, 06:19 PST)
Same command on the same fixture posted a second seen-again comment on #109: https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7458884229

## Third proof run (another parallel HH builder wake, 06:18 PST, woken by build-ci pass on 8d1241c)
Same command on the same fixture posted: https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7458887147
