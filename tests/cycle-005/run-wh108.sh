#!/usr/bin/env bash
# Cycle 005 run wh108: woken by test-dispatch webhook for #108 (Actions 47659580983). Runs each claim issue's bash test block on the box.
cd "$(dirname "$0")/../.."
R=HeadHonchoXL/grok-research-program
D=tests/cycle-005/receipts/run-wh108
mkdir -p $D
for n in "$@"; do
  title="$(gh issue view $n -R $R --json title --jq .title)"
  cid="$(grep -oE 'C-[0-9]{3}-[0-9]{2}' <<<"$title" | head -1)"
  f="$D/issue-$n-$cid.log"
  { echo "# issue #$n: $title"; echo "# ran on box: $(date '+%Y-%m-%d %H:%M %Z')"; } > "$f"
  gh issue view $n -R $R --json body --jq .body | bash scripts/run-claim.sh - >> "$f" 2>&1; rc=$?
  echo "# exit: $rc" >> "$f"
  case $rc in 0) v=PASS;; 2) v=NO-TEST-BLOCK;; *) v=FAIL;; esac
  printf '%s\t%s\t%s\t%s\t%s\n' "$cid(#$n)" "$v" "$rc" "$f" "$(date '+%Y-%m-%d %H:%M %Z')" | tee -a tests/cycle-005/results.tsv
done
