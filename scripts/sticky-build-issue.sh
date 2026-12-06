#!/usr/bin/env bash
# Find or create the "Build loop" issue and comment the open backlog items plus the latest receipt.
# Needs GH_TOKEN (or a signed-in gh). Optional: GITHUB_REPOSITORY, GITHUB_SHA, RUN_URL.
set -euo pipefail
cd "$(dirname "$0")/.."
REPO="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
SHA="${GITHUB_SHA:-$(git rev-parse HEAD)}"
TITLE="Build loop"

num="$(gh issue list -R "$REPO" --state open --search "\"$TITLE\" in:title" --json number,title \
  --jq "map(select(.title == \"$TITLE\")) | .[0].number // empty")"
if [ -z "$num" ]; then
  url="$(gh issue create -R "$REPO" --title "$TITLE" \
    --body "Sticky issue for the HH build loop. After every push under \`build/\`, the sticky-build-issue workflow comments the open backlog and the latest receipt here.")"
  num="${url##*/}"
  echo "created issue #$num"
fi

open_items="$(grep -E '^- \[ \] ' build/BACKLOG.md | perl -ne 'if (/^- \[ \] \*\*([^*]+)\*\* — (.*?\.)(\s|$)/) { print "- [ ] **$1** — $2\n" } elsif (/^(- \[ \] .*)$/) { print "$1\n" }' || true)"
open_count="$(printf '%s\n' "$open_items" | grep -c '^- \[ \]' || true)"
latest="$(git log --diff-filter=AM --name-only --format= -- build/receipts | grep "\.md$" | head -1 || true)"
if [ -n "$latest" ]; then
  latest_name="$(basename "$latest")"
  latest_first="$(grep -m1 '^# ' "$latest" | sed 's/^# //')"
  latest_line="[\`$latest_name\`](https://github.com/$REPO/blob/$SHA/$latest) — $latest_first"
else
  latest_line="(no receipts yet)"
fi

body_file="$(mktemp)"
{
  echo "### Build loop update — $(TZ=America/Los_Angeles date '+%Y-%m-%d %H:%M %Z')"
  echo
  echo "Commit: https://github.com/$REPO/commit/$SHA"
  [ -n "${RUN_URL:-}" ] && echo "Run: $RUN_URL"
  echo
  echo "**Latest receipt:** $latest_line"
  echo
  echo "**Open backlog ($open_count):**"
  echo
  printf '%s\n' "$open_items"
} > "$body_file"

comment_url="$(gh issue comment "$num" -R "$REPO" --body-file "$body_file")"
echo "issue: https://github.com/$REPO/issues/$num"
echo "comment: $comment_url"
