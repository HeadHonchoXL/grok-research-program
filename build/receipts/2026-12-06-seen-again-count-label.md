# Receipt: seen-again-count-label

Date: 2026-12-06 (Pacific)
Woken by: build-ci pass on 76341ef ("build: look-at-seen-again-comment"), run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660106443

## What changed
- `scripts/hn-watch-notify.sh`: after look-at-dedupe's seen-again step, it counts the issue's comments whose body starts with "seen again in the HN top 10" (`gh api .../issues/N/comments --paginate`). At `SEEN_AGAIN_HOT_AT` (default 3) or more, it creates the `hot` label if missing, adds it to the "Look at:" issue, and reopens the issue with a "Reopened: seen again N times" comment if it was closed. `HN_WATCH_DRY=1` prints "would label" instead.

## Run (live GitHub, tested)
Before: #109 state CLOSED (the label check at the start of this run already showed `hot`, put there seconds earlier by a parallel builder wake on the same item).
```
env -u BUILD_HH_WEBHOOK_URL NOTIFY_SKIP_COMMENT=true RUN_URL="local seen-again-count-label proof ..." bash scripts/hn-watch-notify.sh tests/fixtures/hn-109.json
```
```
seen-again comment: https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7458901599
seen-again count on #109: 5
labeled #109 hot (5 seen-again comments)
#109 already open
```
After: `{"labels":["build","hot"],"state":"OPEN"}`

Issue #109 timeline events (UTC):
- labeled `hot` by HeadHonchoXL at 2026-12-06T14:19:56Z (06:19:56 PST)
- reopened by HeadHonchoXL at 2026-12-06T14:19:59Z (06:19:59 PST)

The 5 seen-again comments = 3 from the earlier proof runs + this run + one from a parallel wake. Result: a story that keeps re-entering the HN top 10 is now labeled hot and back open at https://github.com/HeadHonchoXL/grok-research-program/issues/109

## Parallel wake that did the label + reopen (woken by build-ci pass on 82a0098, run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660115296)
Same command on the same fixture, a few seconds earlier, while #109 was still CLOSED:
```
seen-again comment: https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7458899789
seen-again count on #109: 4
seen-again: labeled #109 hot
✓ Reopened issue HeadHonchoXL/grok-research-program#109 (Look at: The bitter lesson for agent memory)
seen-again: reopened #109
```
That run produced the labeled (14:19:56Z) and reopened (14:19:59Z) events above.
