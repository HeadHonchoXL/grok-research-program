#!/usr/bin/env bash
# T2 runner, Group B webhook run woken by build-ci 47688583162 (sha 41f149b, result=fail via force_fail=true; all 5 checks pass).
# Re-runs on the box, at current main, the bash test block of every open labeled claim issue with no T3 comment (#161-#173), raw receipts + tsv.
cd "$(dirname "$0")/../.."
w=wh-build-ci-47688583162; out=tests/cycle-008; d="$out/receipts/$w"; mkdir -p "$d" "$out/claims-from-issues"
R=HeadHonchoXL/grok-research-program
tsv="$out/results-$w.tsv"; printf 'claim_id\tverdict\texit_code\treceipt_path\tran_at\n' > "$tsv"
for n in $(seq 161 173); do
  f="$out/claims-from-issues/issue-$n.md"; gh api "repos/$R/issues/$n" --jq .body > "$f"
  id=$(grep -o -m1 'C-[0-9]\{3\}-[0-9]\+' "$f" | head -1)
  r="$d/issue-$n.log"; at="$(date '+%Y-%m-%d %H:%M %Z')"
  { echo "# issue #$n $id  ran_at=$at  sha=$(git rev-parse --short HEAD)  host=$(hostname)"; bash scripts/run-claim.sh "$f"; } > "$r" 2>&1; rc=$?
  case $rc in 0) v=PASS;; 2) v=NO-TEST-BLOCK;; *) v=FAIL;; esac
  printf '%s (#%s)\t%s\t%s\t%s\t%s\n' "$id" "$n" "$v" "$rc" "$r" "$at" >> "$tsv"
  echo "#$n $id $v (exit $rc)"
done
