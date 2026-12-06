#!/usr/bin/env bash
# Comment the current GitHub status indicator + description from data/github-status.json
# on the "Daily summary" issue (creates the issue if missing). Prints the comment URL.
set -euo pipefail
REPO="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
FILE="${1:-data/github-status.json}"
indicator="$(jq -r .status.indicator "$FILE")"
description="$(jq -r .status.description "$FILE")"
fetched="$(jq -r .fetched_at "$FILE")"
num="$(gh issue list --repo "$REPO" --state open --search 'Daily summary in:title' --json number,title -q '[.[] | select(.title=="Daily summary")][0].number // empty')"
if [ -z "$num" ]; then
  url="$(gh issue create --repo "$REPO" --title "Daily summary" --body "Daily summary thread. github-status posts its indicator here after each snapshot.")"
  num="${url##*/}"
  echo "created issue: $url"
fi
run_line=""
if [ -n "${GITHUB_RUN_ID:-}" ]; then run_line="Run: ${GITHUB_SERVER_URL}/${REPO}/actions/runs/${GITHUB_RUN_ID}"; fi
body="$(printf 'GitHub status snapshot (%s): **%s** — %s\n\nSource: https://www.githubstatus.com\n%s\n' "$fetched" "$indicator" "$description" "$run_line")"
comment_url="$(gh issue comment "$num" --repo "$REPO" --body "$body")"
echo "issue: #$num"
echo "comment: $comment_url"
