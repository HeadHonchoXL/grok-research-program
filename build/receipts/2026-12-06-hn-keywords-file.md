# Receipt: hn-keywords-file

Date: 2026-12-06 (Pacific)
Woken by: build-ci pass on cf4cd46 ("build: seen-again-count-label"), run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660261621
(seen-again-wake-event, the item above this one, was shipped by a parallel wake: see 2026-12-06-seen-again-wake-event.md. This wake took the next free item.)
Built in its own worktree: /workspace/hh-builds/hn-keywords-file

## What changed
- New `data/hn-keywords.txt`: one case-insensitive `grep -iE` regex per line, `#` comments. Today: `github actions`, `webhook`, `agent`, `\bMCP\b`, `\bLLMs?\b`, `\bcron\b`. Change the keywords with a commit or a /build idea, no script edit.
- `scripts/hn-watch-notify.sh`: reads the file (override with `HN_KEYWORDS_FILE`), tags every New and Climbing story with the first keyword that hits, and marks it in the HN watch comment as `· 🔑 \`keyword\``. The "Look at:" path now opens issues for any keyword hit (not just the three hardcoded words), and the Look at: issue body names the keyword.

## Runs (tested)
1. Local dry run, mixed fixture (3 stories):
```
keyword hit: agent <- The bitter lesson for agent memory
keyword hit: \bMCP\b <- Show HN: an MCP server for cron jobs
keyword hit: \bLLMs?\b <- Why LLMs fail
dry run: would open "Look at: Show HN: an MCP server for cron jobs" (HN item 1)
```
2. Local live run on `tests/fixtures/hn-109.json` (`SEEN_AGAIN_SKIP=true`, no webhook):
```
- #5 [The bitter lesson for agent memory](...) — 212 points · [discuss](...) · 🔑 `agent`
comment: https://github.com/HeadHonchoXL/grok-research-program/issues/70#issuecomment-7458951127
look-at-dedupe: HN item 50779419 already has issue #109, skipping
```
HN watch comment with the keyword marker: https://github.com/HeadHonchoXL/grok-research-program/issues/70#issuecomment-7458951127
3. Actions: `gh workflow run hn-frontpage.yml -f fixture=tests/fixtures/hn-109.json` → https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47660566849 (success, sha 32ea2e7)
```
keywords: github actions|webhook|agent|\bMCP\b|\bLLMs?\b|\bcron\b
keyword hit: agent <- The bitter lesson for agent memory
- #5 [The bitter lesson for agent memory](...) · 🔑 `agent`
seen-again webhook HTTP status: 200
webhook HTTP status: 200
```
