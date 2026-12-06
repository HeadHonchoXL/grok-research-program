# Receipt: look-at-seen-again-comment

Date: 2026-12-06 06:19 PST (HH builder, woken by hn-new-story webhook from run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660027476)

## What was built
`scripts/hn-watch-notify.sh`: when look-at-dedupe finds an existing "Look at:" issue for an HN item, it no longer just skips. It comments "seen again in the HN top 10" with rank, score, discuss link, Pacific time and the run URL on that issue, and adds the comment URL to `look_at_issues` in the HN webhook body. `HN_WATCH_DRY=1` or `SEEN_AGAIN_SKIP=true` prints the comment instead of posting.

Fixture: `tests/fixtures/hn-109.json` (the #109 story, HN item 50779419, rank 5, 212 points).

## Command
```
NOTIFY_SKIP_COMMENT=true RUN_URL='local run (HH builder, look-at-seen-again-comment)' bash scripts/hn-watch-notify.sh tests/fixtures/hn-109.json
```

## Output (tail)
```
look-at-dedupe: HN item 50779419 already has issue #109, skipping (The bitter lesson for agent memory)
seen-again comment: https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7458884229
look-at issues: [
  "https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7458884229"
]
```

## Result
Tested. Comment posted on #109: https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7458884229
No duplicate "Look at:" issue was opened. Runs in Actions on the next hn-frontpage run that sees a re-entering keyword story.
