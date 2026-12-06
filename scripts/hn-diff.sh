#!/usr/bin/env bash
# Compare two hn-frontpage.json files and print the stories that entered the top 10 as a JSON array.
# Usage: scripts/hn-diff.sh <prev.json> <new.json> [force]
#   force=true treats the new #1 story as new even when it was already there (for proving the path).
set -euo pipefail
prev="${1:?prev json}"
new="${2:?new json}"
force="${3:-false}"
if [ ! -s "$prev" ]; then echo '{"stories":[]}' > "$prev"; fi
jq -n --slurpfile p "$prev" --slurpfile n "$new" --arg force "$force" '
  ($p[0].stories // [] | map(.id)) as $old
  | ($n[0].stories // []) as $cur
  | [ $cur[] | select((.id as $i | $old | index($i) | not) or ($force == "true" and .rank == 1)) ]'
