#!/usr/bin/env bash
# Compare two hn-frontpage.json files and print {"new":[...], "climbing":[...]}:
#   new      - stories that entered the top 10 since the previous snapshot
#   climbing - stories already in the top 10 whose score rose by >= threshold (prev_score, gain added)
# Usage: scripts/hn-diff.sh <prev.json> <new.json> [force] [climb_threshold]
#   force=true treats the new #1 story as new even when it was already there (for proving the path).
#   climb_threshold defaults to 100; lower it to prove the Climbing path.
set -euo pipefail
prev="${1:?prev json}"
new="${2:?new json}"
force="${3:-false}"
threshold="${4:-100}"
[ -n "$threshold" ] || threshold=100
if [ ! -s "$prev" ]; then echo '{"stories":[]}' > "$prev"; fi
jq -n --slurpfile p "$prev" --slurpfile n "$new" --arg force "$force" --argjson th "$threshold" '
  ($p[0].stories // [] | map({key: (.id|tostring), value: (.score // 0)}) | from_entries) as $old
  | ($n[0].stories // []) as $cur
  | { new: [ $cur[] | select(($old[.id|tostring] == null) or ($force == "true" and .rank == 1)) ],
      climbing: [ $cur[] | (.id|tostring) as $k
                  | select($old[$k] != null and ($force != "true" or .rank != 1))
                  | select(((.score // 0) - $old[$k]) >= $th)
                  | . + {prev_score: $old[$k], gain: ((.score // 0) - $old[$k])} ] }'
