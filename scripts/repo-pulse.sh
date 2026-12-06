#!/usr/bin/env bash
# Write data/repo-pulse.json: open issues, latest commit, latest tag, last 10 workflow run conclusions.
set -euo pipefail
REPO="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
cd "$(dirname "$0")/.."
mkdir -p data
repo_json=$(gh api "repos/$REPO")
commit_json=$(gh api "repos/$REPO/commits/main")
tags_json=$(gh api "repos/$REPO/tags?per_page=1")
runs_json=$(gh run list -R "$REPO" -L 10 --json databaseId,workflowName,status,conclusion,createdAt,url)
open_issues=$(gh api -X GET search/issues -f q="repo:$REPO is:issue is:open" --jq .total_count)
fetched_at=$(TZ=America/Los_Angeles date '+%Y-%m-%d %H:%M:%S %Z')
jq -n \
  --arg fetched_at "$fetched_at" \
  --arg repo "$REPO" \
  --argjson open_issues "$open_issues" \
  --argjson repo_json "$repo_json" \
  --argjson commit "$commit_json" \
  --argjson tags "$tags_json" \
  --argjson runs "$runs_json" \
  '{
    fetched_at: $fetched_at,
    repo: $repo,
    open_issues: $open_issues,
    open_issues_and_prs: $repo_json.open_issues_count,
    latest_commit: { sha: $commit.sha, message: ($commit.commit.message | split("\n")[0]), author: $commit.commit.author.name, date: $commit.commit.author.date },
    latest_tag: (if ($tags | length) > 0 then $tags[0].name else null end),
    last_runs: [ $runs[] | { id: .databaseId, workflow: .workflowName, status, conclusion, created_at: .createdAt, url } ]
  }' > data/repo-pulse.json
echo "wrote data/repo-pulse.json fetched_at: $fetched_at"
jq -r '"open issues: \(.open_issues)  latest: \(.latest_commit.sha[0:7]) \(.latest_commit.message)  tag: \(.latest_tag)"' data/repo-pulse.json
jq -r '.last_runs[] | "  \(.workflow): \(.status)/\(.conclusion)"' data/repo-pulse.json
