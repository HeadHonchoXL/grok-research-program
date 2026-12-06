#!/usr/bin/env bash
# Dispatch research-cycle.yml, find the run it started, and record it in data/research-cycle-kick.md.
# Needs GH_TOKEN (or a signed-in gh). Optional: GITHUB_REPOSITORY, GITHUB_SHA, RUN_URL.
set -euo pipefail
cd "$(dirname "$0")/.."
REPO="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
SHA="${GITHUB_SHA:-$(git rev-parse HEAD)}"
since="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
gh workflow run research-cycle.yml -R "$REPO" --ref main
child=""
for i in $(seq 1 30); do
  sleep 4
  child="$(gh run list -R "$REPO" --workflow research-cycle.yml --event workflow_dispatch --limit 5 \
    --json url,createdAt --jq "map(select(.createdAt >= \"$since\")) | .[-1].url // empty")"
  [ -n "$child" ] && break
done
[ -n "$child" ] || { echo "could not find the dispatched research-cycle run"; exit 1; }
changed="$(git diff-tree --no-commit-id --name-only -r "$SHA" -- findings 2>/dev/null | head -10 | tr '\n' ' ')"
mkdir -p data
[ -f data/research-cycle-kick.md ] || printf '# research-cycle kicks\n\nEvery push under `findings/` dispatches `research-cycle.yml`. Newest last.\n\n| Pacific time | Trigger sha | Findings changed | Dispatched run | Kicker run |\n|---|---|---|---|---|\n' > data/research-cycle-kick.md
echo "| $(TZ=America/Los_Angeles date '+%Y-%m-%d %H:%M:%S %Z') | ${SHA:0:7} | ${changed:-(none)} | $child | ${RUN_URL:-local} |" >> data/research-cycle-kick.md
echo "dispatched: $child"
