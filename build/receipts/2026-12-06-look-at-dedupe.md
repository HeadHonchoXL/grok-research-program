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


## Actions proof (added by a second builder run)
The first two dispatches after wip 2c18191 went red on the overlapping dedupe block's jq quoting (`failed to parse jq expression ... contains(item?id=50781297)`): runs 47659800688 and 47659822304. With the merged block from 319791c:

```
gh workflow run hn-frontpage.yml -f force_new=true -f force_keyword=true   # twice
```
- Run A https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660003495 (success): forced #1 story (HN 50716565) had no issue yet, so it opened #111, dispatched label-to-backlog for #111, webhook HTTP 200.
- Run B https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660027476 (success): same story, `look-at-dedupe: HN item 50716565 already has issue #111, skipping (How Hot Are Mitochondria?)`, look-at issues [], webhook HTTP 200.

Tested on Actions: the dedupe holds across back-to-back runs.
