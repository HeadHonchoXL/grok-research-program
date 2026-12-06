#!/usr/bin/env bash
# Dispatch hn-frontpage.yml on a fixture, wait for that run, and check its log has the seen-again webhook 200 line.
# Usage: bash scripts/fixture-dispatch-check.sh [fixture] [expect]
# Defaults: tests/fixtures/hn-109.json, "seen-again wake: skipped, #109 already built" (seen-again-skip-built-bump-wake: built #109 no longer wakes)
# Extra dispatch inputs: FIXTURE_INPUTS="-f force_unbuilt=true" (fixture-dispatch-unbuilt-case: tests the wake branch).
# Writes the child run URL and result to $GITHUB_STEP_SUMMARY when set, and to stdout.
set -u
cd "$(dirname "$0")/.."
FIXTURE="${1:-tests/fixtures/hn-109.json}"
EXPECT="${2:-seen-again wake: skipped, #109 already built}"
REF="${FIXTURE_REF:-main}"
start="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
echo "dispatching hn-frontpage.yml ref=$REF fixture=$FIXTURE at $start"
echo "extra inputs: ${FIXTURE_INPUTS:-none}"
# shellcheck disable=SC2086
gh workflow run hn-frontpage.yml --ref "$REF" -f fixture="$FIXTURE" ${FIXTURE_INPUTS:-} || { echo "dispatch failed"; exit 1; }
id=""
for i in $(seq 1 30); do
  sleep 5
  id="$(gh run list -w hn-frontpage.yml -e workflow_dispatch -L 10 --json databaseId,createdAt \
    --jq "[.[] | select(.createdAt >= \"$start\")] | sort_by(.createdAt) | first | .databaseId // empty")"
  [ -n "$id" ] && break
done
if [ -z "$id" ]; then echo "no dispatched hn-frontpage run found after $start"; exit 1; fi
url="$(gh run view "$id" --json url -q .url)"
echo "child run: $url"
gh run watch "$id" --interval 10 --exit-status >/dev/null 2>&1; rc=$?
concl="$(gh run view "$id" --json conclusion -q .conclusion)"
echo "child conclusion: $concl (watch exit $rc)"
log="$(gh run view "$id" --log 2>/dev/null)"
hit="$(printf '%s\n' "$log" | grep -F -m1 "$EXPECT" | sed 's/^.*Z //')"
if [ -n "$hit" ] && [ "$concl" = "success" ]; then res=PASS; else res=FAIL; fi
echo "log line: ${hit:-<missing: $EXPECT>}"
echo "fixture-dispatch: $res"
if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then
  {
    echo "### fixture-dispatch: $res"
    echo ""
    echo "| fixture | child run | conclusion | expected line |"
    echo "|---|---|---|---|"
    echo "| \`$FIXTURE\` ${FIXTURE_INPUTS:-} | $url | $concl | ${hit:-missing} |"
  } >> "$GITHUB_STEP_SUMMARY"
fi
[ "$res" = PASS ]
