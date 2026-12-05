#!/usr/bin/env bash
# Open one issue per claim file, then add needs-test (has a bash test block) or agent-test.
# The label is added in a second step so GitHub sends a "labeled" event that wakes test-dispatch.yml.
# Usage: scripts/open-claim-issues.sh <owner/repo> <claims-dir>
set -eu
repo="$1"; dir="$2"; here="$(cd "$(dirname "$0")" && pwd)"
cycle="$(basename "$(dirname "$dir")")"
for f in "$dir"/C-*.md; do
  title="$(head -1 "$f" | sed 's/^# *//')"
  if [ -n "$(python3 "$here/extract_test.py" "$f" | tr -d '[:space:]')" ]; then label=needs-test; else label=agent-test; fi
  echo "+ issue: [$cycle] $title -> claim,$label"
  if [ "${DRY_RUN:-0}" != 1 ]; then
    url="$(gh issue create --repo "$repo" --title "[$cycle] $title" --body-file "$f" --label claim)"
    gh issue edit "$url" --add-label "$label"
    echo "  $url"
  fi
done
