#!/usr/bin/env bash
# T2 runner, Group B webhook run woken by build-receipts f39f404 (build/receipts/2026-12-06-orphan-receipt-auto-salvage.md,
# Actions run 47689129327). Re-runs at current main the repo-local cycle-008 claims (C-008-65..69) and checks the salvage receipt's own claim.
cd "$(dirname "$0")/../.."
w=wh-build-receipts-f39f404; out=tests/cycle-008; d="$out/receipts/$w"; mkdir -p "$d"
tsv="$out/results-$w.tsv"; printf 'claim_id\tverdict\texit_code\treceipt_path\tran_at\n' > "$tsv"
for id in C-008-65 C-008-66 C-008-67 C-008-68 C-008-69; do
  r="$d/$id.log"; at="$(date '+%Y-%m-%d %H:%M %Z')"
  { echo "# $id  ran_at=$at  sha=$(git rev-parse --short HEAD)  host=$(hostname)"; bash scripts/run-claim.sh findings/cycle-008/claims/$id.md; } > "$r" 2>&1; rc=$?
  case $rc in 0) v=PASS;; 2) v=NO-TEST-BLOCK;; *) v=FAIL;; esac
  printf '%s\t%s\t%s\t%s\t%s\n' "$id" "$v" "$rc" "$r" "$at" >> "$tsv"; echo "$id $v (exit $rc)"
done
r="$d/orphan-receipt-auto-salvage.log"; at="$(date '+%Y-%m-%d %H:%M %Z')"
{ echo "# build receipt orphan-receipt-auto-salvage  ran_at=$at  sha=$(git rev-parse --short HEAD)"
  rc=0
  git merge-base --is-ancestor 4559b77 HEAD && echo "ok: 4559b77 (build: salvage zz-orphan-plant receipt) is on main" || { echo "MISSING: 4559b77 not on main"; rc=1; }
  test -f build/receipts/2026-12-06-zz-orphan-plant.md && echo "ok: planted receipt on main" || { echo "MISSING: planted receipt"; rc=1; }
  test -f scripts/salvage-receipt.sh && bash -n scripts/salvage-receipt.sh && echo "ok: scripts/salvage-receipt.sh present, bash -n clean" || { echo "MISSING/BAD: salvage-receipt.sh"; rc=1; }
  grep -q 'salvage-receipt.sh' scripts/unshipped-builds.sh && echo "ok: unshipped-builds.sh calls salvage-receipt.sh" || { echo "MISSING: unshipped-builds.sh does not call salvage-receipt.sh"; rc=1; }
  grep -q 'SALVAGE-FAILED' scripts/unshipped-builds.sh && echo "ok: SALVAGE-FAILED keep-folder path present" || { echo "MISSING: SALVAGE-FAILED path"; rc=1; }
  echo "RESULT: $([ $rc = 0 ] && echo PASS || echo FAIL) (exit $rc)"; exit $rc; } > "$r" 2>&1; rc=$?
printf 'orphan-receipt-auto-salvage\t%s\t%s\t%s\t%s\n' "$([ $rc = 0 ] && echo PASS || echo FAIL)" "$rc" "$r" "$at" >> "$tsv"; echo "salvage receipt exit $rc"
