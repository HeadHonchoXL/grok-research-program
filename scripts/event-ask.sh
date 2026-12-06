#!/usr/bin/env bash
# event-ask: answer a question from the raw event log (bitter lesson for agent memory, issue #109).
# Usage: scripts/event-ask.sh "<FTS5 query>"   or   scripts/event-ask.sh "sql SELECT ..."
# Ingests fresh events first (unless ASK_NO_INGEST=1), then prints a markdown answer to stdout.
set -uo pipefail
cd "$(dirname "$0")/.."
q="${1:?usage: event-ask.sh <query | sql SELECT ...>}"
limit="${ASK_LIMIT:-8}"
[ "${ASK_NO_INGEST:-}" = "1" ] || python3 scripts/event-search.py ingest >/dev/null 2>/tmp/event-ask-ingest.err
echo "**/ask** \`$q\`"
echo
echo '```'
case "$q" in
  sql\ *|SQL\ *)
    python3 scripts/event-search.py sql "${q#* }" 2>&1 | head -60 ;;
  *)
    out="$(python3 scripts/event-search.py query "$q" "$limit" 2>&1)" || out="$(python3 scripts/event-search.py query "\"${q//\"/}\"" "$limit" 2>&1)"
    echo "$out" ;;
esac
echo '```'
echo
echo "_Searched $(wc -l < data/event-search.jsonl) raw events in data/event-search.jsonl (commits, receipts, logs, issues, comments, runs)._"
