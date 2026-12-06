#!/usr/bin/env bash
# ship-build: run the lint gate in a builder worktree, refuse to push on FAIL, otherwise pull --rebase and push to main.
# Usage: scripts/ship-build.sh <slug>        (ships /workspace/hh-builds/<slug>)
#        scripts/ship-build.sh .             (ships the current checkout)
# Gate: tests/validate-test.sh (actionlint + shellcheck, YAML parse, bash -n) and tests/workflow-dup-keys-test.sh,
# plus FIXTURE_OFFLINE=1 tests/run-fixtures.sh when scripts/hn-*.sh or tests/fixtures/ changed.
# SHIP_DRY=1 runs the gate and prints what it would push without pushing.
set -uo pipefail
slug="${1:?usage: ship-build.sh <slug>|.}"
base="${BUILDER_WORKTREE_BASE:-/workspace/hh-builds}"
if [ "$slug" = "." ]; then dir="$(pwd)"; else dir="$base/$slug"; fi
[ -d "$dir" ] || { echo "ship-build: no folder $dir"; exit 2; }
cd "$dir" || exit 2
echo "ship-build: $dir on $(git rev-parse --abbrev-ref HEAD) at $(git rev-parse --short HEAD)"
fail=0
for t in tests/validate-test.sh tests/workflow-dup-keys-test.sh; do
  [ -f "$t" ] || { echo "ship-build: $t missing, skipped"; continue; }
  out="$(GITHUB_STEP_SUMMARY=/dev/null bash "$t" 2>&1)"; rc=$?
  if [ "$rc" = 0 ]; then
    echo "ship-build: $t PASS"
  else
    fail=1
    echo "ship-build: $t FAIL (exit $rc)"
    printf '%s\n' "$out" | grep -E '^\s*\.github/workflows/[^ ]+:[0-9]+:[0-9]+:|^(scripts|tests)/.*: line [0-9]+:|FAIL|Traceback|Error|dup' | sed 's/^/  /'
  fi
done
# ship-build-runs-fixtures: when this push touches scripts/hn-*.sh or tests/fixtures/ (committed vs origin/main,
# or in the working tree), also run the HN fixture suite offline (gh stubbed, same data as build-ci) and refuse on FAIL.
# C-001-04 (the cycle-003 claim for scripts/validate.sh) is covered by tests/validate-test.sh above.
# SHIP_FORCE_FIXTURES=1 runs the suite even when no HN path changed.
git fetch -q origin main 2>/dev/null || true
changed="$( { git diff --name-only origin/main...HEAD 2>/dev/null; git diff --name-only HEAD 2>/dev/null; git ls-files --others --exclude-standard 2>/dev/null; } | sort -u)"
hn_hits="$(printf '%s\n' "$changed" | grep -E '^scripts/hn-[^/]*\.sh$|^tests/fixtures/' || true)"
if [ -n "$hn_hits" ] || [ "${SHIP_FORCE_FIXTURES:-}" = 1 ]; then
  echo "ship-build: HN path touched, running fixtures:"; printf '%s\n' "${hn_hits:-(forced by SHIP_FORCE_FIXTURES=1)}" | sed 's/^/  /'
  fout="$(FIXTURE_OFFLINE=1 bash tests/run-fixtures.sh 2>&1)"; frc=$?
  if [ "$frc" = 0 ]; then
    echo "ship-build: tests/run-fixtures.sh PASS ($(printf '%s\n' "$fout" | tail -1))"
  else
    fail=1
    echo "ship-build: tests/run-fixtures.sh FAIL (exit $frc)"
    printf '%s\n' "$fout" | grep -E '^(FAIL|PASS) |missing|must be absent|^fixtures:' | sed 's/^/  /'
  fi
else
  echo "ship-build: no scripts/hn-*.sh or tests/fixtures/ change, fixtures skipped"
fi
if [ "$fail" = 1 ]; then
  echo "ship-build: REFUSED to push (fix the lines above, then rerun)"
  exit 1
fi
if [ -n "$(git status --porcelain --untracked-files=no)" ]; then
  echo "ship-build: uncommitted tracked changes, commit them first:"; git status --short --untracked-files=no | sed 's/^/  /'
  exit 3
fi
if [ "${SHIP_DRY:-}" = 1 ]; then
  echo "ship-build: gate green, SHIP_DRY=1 so not pushing ($(git log --oneline origin/main..HEAD | wc -l) commits ahead)"
  exit 0
fi
git pull -q --rebase origin main || { echo "ship-build: rebase failed"; exit 4; }
git push origin HEAD:main || { echo "ship-build: push failed"; exit 5; }
echo "ship-build: SHIPPED $(git rev-parse --short HEAD) to main"
