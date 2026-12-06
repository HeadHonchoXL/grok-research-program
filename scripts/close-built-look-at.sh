#!/usr/bin/env bash
# close-built-look-at: close every open "Look at:" issue whose backlog line (matched by "(from issue #N")
# is already checked off in build/BACKLOG.md. Comments the receipt link first if no comment has it yet,
# then closes the issue as completed. Dedupe (hn-watch-notify.sh) still sees closed issues, and
# hot-relabel-guard keeps the seen-again path from reopening a built issue.
# Usage: bash scripts/close-built-look-at.sh [issue ...]   (no args = every open Look at: issue)
# CLOSE_DRY=1 prints what it would do without commenting or closing.
set -uo pipefail
REPO="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
REPO_URL="https://github.com/$REPO"
RUN_URL="${GITHUB_SERVER_URL:-https://github.com}/$REPO/actions/runs/${GITHUB_RUN_ID:-local}"
BACKLOG="${BACKLOG:-build/BACKLOG.md}"
if [ $# -gt 0 ]; then issues="$*"
else
  issues="$(gh issue list -R "$REPO" --state open --search 'Look at: in:title' --limit 100 --json number,title \
    --jq '[.[] | select(.title | startswith("Look at:"))] | .[].number')"
fi
echo "open Look at: issues: $(echo $issues)"
closed=0
for n in $issues; do
  line="$(grep -m1 "^- \[x\].*(from issue #$n[^0-9]" "$BACKLOG" || true)"
  if [ -z "$line" ]; then
    if grep -q "^- \[ \].*(from issue #$n[^0-9]" "$BACKLOG"; then echo "#$n: backlog line still unchecked, leaving open"
    else echo "#$n: no backlog line, leaving open"; fi
    continue
  fi
  slug="$(printf '%s\n' "$line" | sed -n 's/^- \[x\] \*\*\([^*]*\)\*\*.*/\1/p')"
  receipt="$(printf '%s\n' "$line" | grep -o 'build/receipts/[^`) ]*\.md' | head -1)"
  link="${receipt:+$REPO_URL/blob/main/$receipt}"
  echo "#$n: backlog line '$slug' is checked off (receipt: ${link:-none})"
  has_receipt=0
  if [ -n "$receipt" ] && gh issue view "$n" -R "$REPO" --json comments --jq '.comments[].body' | grep -qF "$receipt"; then has_receipt=1; fi
  echo "#$n: receipt already commented: $has_receipt"
  if [ "${CLOSE_DRY:-0}" = 1 ]; then echo "#$n: dry run, would close as completed"; continue; fi
  if [ "$has_receipt" = 0 ]; then
    gh issue comment "$n" -R "$REPO" --body "Backlog line **$slug** for this issue is built and checked off.
Receipt: ${link:-no receipt link in the backlog line}
Run: $RUN_URL" >/dev/null && echo "#$n: receipt comment posted"
  fi
  gh issue close "$n" -R "$REPO" --reason completed --comment "Closing as completed: backlog line **$slug** is checked off (built-look-at-closes). Dedupe still sees this closed issue, so the story won't open a second Look at: issue. Run: $RUN_URL" >/dev/null \
    && { echo "#$n: closed as completed"; closed=$((closed+1)); } || echo "#$n: close failed"
done
echo "built-look-at-closes: closed $closed"
