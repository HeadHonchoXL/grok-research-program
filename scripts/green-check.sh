#!/usr/bin/env bash
# Daily green check: for every workflow in the repo, did it have a successful run in the last 24 hours?
# Writes data/green-check.md with the table. When any workflow is not green, opens (or comments on)
# the "Build self-check" issue with the same table.
set -euo pipefail
cd "$(dirname "$0")/.."
REPO="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
out=data/green-check.md
mkdir -p data
now_pt="$(TZ=America/Los_Angeles date '+%Y-%m-%d %H:%M:%S %Z')"
since="$(date -u -d "${GREEN_CHECK_HOURS:-24} hours ago" '+%Y-%m-%dT%H:%M:%SZ')"
run_url="${GITHUB_SERVER_URL:-https://github.com}/${REPO}/actions/runs/${GITHUB_RUN_ID:-local}"
red=0
rows=""
while IFS=$'\t' read -r wid wname wpath wstate; do
  file="$(basename "$wpath")"
  total="$(gh api "repos/$REPO/actions/workflows/$wid/runs?created=>=$since&per_page=100" --jq '.total_count')"
  ok_json="$(gh api "repos/$REPO/actions/workflows/$wid/runs?created=>=$since&status=success&per_page=1" --jq '[.total_count, (.workflow_runs[0].html_url // ""), (.workflow_runs[0].created_at // "")] | @tsv')"
  ok_count="$(echo "$ok_json" | cut -f1)"
  ok_url="$(echo "$ok_json" | cut -f2)"
  ok_at="$(echo "$ok_json" | cut -f3)"
  last="$(gh api "repos/$REPO/actions/workflows/$wid/runs?per_page=1" --jq '.workflow_runs[0] | if . == null then "never\t" else "\(.conclusion // .status)\t\(.html_url)" end')"
  last_c="$(echo "$last" | cut -f1)"
  last_url="$(echo "$last" | cut -f2)"
  if [ "$file" = "daily-green-check.yml" ] && [ -n "${GITHUB_RUN_ID:-}" ]; then
    verdict="green"
    evidence="this run ($run_url)"
  elif [ "${ok_count:-0}" -gt 0 ]; then
    verdict="green"
    evidence="[latest success]($ok_url) $ok_at"
  else
    verdict="NOT GREEN"
    red=$((red+1))
    if [ -n "$last_url" ]; then evidence="last run: $last_c ([run]($last_url))"; else evidence="never ran"; fi
  fi
  rows+="| $wname | \`$file\` | $wstate | $total | $ok_count | $verdict | $evidence |"$'\n'
done < <(gh api "repos/$REPO/actions/workflows?per_page=100" --jq '.workflows[] | [.id, .name, .path, .state] | @tsv')

{
  echo "# Daily green check"
  echo
  echo "Generated: $now_pt by scripts/green-check.sh ($run_url)"
  echo
  echo "Window: runs created since $since (last ${GREEN_CHECK_HOURS:-24} hours)."
  echo
  echo "Not green: $red"
  echo
  echo "| Workflow | File | State | Runs (24h) | Successes (24h) | Verdict | Evidence |"
  echo "|---|---|---|---|---|---|---|"
  printf '%s' "$rows"
} > "$out"
echo "wrote $out (not green: $red)"

if [ "$red" -gt 0 ] && [ "${GREEN_CHECK_NO_ISSUE:-0}" != "1" ]; then
  title="Build self-check"
  num="$(gh issue list -R "$REPO" --state open --search "\"$title\" in:title" --json number,title --jq "map(select(.title == \"$title\")) | .[0].number // empty")"
  body_file="$(mktemp)"
  { echo "**$red workflow(s) had no successful run in the last ${GREEN_CHECK_HOURS:-24} hours.**"; echo; tail -n +3 "$out"; } > "$body_file"
  if [ -n "$num" ]; then
    gh issue comment "$num" -R "$REPO" --body-file "$body_file"
  else
    gh issue create -R "$REPO" --title "$title" --body-file "$body_file"
  fi
fi
