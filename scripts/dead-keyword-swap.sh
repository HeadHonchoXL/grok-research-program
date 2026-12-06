#!/usr/bin/env bash
# dead-keyword-swap: act on a {event:'dead-keywords', keywords, suggestions} wake body (from scripts/dead-keywords.sh).
# Usage: scripts/dead-keyword-swap.sh <wake.json>   (raw body, or a webhook envelope whose .body is the JSON string)
# For every keyword in .keywords that is still an active line in data/hn-keywords.txt, its "dead since" date is the later of
# its last hit in data/hn-keyword-hits.tsv and the commit that added the line (git log -S). When that is DEAD_SWAP_DAYS+
# days ago (default 14) the line becomes "# dead since <date>: <kw>". Then the first suggestion whose "\\b<word>\\b" line is
# not already in the file (active or commented) is appended. Changes are committed as "data: swap dead keywords".
# Env: DEAD_SWAP_DAYS (14), DEAD_SWAP_NO_COMMIT=1 (edit only), DEAD_SWAP_NOW (epoch seconds, default now),
#      KEYWORDS_FILE, KEYWORD_HITS_FILE override the data paths.
set -uo pipefail
wake="${1:?usage: dead-keyword-swap.sh <wake.json>}"
kwfile="${KEYWORDS_FILE:-data/hn-keywords.txt}"
hits="${KEYWORD_HITS_FILE:-data/hn-keyword-hits.tsv}"
days="${DEAD_SWAP_DAYS:-14}"
now="${DEAD_SWAP_NOW:-$(date +%s)}"
body="$(jq -c 'if (.body|type)=="string" then (.body|fromjson) else . end' "$wake")" || { echo "dead-keyword-swap: cannot parse $wake"; exit 2; }
ev="$(printf '%s' "$body" | jq -r '.event // ""')"
[ "$ev" = "dead-keywords" ] || { echo "dead-keyword-swap: event is '$ev', not dead-keywords, nothing to do"; exit 0; }
mapfile -t kws < <(printf '%s' "$body" | jq -r '.keywords[]?')
mapfile -t sugg < <(printf '%s' "$body" | jq -r '.suggestions[]?')
echo "dead-keyword-swap: ${#kws[@]} dead keywords, ${#sugg[@]} suggestions, retire after ${days}d"
tmp="$(mktemp)"; cp "$kwfile" "$tmp"
retired=0
for kw in "${kws[@]}"; do
  grep -qxF -- "$kw" "$tmp" || { echo "  skip: $kw (not an active line)"; continue; }
  last_hit="$( [ -f "$hits" ] && awk -F'\t' -v k="$kw" 'NR>1 && $2==k {t=$1} END {print t}' "$hits")"
  hit_s=0; [ -n "$last_hit" ] && hit_s="$(date -d "$last_hit" +%s 2>/dev/null || echo 0)"
  added="$(git log --format=%cI -S"$kw" --reverse -- "$kwfile" 2>/dev/null | head -1)"
  add_s="$now"; [ -n "$added" ] && add_s="$(date -d "$added" +%s 2>/dev/null || echo "$now")"
  since_s="$hit_s"; [ "$add_s" -gt "$since_s" ] && since_s="$add_s"
  age=$(( (now - since_s) / 86400 ))
  since_d="$(date -d "@$since_s" +%Y-%m-%d)"
  if [ "$age" -ge "$days" ]; then
    awk -v k="$kw" -v r="# dead since $since_d: $kw" '$0==k {print r; next} {print}' "$tmp" > "$tmp.n" && mv "$tmp.n" "$tmp"
    retired=$((retired+1)); echo "  retired: $kw (dead since $since_d, ${age}d)"
  else
    echo "  keep: $kw (dead since $since_d, ${age}d < ${days}d; last hit: ${last_hit:-none}, line added: ${added:-unknown})"
  fi
done
added_kw=""
for s in "${sugg[@]}"; do
  line="\\b$s\\b"
  if grep -qF -- "$line" "$tmp" || grep -qxF -- "$s" "$tmp"; then echo "  suggestion present: $line"; continue; fi
  printf '%s\n' "$line" >> "$tmp"; added_kw="$line"; echo "  added: $line"; break
done
if cmp -s "$tmp" "$kwfile"; then rm -f "$tmp"; echo "dead-keyword-swap: no change (retired 0, added none)"; exit 0; fi
mv "$tmp" "$kwfile"
echo "dead-keyword-swap: retired $retired, added ${added_kw:-none}"
if [ "${DEAD_SWAP_NO_COMMIT:-}" != 1 ]; then
  git add "$kwfile" && git commit -q -m "data: swap dead keywords" -m "retired $retired, added ${added_kw:-none} (from $(printf '%s' "$body" | jq -r '.comment_url // .run_url // "wake"'))" \
    && echo "dead-keyword-swap: committed $(git rev-parse --short HEAD) data: swap dead keywords"
fi
exit 0
