#!/usr/bin/env bash
# Ack a /build comment: react with a rocket on the comment and reply on the issue with the new backlog line + commit link.
# Env: GITHUB_REPOSITORY, ISSUE_NUMBER, COMMENT_ID, LINE (the appended backlog line), SHA (backlog commit).
set -euo pipefail
repo="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
: "${ISSUE_NUMBER:?}" "${COMMENT_ID:?}" "${LINE:?}"
reaction="$(gh api -X POST "repos/$repo/issues/comments/$COMMENT_ID/reactions" -f content=rocket --jq .content)"
echo "reaction: $reaction"
{
  echo 'Added to build/BACKLOG.md:'
  echo
  echo "$LINE"
  echo
  if [ -n "${SHA:-}" ]; then echo "Commit: https://github.com/$repo/commit/$SHA"; fi
  echo "Run: ${GITHUB_SERVER_URL:-https://github.com}/$repo/actions/runs/${GITHUB_RUN_ID:-local}"
  echo
  echo "The HH builder picks it up when it reaches the top of the open list."
} > /tmp/issue-ops-ack.md
cat /tmp/issue-ops-ack.md
url="$(gh issue comment "$ISSUE_NUMBER" --repo "$repo" --body-file /tmp/issue-ops-ack.md)"
echo "ack comment: $url"
