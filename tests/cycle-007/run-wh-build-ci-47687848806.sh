#!/usr/bin/env bash
# T2 runner, Group B webhook run woken by build-ci 47687848806 (sha cbacbbc, result=fail): re-runs on the box, at current main,
# the bash test block of every claim that FAILed in that Actions run, plus validate.sh (the build-level fail). Raw receipts + tsv.
cd "$(dirname "$0")/../.."
w=wh-build-ci-47687848806; out=tests/cycle-007; d="$out/receipts/$w"; mkdir -p "$d" "$out/claims-from-issues"
tsv="$out/results-$w.tsv"; printf 'claim_id\tverdict\texit_code\treceipt_path\tran_at\n' > "$tsv"
at="$(date '+%Y-%m-%d %H:%M %Z')"
{ echo "# scripts/validate.sh  ran_at=$at  sha=$(git rev-parse --short HEAD)"; bash scripts/validate.sh; } > "$d/validate.log" 2>&1; rc=$?
printf 'validate.sh\t%s\t%s\t%s\t%s\n' "$([ $rc = 0 ] && echo PASS || echo FAIL)" "$rc" "$d/validate.log" "$at" >> "$tsv"; echo "validate.sh exit $rc"
for id in C-001-04 C-001-11 C-002-06 C-005-09 C-006-06 C-006-12 C-007-36 C-007-37; do
  n="$(gh issue list -R HeadHonchoXL/grok-research-program --state all --search "$id in:title" --json number,title --jq "[.[]|select(.title|contains(\"$id:\"))][0].number")"
  f="$out/claims-from-issues/issue-$n.md"
  gh issue view "$n" -R HeadHonchoXL/grok-research-program --json body --jq .body > "$f"
  r="$d/issue-$n.log"; at="$(date '+%Y-%m-%d %H:%M %Z')"
  { echo "# issue #$n $id  ran_at=$at  sha=$(git rev-parse --short HEAD)  host=$(hostname)"; bash scripts/run-claim.sh "$f"; } > "$r" 2>&1; rc=$?
  case $rc in 0) v=PASS;; 2) v=NO-TEST-BLOCK;; *) v=FAIL;; esac
  printf '%s (#%s)\t%s\t%s\t%s\t%s\n' "$id" "$n" "$v" "$rc" "$r" "$at" >> "$tsv"
  echo "#$n $id $v (exit $rc)"
done
