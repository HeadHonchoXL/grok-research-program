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
  # dashboard-gh-403-tolerant: a rate-limited/failed gh must not kill the rest of the dashboard
  runs_err="$(mktemp)"
  if runs_out="$(gh run list -R "$REPO" -L 10 --json workflowName,status,conclusion,event,createdAt,url \
    --jq '.[] | "| \(.workflowName) | \(.status) | \(.conclusion) | \(.event) | \(.createdAt) | \(.url) |"' 2>"$runs_err")"; then
    [ -n "$runs_out" ] && printf '%s\n' "$runs_out"
  else
    echo
    echo "- gh run list failed: $(head -n 1 "$runs_err")"
  fi
  rm -f "$runs_err"
  echo
  echo "## GitHub status"
  echo
  if [ -f data/github-status.json ]; then
    jq -r '"- Indicator: \(.status.indicator)\n- Description: \(.status.description)\n- Snapshot fetched: \(.fetched_at)"' data/github-status.json
  else
    echo "- data/github-status.json not found"
  fi
  echo
  echo "## GitHub API budget"
  echo
  # gh-rate-limit-backoff-note: data/gh-rate.json from scripts/gh-rate.sh (heartbeat.yml, or a builder on the box)
  if [ -f data/gh-rate.json ]; then
    jq -r '"- Core: \(.core.remaining)/\(.core.limit) left, resets \(.core.reset_pt)\n- GraphQL: \(.graphql.remaining)/\(.graphql.limit) left, resets \(.graphql.reset_pt)\n- Token: \(.source), fetched \(.fetched_at)"' data/gh-rate.json
  else
    echo "- data/gh-rate.json not found"
  fi
  echo
  echo "## Pulse"
  echo
  if [ -f data/repo-pulse.json ]; then
    jq -r '"- Open issues: \(.open_issues)\n- Latest commit: `\(.latest_commit.sha[0:7])` \(.latest_commit.message) (\(.latest_commit.author), \(.latest_commit.date))\n- Latest tag: \(.latest_tag // "none")\n- Last 10 runs: \([.last_runs[] | select(.conclusion == "success")] | length) success / \([.last_runs[] | select(.conclusion == "failure")] | length) failure / \([.last_runs[] | select(.conclusion == "skipped")] | length) skipped / \([.last_runs[] | select(.conclusion != "success" and .conclusion != "failure" and .conclusion != "skipped")] | length) other (in progress, cancelled)\n- Pulse fetched: \(.fetched_at)"' data/repo-pulse.json
  else
    echo "- data/repo-pulse.json not found"
  fi
  echo
  echo "## Group A wakes"
  echo
  # group-a-wake-count-in-dashboard: receipt-push wakes of the Group A research routine from data/group-a-wakes.log
  if [ -f data/group-a-wakes.log ]; then
    cut24="$(date -d '24 hours ago' +%s)"
    ga_total=0; ga_bad=0; gb_total=0; gb_bad=0
    while IFS= read -r line; do
      [ -z "$line" ] && continue
      ts="$(printf '%s' "$line" | cut -d'|' -f1 | sed 's/ *$//')"
      s="$(date -d "$ts" +%s 2>/dev/null || echo 0)"
      [ "$s" -ge "$cut24" ] || continue
      ga_total=$((ga_total+1))
      code="$(printf '%s' "$line" | grep -oE '\| http=[^ |]*' | head -1 | sed 's/^| http=//')"
      [ "$code" = 200 ] || ga_bad=$((ga_bad+1))
      # group-b-wake-count-in-dashboard: the same receipt push also fans out to Group B (http_b=)
      code_b="$(printf '%s' "$line" | grep -oE '\| http_b=[^ |]*' | head -1 | sed 's/^| http_b=//' || true)"
      if [ -n "$code_b" ]; then
        gb_total=$((gb_total+1))
        [ "$code_b" = 200 ] || gb_bad=$((gb_bad+1))
      fi
    done < data/group-a-wakes.log
    echo "- Wakes in the last 24h: $ga_total"
    echo "- Non-200 in the last 24h: $ga_bad"
    echo "- Group B wakes (http_b=) in the last 24h: $gb_total"
    echo "- Group B non-200 in the last 24h: $gb_bad"
    echo "- Latest: \`$(tail -n 1 data/group-a-wakes.log)\`"
  else
    echo "- data/group-a-wakes.log not found"
  fi
  echo
  echo "## Workflow map"
  echo
  if [ -f data/workflow-map.md ]; then
    echo "- [data/workflow-map.md](../data/workflow-map.md): $(grep -m1 '^Totals:' data/workflow-map.md | sed 's/^Totals: //')"
  else
    echo "- data/workflow-map.md not found"
  fi
  echo
  echo "## Snapshots"
  echo
  echo "### HN top 3"
  echo
  if [ -f data/hn-frontpage.json ]; then
    jq -r '.stories[:3][] | "- #\(.rank) [\(.title)](\(.url)) — \(.score) points"' data/hn-frontpage.json
    echo "- Snapshot fetched: $(jq -r '.fetched_at' data/hn-frontpage.json)"
  else
    echo "- data/hn-frontpage.json not found"
  fi
  echo
  echo "### HN keyword hits (last 7 days)"
  echo
  # keyword-hit-stats: hits per keyword in data/hn-keywords.txt from data/hn-keyword-hits.tsv; 0 = dead keyword
  if [ -f data/hn-keywords.txt ]; then
    cut7="$(date -d '7 days ago' +%s)"
    recent="$( [ -f data/hn-keyword-hits.tsv ] && tail -n +2 data/hn-keyword-hits.tsv | while IFS=$'\t' read -r ts kw _rest; do
      s="$(date -d "$ts" +%s 2>/dev/null || echo 0)"; [ "$s" -ge "$cut7" ] && printf '%s\n' "$kw"; done )"
    echo "| Keyword | Hits (7d) | Last hit (PT) |"
    echo "|---|---|---|"
    while IFS= read -r kw; do
      kw="$(printf '%s' "$kw" | tr -d '\r')"; [ -z "$kw" ] && continue; [ "${kw:0:1}" = "#" ] && continue
      c="$(printf '%s\n' "$recent" | grep -cxF -- "$kw" || true)"
      last="$( [ -f data/hn-keyword-hits.tsv ] && awk -F'\t' -v k="$kw" 'NR>1 && $2==k {t=$1} END {print t}' data/hn-keyword-hits.tsv)"
      if [ "$c" = 0 ]; then st=" (dead)"; else st=""; fi
      echo "| \`$kw\` | $c$st | ${last:-never} |"
    done < data/hn-keywords.txt
  else
    echo "- data/hn-keywords.txt not found"
  fi
  echo
  echo "### Last chain"
  echo
  if [ -f data/chain-last.md ]; then
    grep -E '^- (Finished|Parent run|Overall):' data/chain-last.md || true
    grep -E '^\| `' data/chain-last.md | awk -F'|' '{gsub(/^ +| +$/,"",$2); gsub(/^ +| +$/,"",$5); gsub(/^ +| +$/,"",$3); print "- " $2 ": " $5 " (" $3 ")"}'
  else
    echo "- data/chain-last.md not found"
  fi
  echo
  echo "### Last worktree sweep"
  echo
  # drop-shipped-in-builder-header: newest section of data/unshipped-builds.md (written by scripts/sweep-log.sh)
  if [ -f data/unshipped-builds.md ] && grep -q '^## ' data/unshipped-builds.md; then
    sec="$(awk '/^## /{n++} n==1' data/unshipped-builds.md)"
    echo "- $(printf '%s\n' "$sec" | head -1 | sed 's/^## //')"
    printf '%s\n' "$sec" | grep -E '^unshipped:|^sweep: (shipped|dropped) ' | sed 's/^/- /' || true
    printf '%s\n' "$sec" | grep -E '^sweep: (DROP-CANDIDATE|DROPPED|DROP-FAILED|SALVAGED|REFUSED|SHIPPED) ' | sed 's/^/  - /' || true
  else
    echo "- data/unshipped-builds.md not found"
  fi
  echo
  echo "### Snapshot age (stale = older than 2 hours, by last commit time)"
  echo
  echo "| File | Last committed (PT) | Age | State |"
  echo "|---|---|---|---|"
  now_s="$(date +%s)"
  for f in data/*.json; do
    [ -f "$f" ] || continue
    ts="$(git log -1 --format=%ct -- "$f" 2>/dev/null || true)"
    [ -n "$ts" ] || ts="$(stat -c %Y "$f")"
    age_min=$(( (now_s - ts) / 60 ))
    state=fresh; [ "$age_min" -gt 120 ] && state="**STALE**"
    echo "| \`$f\` | $(TZ=America/Los_Angeles date -d "@$ts" '+%Y-%m-%d %H:%M %Z') | ${age_min} min | $state |"
  done
} > "$out"
echo "wrote $out (open: $open_count, done: $done_count)"
