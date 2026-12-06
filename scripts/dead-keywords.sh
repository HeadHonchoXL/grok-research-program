#!/usr/bin/env bash
# dead-keywords: list HN build keywords (data/hn-keywords.txt) with 0 hits in data/hn-keyword-hits.tsv over the last
# DEAD_KW_DAYS days (default 7, same logic as the dashboard's "HN keyword hits" table), suggest replacement
# /keyword lines from words in the current HN top 10 (data/hn-frontpage.json) that no keyword matches,
# comment the list on the "HN watch" issue, and POST {event:'dead-keywords', keywords, suggestions, comment_url, run_url}
# to BUILD_HH_WEBHOOK_URL so the builder can swap them.
# Env: DEAD_KW_DRY=1 prints the comment and body without commenting or posting. RUN_URL (default "local").
#      KEYWORDS_FILE, KEYWORD_HITS_FILE, HN_FILE override the data paths. GH_REPO (default HeadHonchoXL/grok-research-program).
set -uo pipefail
kwfile="${KEYWORDS_FILE:-data/hn-keywords.txt}"
hits="${KEYWORD_HITS_FILE:-data/hn-keyword-hits.tsv}"
hn="${HN_FILE:-data/hn-frontpage.json}"
days="${DEAD_KW_DAYS:-7}"
repo="${GH_REPO:-HeadHonchoXL/grok-research-program}"
run_url="${RUN_URL:-local}"
cut="$(date -d "$days days ago" +%s)"
recent="$( [ -f "$hits" ] && tail -n +2 "$hits" | while IFS=$'\t' read -r ts kw _rest; do
  s="$(date -d "$ts" +%s 2>/dev/null || echo 0)"; [ "$s" -ge "$cut" ] && printf '%s\n' "$kw"; done )"
live=(); dead=()
while IFS= read -r kw; do
  kw="$(printf '%s' "$kw" | tr -d '\r')"; [ -z "$kw" ] && continue; [ "${kw:0:1}" = "#" ] && continue
  c="$(printf '%s\n' "$recent" | grep -cxF -- "$kw" || true)"
  if [ "$c" = 0 ]; then dead+=("$kw"); else live+=("$kw ($c)"); fi
done < "$kwfile"
echo "dead-keywords: ${#dead[@]} dead, ${#live[@]} live (last ${days}d)"
for k in "${dead[@]}"; do echo "  dead: $k"; done
for k in "${live[@]}"; do echo "  live: $k"; done
# suggestions, first choice: title words seen in DEAD_KW_MIN_SNAPS+ (default 3) hn-frontpage snapshots over the last
# DEAD_KW_DAYS days of git history (scripts/hn-title-words.py), most snapshots first, so they reflect recurring topics.
# Fallback when history has none (shallow clone, fresh repo): words from the current top 10, as before.
min_snaps="${DEAD_KW_MIN_SNAPS:-3}"
sugg=(); sugg_n=(); sugg_src="current top 10"
kw_match() { local w="$1" kw; while IFS= read -r kw; do
  kw="$(printf '%s' "$kw" | tr -d '\r')"; [ -z "$kw" ] && continue; [ "${kw:0:1}" = "#" ] && continue
  printf '%s\n' "$w" | grep -qiE -- "$kw" && return 0; done < "$kwfile"; return 1; }
hist_out="$(python3 "$(dirname "$0")/hn-title-words.py" "$days" "$hn" 2>/tmp/hn-title-words.$$.err)"
cat /tmp/hn-title-words.$$.err; rm -f /tmp/hn-title-words.$$.err
while IFS=$'\t' read -r c w; do
  [ -z "$w" ] && continue; [ "$c" -lt "$min_snaps" ] && break
  kw_match "$w" && continue
  sugg+=("$w"); sugg_n+=("$c")
  [ "${#sugg[@]}" -ge 5 ] && break
done <<< "$hist_out"
[ "${#sugg[@]}" -gt 0 ] && sugg_src="last ${days}d of snapshots (${min_snaps}+ snapshots)"
echo "suggestion source: $sugg_src"
# fallback suggestions: words (4+ letters, not stopwords) from current top-10 titles that no keyword line matches, tech words first, then by HN rank
if [ "${#sugg[@]}" = 0 ] && [ -f "$hn" ]; then
  while IFS= read -r w; do
    [ -z "$w" ] && continue
    hit=0
    while IFS= read -r kw; do
      kw="$(printf '%s' "$kw" | tr -d '\r')"; [ -z "$kw" ] && continue; [ "${kw:0:1}" = "#" ] && continue
      printf '%s\n' "$w" | grep -qiE -- "$kw" && { hit=1; break; }
    done < "$kwfile"
    [ "$hit" = 0 ] && sugg+=("$w")
    [ "${#sugg[@]}" -ge 5 ] && break
  done < <(jq -r '.stories | sort_by(.rank) | .[].title' "$hn" 2>/dev/null | tr '[:upper:]' '[:lower:]' | grep -oE '[a-z][a-z0-9+-]{3,}' \
    | grep -vxE 'with|from|that|this|your|what|when|have|into|about|than|more|over|their|they|show|after|just|ever|does|will|were|been|only|some|like|most|very|years?|first|using|make|made|other|here|these|those|which|while|where|there|solves|unsolved' \
    | awk '!seen[$0]++' | awk '{ t = ($0 ~ /^(models?|open-weight|open-source|gpus?|rust|linux|kernel|apis?|llms?|cloud|server|database|compiler|browser|robots?|chips?|python|javascript|typescript|wasm|terminal|git|github|docker|ai|inference|training|benchmark|agents?|tools?|code|coding|software|hardware|security|exploit|math|open)$/) ? 0 : 1; print t "\t" NR "\t" $0 }' \
    | sort -t "$(printf '\t')" -k1,1n -k2,2n | cut -f3)
fi
for i in "${!sugg[@]}"; do printf '  suggest: /keyword \\b%s\\b%s\n' "${sugg[$i]}" "${sugg_n[$i]:+  (${sugg_n[$i]} snapshots)}"; done
dead_json="$(printf '%s\n' "${dead[@]}" | jq -R . | jq -sc 'map(select(length>0))')"
sugg_json="$(printf '%s\n' "${sugg[@]}" | jq -R . | jq -sc 'map(select(length>0))')"
counts_json="$(for i in "${!sugg[@]}"; do jq -nc --arg w "${sugg[$i]}" --arg n "${sugg_n[$i]:-}" '{($w): (if $n == "" then null else ($n|tonumber) end)}'; done | jq -sc 'add // {}')"
body_md="$( {
  echo "### Dead HN keywords (no hit in the last ${days} days)"
  echo
  if [ "${#dead[@]}" = 0 ]; then echo "None, every keyword hit at least once."; else for k in "${dead[@]}"; do echo "- \`$k\`"; done; fi
  echo
  echo "Live: ${live[*]:-none}"
  echo
  if [ "${#sugg[@]}" -gt 0 ]; then
    echo "Suggested replacements from the ${sugg_src} (comment one to add it):"
    echo
    for i in "${!sugg[@]}"; do printf '    /keyword \\b%s\\b%s\n' "${sugg[$i]}" "${sugg_n[$i]:+    # ${sugg_n[$i]} snapshots}"; done
    echo
  fi
  echo "Run: $run_url"
} )"
comment_url=""
if [ "${DEAD_KW_DRY:-}" = 1 ]; then
  echo "--- comment (dry) ---"; printf '%s\n' "$body_md"
else
  num="$(gh issue list --repo "$repo" --state open --search '"HN watch" in:title' --json number,title \
    --jq '[.[] | select(.title == "HN watch")][0].number // empty')"
  [ -n "$num" ] || num="$(gh issue create --repo "$repo" --title "HN watch" --body "HN top-10 watch." | grep -oE '[0-9]+$')"
  comment_url="$(gh issue comment "$num" --repo "$repo" --body "$body_md")"
  echo "dead-keywords comment: $comment_url"
fi
payload="$(jq -nc --argjson keywords "$dead_json" --argjson suggestions "$sugg_json" --arg comment_url "$comment_url" --arg run_url "$run_url" \
  --argjson suggestion_snapshots "$counts_json" --arg suggestion_source "$sugg_src" \
  '{event:"dead-keywords", keywords:$keywords, suggestions:$suggestions, suggestion_snapshots:$suggestion_snapshots, suggestion_source:$suggestion_source, comment_url:$comment_url, run_url:$run_url}')"
echo "webhook body: $payload"
if [ "${DEAD_KW_DRY:-}" != 1 ] && [ -n "${BUILD_HH_WEBHOOK_URL:-}" ]; then
  code="$(curl -sS -o /dev/null -w '%{http_code}' -X POST "$BUILD_HH_WEBHOOK_URL" \
    -H "Authorization: Bearer ${BUILD_HH_WEBHOOK_KEY:-}" -H "Content-Type: application/json" -d "$payload")" || code=000
  echo "dead-keywords webhook HTTP status: $code"
fi
exit 0
