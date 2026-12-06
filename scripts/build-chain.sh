#!/usr/bin/env bash
# Fan-out chain: dispatch several child workflows at once, wait for every child,
# and write data/chain-last.md with one table row per child
# (workflow, run URL, status, conclusion, duration), plus a fixture-dispatch row
# (scripts/fixture-dispatch-check.sh: seen-again path end to end, PASS/FAIL).
# Needs gh signed in (GH_TOKEN in Actions).
# Usage: bash scripts/build-chain.sh [child.yml ...]
# Default children: github-status.yml hn-frontpage.yml repo-pulse.yml
set -uo pipefail
if [ "$#" -gt 0 ]; then
  CHILDREN=("$@")
else
  CHILDREN=(github-status.yml hn-frontpage.yml repo-pulse.yml)
fi
REPO="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
REF="${CHAIN_REF:-main}"
OUT="data/chain-last.md"
mkdir -p data

started_utc="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
echo "fan-out at $started_utc to: ${CHILDREN[*]}"

# 1. Dispatch every child at once.
for c in "${CHILDREN[@]}"; do
  echo "dispatching $c on $REF"
  gh workflow run "$c" --repo "$REPO" --ref "$REF" || echo "dispatch failed for $c"
done

# 2. Find each child's run id (first workflow_dispatch run created at/after started_utc).
declare -A RUN_ID
for c in "${CHILDREN[@]}"; do
  RUN_ID[$c]=""
  for i in $(seq 1 30); do
    id="$(gh run list --repo "$REPO" --workflow "$c" --event workflow_dispatch --limit 10 \
      --json databaseId,createdAt \
      --jq "[.[] | select(.createdAt >= \"$started_utc\")] | sort_by(.createdAt) | .[0].databaseId // empty")"
    if [ -n "$id" ]; then RUN_ID[$c]="$id"; break; fi
    sleep 5
  done
  echo "$c -> run ${RUN_ID[$c]:-NOT FOUND}"
done

# 3. Wait for every child to finish.
for c in "${CHILDREN[@]}"; do
  id="${RUN_ID[$c]}"
  [ -z "$id" ] && continue
  gh run watch "$id" --repo "$REPO" --interval 10 >/dev/null 2>&1 || true
done

# 4. Write one row per child.
parent_url=""
if [ -n "${GITHUB_RUN_ID:-}" ]; then
  parent_url="${GITHUB_SERVER_URL:-https://github.com}/$REPO/actions/runs/$GITHUB_RUN_ID"
fi
finished_pt="$(TZ=America/Los_Angeles date '+%Y-%m-%d %H:%M:%S %Z')"
all_ok=1
races=0
rows=""
# A child's failure counts as push-race when its log has a rejected push line.
# CHAIN_FORCE_PUSH_RACE=1 treats every failed child as a push race (test switch).
is_push_race() {
  [ "${CHAIN_FORCE_PUSH_RACE:-0}" = "1" ] && return 0
  gh run view "$1" --repo "$REPO" --log-failed 2>/dev/null | grep -qE '\[(remote )?rejected\]'
}
for c in "${CHILDREN[@]}"; do
  id="${RUN_ID[$c]}"
  if [ -z "$id" ]; then
    rows+="| \`$c\` | not found | - | - | - |"$'\n'; all_ok=0; continue
  fi
  info="$(gh run view "$id" --repo "$REPO" --json url,conclusion,status,createdAt,updatedAt)"
  url="$(echo "$info" | jq -r .url)"
  status="$(echo "$info" | jq -r .status)"
  conclusion="$(echo "$info" | jq -r '.conclusion // ""')"
  c_at="$(echo "$info" | jq -r .createdAt)"; u_at="$(echo "$info" | jq -r .updatedAt)"
  dur=$(( $(date -d "$u_at" +%s) - $(date -d "$c_at" +%s) ))
  # chain-child-push-race-flag: a failed child whose log shows a rejected push lost a race to main,
  # it did not break. Mark it push-race so the builder can tell the two apart.
  if [ "$conclusion" = "failure" ] && is_push_race "$id"; then
    conclusion="push-race"; races=$((races+1))
    echo "$c run $id: failure is a lost push ([rejected] in log) -> push-race"
  fi
  rows+="| \`$c\` | $url | $status | $conclusion | ${dur}s |"$'\n'
  [ "$conclusion" = "success" ] || [ "$conclusion" = "push-race" ] || all_ok=0
done

# 5. Seen-again end-to-end check: dispatch hn-frontpage on the #109 fixture AFTER the fan-out is done
#    (so its run lookup can't grab the chain's own hn-frontpage child) and add it as one more row.
#    Turn off with CHAIN_FIXTURE_DISPATCH=0.
if [ "${CHAIN_FIXTURE_DISPATCH:-1}" != "0" ]; then
  fd_start=$(date +%s)
  fd_out="$(bash scripts/fixture-dispatch-check.sh 2>&1)"
  echo "$fd_out"
  fd_url="$(printf '%s\n' "$fd_out" | sed -n 's/^child run: //p' | head -1)"
  fd_res="$(printf '%s\n' "$fd_out" | sed -n 's/^fixture-dispatch: //p' | head -1)"
  fd_dur=$(( $(date +%s) - fd_start ))
  rows+="| \`fixture-dispatch\` | ${fd_url:-not found} | completed | ${fd_res:-FAIL} | ${fd_dur}s |"$'\n'
  [ "${fd_res:-FAIL}" = "PASS" ] || all_ok=0
fi

overall=success
[ "$races" -gt 0 ] && overall=push-race
[ "$all_ok" = 1 ] || overall=failure
cat > "$OUT" <<EOF
# Last workflow chain (fan-out)

- Started (UTC): $started_utc
- Finished: $finished_pt
- Parent run: ${parent_url:-local run (no parent Actions run)}
- Children: ${#CHILDREN[@]}
- Overall: $overall

| Workflow | Run | Status | Conclusion | Duration |
|---|---|---|---|---|
$rows
EOF
cat "$OUT"
[ "$overall" != "failure" ]
