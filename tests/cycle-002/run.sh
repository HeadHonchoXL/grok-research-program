#!/usr/bin/env bash
# T2 runner for cycle-002: runs every claim marked "Testable here: yes", saves raw receipts, writes results.tsv.
cd "$(dirname "$0")/../.."
c=cycle-002; out="tests/$c"; mkdir -p "$out/receipts"
printf 'claim_id\tverdict\texit_code\treceipt_path\tran_at\n' > "$out/results.tsv"
pass=0; fail=0; skip=0
for f in findings/cycle-001/claims/C-*.md findings/$c/claims/C-*.md; do [ -f "$f" ] || continue
  id="$(basename "$f" .md)"
  if ! grep -q '^- Testable here: yes' "$f"; then
    printf '%s\tskipped (%s)\t-\t-\t-\n' "$id" "$(sed -n 's/^- Testable here: //p' "$f")" >> "$out/results.tsv"; skip=$((skip+1)); continue
  fi
  r="$out/receipts/$id.log"; at="$(date '+%Y-%m-%d %H:%M %Z')"
  { echo "# $id  ran_at=$at  host=$(hostname)"; bash scripts/run-claim.sh "$f"; } > "$r" 2>&1; rc=$?
  if [ "$rc" = 0 ]; then v=PASS; pass=$((pass+1)); else v=FAIL; fail=$((fail+1)); fi
  printf '%s\t%s\t%s\t%s\t%s\n' "$id" "$v" "$rc" "$r" "$at" >> "$out/results.tsv"
  echo "$id $v (exit $rc)"
done
echo "pass=$pass fail=$fail skipped=$skip"
