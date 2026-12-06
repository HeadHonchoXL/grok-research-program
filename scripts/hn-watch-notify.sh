#!/usr/bin/env bash
# Given hn-diff.sh output ({"new":[...], "climbing":[...]}, file), comment them on the "HN watch" issue
# (created if missing) and POST {event:'hn-new-story', titles, climbing, run_url, comment_url} to BUILD_HH_WEBHOOK_URL.
set -euo pipefail
difffile="${1:?hn-diff json}"
repo="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
run_url="${RUN_URL:-local run}"
# accept the old plain-array format too
if [ "$(jq -r 'type' "$difffile")" = "array" ]; then jq '{new: ., climbing: []}' "$difffile" > /tmp/hn-diff-obj.json; difffile=/tmp/hn-diff-obj.json; fi
count_new="$(jq '.new | length' "$difffile")"
count_climb="$(jq '.climbing | length' "$difffile")"
echo "new stories in top 10: $count_new"
echo "climbing stories: $count_climb"
if [ "$count_new" = "0" ] && [ "$count_climb" = "0" ]; then echo "nothing entered or climbed the top 10"; exit 0; fi

num="$(gh issue list --repo "$repo" --state open --search '"HN watch" in:title' --json number,title \
  --jq '[.[] | select(.title == "HN watch")][0].number // empty')"
if [ -z "$num" ]; then
  url="$(gh issue create --repo "$repo" --title "HN watch" \
    --body "Stories that enter the Hacker News top 10, posted by the hn-frontpage workflow after each snapshot.")"
  num="${url##*/}"
  echo "created HN watch issue: $url"
fi

{
  echo "**HN top 10 update** ($(TZ=America/Los_Angeles date '+%Y-%m-%d %H:%M %Z'))"
  echo
  if [ "$count_new" != "0" ]; then
    echo "### New"
    jq -r '.new[] | "- #\(.rank) [\(.title)](\(.url)) — \(.score) points · [discuss](https://news.ycombinator.com/item?id=\(.id))"' "$difffile"
    echo
  fi
  if [ "$count_climb" != "0" ]; then
    echo "### Climbing"
    jq -r '.climbing[] | "- #\(.rank) [\(.title)](\(.url)) — \(.prev_score) → \(.score) points (+\(.gain)) · [discuss](https://news.ycombinator.com/item?id=\(.id))"' "$difffile"
    echo
  fi
  echo "Run: $run_url"
} > /tmp/hn-comment.md
cat /tmp/hn-comment.md
comment_url="$(gh issue comment "$num" --repo "$repo" --body-file /tmp/hn-comment.md)"
echo "comment: $comment_url"
echo "comment_url=$comment_url" >> "${GITHUB_OUTPUT:-/dev/null}"

if [ -z "${BUILD_HH_WEBHOOK_URL:-}" ]; then echo "BUILD_HH_WEBHOOK_URL not set, skipping webhook"; exit 0; fi
body="$(jq -n --arg run_url "$run_url" --arg comment_url "$comment_url" --slurpfile s "$difffile" \
  '{event:"hn-new-story", titles: [$s[0].new[].title], climbing: [$s[0].climbing[] | {title, prev_score, score, gain}], run_url:$run_url, comment_url:$comment_url}')"
code="$(curl -sS -o /tmp/hn-webhook-out -w "%{http_code}" -X POST "$BUILD_HH_WEBHOOK_URL" \
  -H "Authorization: Bearer ${BUILD_HH_WEBHOOK_KEY:-}" -H "Content-Type: application/json" -d "$body")"
echo "webhook HTTP status: $code"
[ "$code" = "200" ]
