#!/usr/bin/env bash
# Dispatch the github-status workflow, wait for that child run to finish,
# and write data/chain-last.md with the child run URL and conclusion.
# Needs gh signed in (GH_TOKEN in Actions). Usage: bash scripts/build-chain.sh [child-workflow-file]
set -euo pipefail
CHILD="${1:-github-status.yml}"
REPO="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
REF="${CHAIN_REF:-main}"
OUT="data/chain-last.md"
mkdir -p data

started_utc="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
echo "dispatching $CHILD on $REF at $started_utc"
gh workflow run "$CHILD" --repo "$REPO" --ref "$REF"

# Find the child run this dispatch created (first workflow_dispatch run created at/after started_utc).
run_id=""
for i in $(seq 1 30); do
  sleep 5
  run_id="$(gh run list --repo "$REPO" --workflow "$CHILD" --event workflow_dispatch --limit 10 \
    --json databaseId,createdAt \
    --jq "[.[] | select(.createdAt >= \"$started_utc\")] | sort_by(.createdAt) | .[0].databaseId // empty")"
  [ -n "$run_id" ] && break
done
if [ -z "$run_id" ]; then
  echo "could not find the dispatched child run"; exit 1
fi
echo "child run id: $run_id"

gh run watch "$run_id" --repo "$REPO" --interval 10 --exit-status || true

info="$(gh run view "$run_id" --repo "$REPO" --json url,conclusion,status,createdAt,updatedAt,headSha)"
url="$(echo "$info" | jq -r .url)"
conclusion="$(echo "$info" | jq -r .conclusion)"
status="$(echo "$info" | jq -r .status)"
head_sha="$(echo "$info" | jq -r .headSha)"
finished_pt="$(TZ=America/Los_Angeles date '+%Y-%m-%d %H:%M:%S %Z')"
parent_url=""
if [ -n "${GITHUB_RUN_ID:-}" ]; then
  parent_url="${GITHUB_SERVER_URL:-https://github.com}/$REPO/actions/runs/$GITHUB_RUN_ID"
fi

cat > "$OUT" <<EOF
# Last workflow chain

- Finished: $finished_pt
- Parent run: ${parent_url:-local run (no parent Actions run)}
- Child workflow: \`$CHILD\`
- Child run: $url
- Child status: $status
- Child conclusion: $conclusion
- Child head SHA: $head_sha
EOF
cat "$OUT"
[ "$conclusion" = "success" ]
