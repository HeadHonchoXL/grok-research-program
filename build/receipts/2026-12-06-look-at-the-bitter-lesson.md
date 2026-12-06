# Receipt: look-at-the-bitter-lesson

Date: 2026-12-06 (10:30 AM PST). Builder: HH builder, woken by build-ci pass on 619cf42 (build: forced-look-at-autoclose).

## Decision
Story: "The bitter lesson for agent memory" (https://hatchery.build/blog/the-bitter-lesson-for-agent-memory, issue #109, labeled hot).
Its point: let an agent search/SQL its own raw, immutable event log instead of pre-summarised memory.
Earlier runs already built the log itself (`scripts/event-log.py` + `event-log.yml`, `scripts/event-search.py` + `event-search.yml`, 1261 raw events in `data/event-search.jsonl`) but never wrote a receipt or checked this line off.
The missing piece was asking the log from anywhere, so this run built **event-ask**.

## What shipped
- `scripts/event-ask.sh "<FTS5 query>"` or `"sql SELECT ..."`: ingests fresh events, answers in markdown. Plain words with hyphens fall back to a quoted phrase.
- `.github/workflows/event-ask.yml`: an issue comment `/ask <query>` (or workflow_dispatch) searches the log, replies on the issue with the hits, reacts 👀, and POSTs `{event:'event-ask', issue, query, hits, reply_url, run_url}` to `BUILD_HH_WEBHOOK_URL`.

## Run (tested)
Local:
```
ASK_NO_INGEST=1 bash scripts/event-ask.sh '"bitter lesson"'   -> 8 hits
ASK_NO_INGEST=1 bash scripts/event-ask.sh 'sql SELECT kind, count(*) n FROM events GROUP BY kind ORDER BY n DESC'
  -> comment 482, run 307, commit 286, issue 132, receipt 37, log:group-a-wakes.log 12, log:heartbeat.log 5
ASK_NO_INGEST=1 bash scripts/event-ask.sh 'look-at dedupe'    -> 8 hits (quoted fallback)
python3 scripts/workflow-dup-keys.py                          -> duplicates: 0
```
On Actions:
- Trigger comment: `gh issue comment 109 --body '/ask "bitter lesson"'` -> https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7462531381
- Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685595021 (success, 14s)
- Log: `query '"bitter lesson"': 8 hits`, `reply: https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7462534792`, `webhook HTTP status: 200`
