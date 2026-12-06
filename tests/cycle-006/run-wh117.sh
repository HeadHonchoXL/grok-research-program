#!/usr/bin/env bash
# T2 runner, Group B run woken by test-dispatch webhook for #117 (Actions 47660428828). Same as run.sh, own receipt folder.
cd "$(dirname "$0")/../.."
c=cycle-006; out="tests/$c/receipts/run-wh117"; mkdir -p "$out"
printf 'claim_id\tverdict\texit_code\treceipt_path\tran_at\n' > "$out/results.tsv"
for f in findings/$c/claims/C-*.md; do
  id="$(basename "$f" .md)"
  if ! grep -q '^- Testable here: yes' "$f"; then
    printf '%s\tskipped (%s)\t-\t-\t-\n' "$id" "$(sed -n 's/^- Testable here: //p' "$f")" >> "$out/results.tsv"; continue
  fi
  r="$out/$id.log"; at="$(date '+%Y-%m-%d %H:%M %Z')"
  { echo "# $id  ran_at=$at  host=$(hostname)"; bash scripts/run-claim.sh "$f"; } > "$r" 2>&1; rc=$?
  if [ "$rc" = 0 ]; then v=PASS; else v=FAIL; fi
  printf '%s\t%s\t%s\t%s\t%s\n' "$id" "$v" "$rc" "$r" "$at" >> "$out/results.tsv"
  echo "$id $v (exit $rc)"
done
