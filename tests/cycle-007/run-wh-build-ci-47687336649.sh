#!/usr/bin/env bash
# T2 runner, Group B webhook run woken by build-ci 47687336649: runs the bash test block from each open claim issue body
# (cycle-007 claims live only in issue bodies), saves raw receipts, appends results-wh-build-ci-47687336649.tsv.
cd "$(dirname "$0")/../.."
out=tests/cycle-007; mkdir -p "$out/receipts/wh-build-ci-47687336649" "$out/claims-from-issues"
tsv="$out/results-wh-build-ci-47687336649.tsv"
printf 'claim_id\tverdict\texit_code\treceipt_path\tran_at\n' > "$tsv"
for n in "$@"; do
  f="$out/claims-from-issues/issue-$n.md"
  gh issue view "$n" -R HeadHonchoXL/grok-research-program --json body --jq .body > "$f"
  id="$(head -1 "$f" | sed -n 's/^# \(C-[0-9]*-[0-9]*\):.*/\1/p')"
  r="$out/receipts/wh-build-ci-47687336649/issue-$n.log"; at="$(date '+%Y-%m-%d %H:%M %Z')"
  { echo "# issue #$n $id  ran_at=$at  host=$(hostname)"; bash scripts/run-claim.sh "$f"; } > "$r" 2>&1; rc=$?
  case $rc in 0) v=PASS;; 2) v=NO-TEST-BLOCK;; *) v=FAIL;; esac
  printf '%s (#%s)\t%s\t%s\t%s\t%s\n' "$id" "$n" "$v" "$rc" "$r" "$at" >> "$tsv"
  echo "#$n $id $v (exit $rc)"
done
