#!/usr/bin/env bash
# T2 box re-run for webhook test-dispatch 47688693566 (issue #167): re-runs the bash test block of every open labeled claim issue with no T3 comment.
cd "$(dirname "$0")/../.."
d=tests/cycle-008/receipts/wh-test-dispatch-47688693566; mkdir -p "$d"
out="$d/results.tsv"; printf 'issue\tclaim_id\tlabel\tbox_exit\treceipt_path\tran_at\n' > "$out"
R=HeadHonchoXL/grok-research-program
for n in $(gh issue list -R $R --state open --limit 300 --json number,labels --jq '.[] | select([.labels[].name] | any(.=="needs-test" or .=="agent-test" or .=="tested-pass" or .=="tested-fail")) | .number'); do
  c=$(gh issue view $n -R $R --json comments --jq '[.comments[].body | select(test("T3"))] | length'); [ "$c" = "0" ] || continue
  gh issue view $n -R $R --json body --jq .body > "$d/issue-$n.md"
  lab=$(gh issue view $n -R $R --json labels --jq '[.labels[].name]|join(",")')
  id=$(grep -o -m1 'C-[0-9]\{3\}-[0-9]\+' "$d/issue-$n.md" | head -1)
  at="$(date '+%Y-%m-%d %H:%M %Z')"
  if ! grep -q '^```bash test' "$d/issue-$n.md"; then printf '%s\t%s\t%s\tno-test-block\t-\t%s\n' $n "$id" "$lab" "$at" >> "$out"; echo "#$n $id [$lab] no-test-block"; continue; fi
  r="$d/issue-$n.log"
  { echo "# issue #$n $id  ran_at=$at  host=$(hostname)"; bash scripts/run-claim.sh "$d/issue-$n.md"; } > "$r" 2>&1; rc=$?
  printf '%s\t%s\t%s\t%s\t%s\t%s\n' $n "$id" "$lab" $rc "$r" "$at" >> "$out"
  echo "#$n $id [$lab] box_exit=$rc"
done
