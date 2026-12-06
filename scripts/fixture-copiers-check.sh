#!/usr/bin/env bash
# fixture-copiers-check: find every script or workflow that copies tests/fixtures by hand-listed globs
# (cp ... tests/fixtures/*.json ...) and FAIL when it skips a file type that tests/fixtures holds
# (e.g. a copier that copies *.json and *.expect but not *.env). Copiers that use tests/lib/fixture-copy.sh
# or copy the whole dir (cp -r tests/fixtures/.) are fine.
# Usage: scripts/fixture-copiers-check.sh [root]   (default: repo root). Exit 0 clean, 1 on any gap.
set -uo pipefail
root="${1:-$(cd "$(dirname "$0")/.." && pwd)}"
cd "$root" || exit 2
types="$(find tests/fixtures -maxdepth 1 -type f -name '*.*' | sed 's/.*\.//' | sort -u | tr '\n' ' ')"
echo "fixture file types in tests/fixtures: $types"
bad=0; seen=0
while IFS= read -r f; do
  case "$f" in scripts/fixture-copiers-check.sh|tests/fixture-copiers-test.sh) continue ;; esac
  lines="$(grep -nE 'cp[^#]*tests/fixtures/\*\.[A-Za-z]+' "$f" || true)"
  [ -n "$lines" ] || continue
  seen=$((seen+1))
  copied="$(printf '%s\n' "$lines" | grep -oE 'tests/fixtures/\*\.[A-Za-z]+' | sed 's/.*\.//' | sort -u | tr '\n' ' ')"
  missing=""
  for t in $types; do
    case " $copied " in *" $t "*) ;; *) missing="$missing .$t" ;; esac
  done
  first="$(printf '%s\n' "$lines" | head -1 | cut -d: -f1)"
  if [ -n "$missing" ]; then
    echo "FAIL $f:$first copies only [$copied] and drops:$missing (use tests/lib/fixture-copy.sh)"
    bad=1
  else
    echo "ok   $f:$first copies every type [$copied]"
  fi
done < <(find scripts tests .github/workflows -type f \( -name '*.sh' -o -name '*.yml' -o -name '*.yaml' \) 2>/dev/null | grep -v '^tests/fixtures/' | sort)
helpers="$(grep -rlE 'tests/lib/fixture-copy\.sh|cp -r tests/fixtures/\.' scripts tests .github/workflows 2>/dev/null | grep -vE '^tests/lib/|^scripts/fixture-copiers-check.sh' | sort | tr '\n' ' ')"
echo "whole-dir copiers: ${helpers:-none}"
echo "hand-listed copiers: $seen"
if [ "$bad" = 1 ]; then echo "fixture-copiers-check: FAIL"; exit 1; fi
echo "fixture-copiers-check: PASS"
