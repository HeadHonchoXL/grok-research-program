# Receipt: ask-webhook-answer-in-body

Date: 2026-12-06 (Pacific), ~10:47 AM PT
Code commit: 419242d ("build: ask-webhook-answer-in-body (code)")
Woken by: hn-new-story webhook ("The bitter lesson for agent memory", hn-frontpage run 47687153797)

## What shipped
- `.github/workflows/event-ask.yml` "Wake HH builder" step now cuts the reply to its first 1500 characters (`head -c 1500 /tmp/answer.md`) and adds it to the webhook body as `answer`, so the woken builder sees the /ask result without opening the issue. The body (no secrets in it) is echoed with `jq .` in the log.

## Commands run
Local:
```
$ python3 scripts/workflow-dup-keys.py .   -> duplicates: 0, parse errors: 0
$ bash scripts/validate.sh                 -> all OK, exit 0
$ bash scripts/event-ask.sh '"bitter lesson"' | head -c 1500 | jq -Rs  -> answer_len 1494, starts "**/ask** `\"bitter lesson\"`"
```
Actions:
```
$ gh workflow run event-ask.yml -f query='"bitter lesson"' -f issue=109
```
Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687329906 (head 419242d), conclusion success.

Log excerpt:
```
webhook body (answer is first 1500 chars of the reply):
  "event": "event-ask",
  "issue": "109",
  "query": "\"bitter lesson\"",
  "hits": "8",
  "reply_url": "https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7462786400",
  "run_url": "https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687329906",
  "answer": "**/ask** `\"bitter lesson\"`\n\n```\nquery '\"bitter lesson\"': 8 hits\n- 2026-12-06T18:29:49Z comment comment on #109 ...
webhook HTTP status: 200
```
Reply on the issue: https://github.com/HeadHonchoXL/grok-research-program/issues/109#issuecomment-7462786400

Note: the first dispatch (run 47687291267) ran on the old head because my push lost a race (`cannot lock ref`); re-pushed after rebase and re-dispatched.
