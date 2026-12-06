#!/usr/bin/env bash
# List every workflow in the repo, check each had a successful run in the last 24 hours,
# write data/green-check.md with the table, and open or comment on a "Build self-check"
# issue when any workflow had no green run.
set -euo pipefail
cd "$(dirname "$0")/.."
REPO="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
out=data/green-check.md
mkdir -p data
now="$(TZ=America/Los_Angeles date '+%Y-%m-%d %H:%M:%S %Z')"
since="$(date -u -d "${GREEN_CHECK_HOURS:-24} hours ago" +%Y-%m-%dT%H:%M:%SZ)"
run_url=""
if [ -n "${GITHUB_RUN_ID:-}" ]; then run_url="${GITHUB_SERVER_URL:-https://github.com}/$REPO/actions/runs/$GITHUB_RUN_ID"; fi

rows=""
red=0
green=0
red_list=""
while IFS=$'\t' read -r name path state; do
  [ -z "$name" ] && continue
  file="$(basename "$path")"
  runs="$(gh run list -R "$REPO" --workflow "$file" -L 100 --json conclusion,createdAt,url 2>/dev/null || echo '[]')"
  total24="$(echo "$runs" | jq --arg s "$since" '[.[] | select(.createdAt >= $s)] | length')"
  ok24="$(echo "$runs" | jq --arg s "$since" '[.[] | select(.createdAt >= $s and .conclusion == "success")] | length')"
  last_ok="$(echo "$runs" | jq -r '[.[] | select(.conclusion == "success")][0] | if . == null then "never (in last 100 runs)" else "\(.createdAt) \(.url)" end')"
  if [ "$ok24" -gt 0 ]; then
    verdict="green"; green=$((green+1))
  else
    verdict="RED"; red=$((red+1)); red_list="$red_list- \`$file\` ($name): $total24 runs in 24h, none successful. Last success: $last_ok"$'\n'
  fi
  rows="$rows| $name | \`$file\` | $state | $total24 | $ok24 | $verdict | $last_ok |"$'\n'
done < <(gh workflow list -R "$REPO" --all --json name,path,state --jq '.[] | [.name, .path, .state] | @tsv')

{
  echo "# Daily green check"
  echo
  echo "Generated: $now by scripts/daily-green-check.sh"
  [ -n "$run_url" ] && echo "Run: $run_url"
  echo
  echo "Window: runs created since $since (UTC). Green: $green. Red: $red."
  echo
  echo "| Workflow | File | State | Runs 24h | Successes 24h | Verdict | Last success |"
  echo "|---|---|---|---|---|---|---|"
  printf '%s' "$rows"
} > "$out"
echo "wrote $out (green: $green, red: $red)"

if [ "$red" -gt 0 ] && [ "${GREEN_CHECK_NO_ISSUE:-}" != "1" ]; then
  body="$(printf 'Daily green check found %s workflow(s) with no successful run in the last 24 hours (since %s UTC).\n\n%s\nFull table: data/green-check.md\n%s\n' "$red" "$since" "$red_list" "${run_url:+Run: $run_url}")"
  num="$(gh issue list -R "$REPO" --state open --search '"Build self-check" in:title' --json number,title --jq '[.[] | select(.title == "Build self-check")][0].number // empty')"
  if [ -z "$num" ]; then
    url="$(gh issue create -R "$REPO" --title "Build self-check" --body "$body")"
    echo "opened issue: $url"
  else
    url="$(gh issue comment "$num" -R "$REPO" --body "$body")"
    echo "commented: $url"
  fi
fi
