#!/usr/bin/env bash
# Given a JSON array of new HN stories (file), comment them on the "HN watch" issue (created if missing)
# and POST {event:'hn-new-story', titles, run_url, comment_url} to BUILD_HH_WEBHOOK_URL.
set -euo pipefail
newfile="${1:?new stories json}"
repo="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
run_url="${RUN_URL:-local run}"
count="$(jq length "$newfile")"
echo "new stories in top 10: $count"
if [ "$count" = "0" ]; then echo "nothing entered the top 10"; exit 0; fi

num="$(gh issue list --repo "$repo" --state open --search '"HN watch" in:title' --json number,title \
  --jq '[.[] | select(.title == "HN watch")][0].number // empty')"
if [ -z "$num" ]; then
  url="$(gh issue create --repo "$repo" --title "HN watch" \
    --body "Stories that enter the Hacker News top 10, posted by the hn-frontpage workflow after each snapshot.")"
  num="${url##*/}"
  echo "created HN watch issue: $url"
fi

{
  echo "**New in the HN top 10** ($(TZ=America/Los_Angeles date '+%Y-%m-%d %H:%M %Z'))"
  echo
  jq -r '.[] | "- #\(.rank) [\(.title)](\(.url)) — \(.score) points · [discuss](https://news.ycombinator.com/item?id=\(.id))"' "$newfile"
  echo
  echo "Run: $run_url"
} > /tmp/hn-comment.md
comment_url="$(gh issue comment "$num" --repo "$repo" --body-file /tmp/hn-comment.md)"
echo "comment: $comment_url"
echo "comment_url=$comment_url" >> "${GITHUB_OUTPUT:-/dev/null}"

if [ -z "${BUILD_HH_WEBHOOK_URL:-}" ]; then echo "BUILD_HH_WEBHOOK_URL not set, skipping webhook"; exit 0; fi
body="$(jq -n --arg run_url "$run_url" --arg comment_url "$comment_url" --slurpfile s "$newfile" \
  '{event:"hn-new-story", titles: [$s[0][].title], run_url:$run_url, comment_url:$comment_url}')"
code="$(curl -sS -o /tmp/hn-webhook-out -w "%{http_code}" -X POST "$BUILD_HH_WEBHOOK_URL" \
  -H "Authorization: Bearer ${BUILD_HH_WEBHOOK_KEY:-}" -H "Content-Type: application/json" -d "$body")"
echo "webhook HTTP status: $code"
[ "$code" = "200" ]
