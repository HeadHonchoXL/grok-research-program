# Receipt: dead-keyword-weekly-issue

Date: 2026-12-06 (PT)
Code commit: 7edcf63 (shipped with `bash scripts/ship-build.sh dead-keyword-weekly-issue`: validate-test PASS, workflow-dup-keys-test PASS)
Woken by: build-ci pass for 1081472 (https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47688810298)

## What was built
- `scripts/dead-keywords.sh`: same 7-day logic as the dashboard's "HN keyword hits" table. Lists dead keywords (0 hits in `data/hn-keyword-hits.tsv` over `DEAD_KW_DAYS`, default 7) and live ones, suggests up to 5 `/keyword \bword\b` replacements from current top-10 titles in `data/hn-frontpage.json` that no keyword matches (tech words first, then by rank), comments it all on the "HN watch" issue (#70), and POSTs `{event:'dead-keywords', keywords, suggestions, comment_url, run_url}` to `BUILD_HH_WEBHOOK_URL`. `DEAD_KW_DRY=1` prints without commenting or posting.
- `.github/workflows/dead-keywords.yml`: weekly (Mondays 16:00 UTC = 8am PT) plus `workflow_dispatch` (input `days`). Fails unless the webhook returns 200.

## Commands
```
DEAD_KW_DRY=1 bash scripts/dead-keywords.sh
gh workflow run dead-keywords.yml --ref main
```

## Actions run
- https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47689159473 (success)
- Comment: https://github.com/HeadHonchoXL/grok-research-program/issues/70#issuecomment-7463041298
- Log: `dead-keywords: 7 dead, 1 live (last 7d)`, suggestions math, open-weight, models, tencent, problems, `dead-keywords webhook HTTP status: 200`

## Webhook body sent
```
{"event":"dead-keywords","keywords":["github actions","webhook","\\bMCP\\b","\\bLLMs?\\b","\\bcron\\b","\\bCI\\b","\\bautomation\\b"],"suggestions":["math","open-weight","models","tencent","problems"],"comment_url":"https://github.com/HeadHonchoXL/grok-research-program/issues/70#issuecomment-7463041298","run_url":"https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47689159473"}
```

## Next
Added backlog items dead-keyword-swap-handler and dead-keyword-suggest-from-history.
