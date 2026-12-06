# Receipt: seen-again-wake-event

Date: 2026-12-06 (Pacific)
Woken by: build-ci pass on 3e44286 (build: builder-own-worktree), run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660181560
Built from worktree: /workspace/hh-builds/seen-again-count-label (scripts/builder-worktree.sh). The top item (seen-again-count-label) had already shipped from a parallel run (cf4cd46), so this run took the next one.

## What changed
- `scripts/hn-watch-notify.sh`: right after a seen-again comment is posted on an existing "Look at:" issue, POST `{event:'look-at-seen-again', issue, title, rank, score, comment_url, run_url}` to `BUILD_HH_WEBHOOK_URL` (bearer `BUILD_HH_WEBHOOK_KEY`) and print `seen-again webhook HTTP status: <code>`. The existing hn-new-story POST is unchanged.
- `.github/workflows/hn-frontpage.yml`: new `fixture` dispatch input. When set, the notify step runs on that file instead of the live diff and skips the HN watch comment, so the seen-again path can be proven on Actions with the real secrets.

## Run (live Actions, tested)
```
gh workflow run hn-frontpage.yml -f fixture=tests/fixtures/hn-109.json
```
Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660341147 (conclusion: success)
```
look-at-dedupe: HN item 50779419 already has issue #109, skipping (The bitter lesson for agent memory)
seen-again comment: https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7458922274
seen-again webhook HTTP status: 200
seen-again count on #109: 7
labeled #109 hot (7 seen-again comments)
webhook HTTP status: 200
```
Result: the seen-again comment fired its own look-at-seen-again wake to the HH builder (HTTP 200), alongside the usual hn-new-story wake (HTTP 200). The seen-again-count-label step also ran in the same Actions run and kept #109 labeled hot.
