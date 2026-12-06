#!/usr/bin/env bash
# Usage: scripts/bump-look-at.sh <issue>   (NO_COMMIT=1 to skip commit/push)
set -euo pipefail
cd "$(dirname "$0")/.."
N="${1:?usage: bump-look-at.sh <issue>}"; N="${N#\#}"
out=$(python3 scripts/bump-look-at.py "$N" build/BACKLOG.md)
echo "$out"
if [ -z "${NO_COMMIT:-}" ] && ! git diff --quiet -- build/BACKLOG.md; then
  git add build/BACKLOG.md
  git commit -m "backlog: bump #$N (seen again)" -- build/BACKLOG.md
  git push origin HEAD:main || { git pull --rebase origin main && git push origin HEAD:main; }
fi
