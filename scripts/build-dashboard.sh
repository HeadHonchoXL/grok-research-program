#!/usr/bin/env bash
# Write build/DASHBOARD.md: open backlog count, last 10 receipts, last 10 Actions runs,
# and the current GitHub status indicator from data/github-status.json.
set -euo pipefail
cd "$(dirname "$0")/.."
REPO="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
out=build/DASHBOARD.md
now="$(TZ=America/Los_Angeles date '+%Y-%m-%d %H:%M:%S %Z')"
open_count="$(grep -c '^- \[ \]' build/BACKLOG.md || true)"
done_count="$(grep -c '^- \[x\]' build/BACKLOG.md || true)"
{
  echo "# Build dashboard"
  echo
  echo "Generated: $now by scripts/build-dashboard.sh"
  echo
  echo "## Backlog"
  echo
  echo "- Open items: $open_count"
  echo "- Done items: $done_count"
  echo
  echo "Open items:"
  echo
  grep '^- \[ \]' build/BACKLOG.md | sed -E 's/^- \[ \] \*\*([^*]+)\*\*.*/- \1/' || true
  echo
  echo "## Last 10 receipts"
  echo
  ls -1t build/receipts/*.md 2>/dev/null | head -10 | while read -r f; do
    echo "- [$(basename "$f")]($(echo "$f" | sed 's#^build/##'))"
  done
  echo
  echo "## Last 10 Actions runs"
  echo
  echo "| Workflow | Status | Conclusion | Event | Created (UTC) | Run |"
  echo "|---|---|---|---|---|---|"
  gh run list -R "$REPO" -L 10 --json workflowName,status,conclusion,event,createdAt,url \
    --jq '.[] | "| \(.workflowName) | \(.status) | \(.conclusion) | \(.event) | \(.createdAt) | \(.url) |"'
  echo
  echo "## GitHub status"
  echo
  if [ -f data/github-status.json ]; then
    jq -r '"- Indicator: \(.status.indicator)\n- Description: \(.status.description)\n- Snapshot fetched: \(.fetched_at)"' data/github-status.json
  else
    echo "- data/github-status.json not found"
  fi
} > "$out"
echo "wrote $out (open: $open_count, done: $done_count)"
