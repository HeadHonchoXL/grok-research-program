# Receipt: look-at-dedupe

Date: 2026-12-06 (Pacific)
Woken by: build-ci pass on 67fdb5a ("Cycle 005: T1-T4"), run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659662627

## What changed
- `scripts/hn-watch-notify.sh`: before opening a "Look at:" issue, lists every open **and closed** "Look at:" issue and skips when one body already has `item?id=<HN id>` (regex with a non-digit boundary, so id 5077941 does not match 50779419).
- New env `NOTIFY_SKIP_COMMENT=true` skips the HN watch comment, and `HN_WATCH_DRY=1` prints "would open" instead of opening, so the script can be run locally without touching issues.
- Merged a second, overlapping dedupe block another builder run had committed (wip 2c18191) into one block.

## Run 1: the #109 story again (should skip)
```
env -u BUILD_HH_WEBHOOK_URL NOTIFY_SKIP_COMMENT=true RUN_URL="local look-at-dedupe proof" bash scripts/hn-watch-notify.sh /tmp/dedupe-109.json
```
Fixture: `{"new":[{"rank":5,"id":50779419,"title":"The bitter lesson for agent memory",...}]}`
```
comment: (skipped: NOTIFY_SKIP_COMMENT=true)
look-at-dedupe: HN item 50779419 already has issue #109, skipping (The bitter lesson for agent memory)
look-at issues: []
BUILD_HH_WEBHOOK_URL not set, skipping webhook
```

## Run 2: control, a fresh id that is a prefix of 50779419 (should NOT skip)
```
dry run: would open "Look at: A webhook agent test (prefix of 50779419)" (HN item 5077941)
look-at issues: []
BUILD_HH_WEBHOOK_URL not set, skipping webhook
```

Result: #109 (closed) is found and the story is skipped; an unseen id still goes down the open-issue path. Tested locally against live GitHub issues. The next real hn-frontpage run on Actions uses the same script.
