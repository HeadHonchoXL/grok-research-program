#!/usr/bin/env bash
# fixture-env-in-all-copiers: fail if any fixture copier drops a fixture file type.
# 1. Real tree: scripts/fixture-copiers-check.sh must PASS.
# 2. Planted: a temp copy of the repo's scripts/tests/workflows plus tests/zz-planted-copier-test.sh that
#    copies tests/fixtures/*.json and *.expect but not *.env; the check must FAIL and name the file and .env.
# Picked up by tests/run-all.sh with no workflow edit.
set -uo pipefail
cd "$(dirname "$0")/.."
ok=1
echo "== real tree =="
out="$(bash scripts/fixture-copiers-check.sh "$PWD" 2>&1)"; code=$?
echo "$out"
if [ "$code" = 0 ]; then echo "ok: real tree passes"; else echo "BAD: real tree fails (exit $code)"; ok=0; fi

echo "== planted copier that skips .env =="
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/.github"
cp -r scripts tests "$tmp"/
cp -r .github/workflows "$tmp/.github/"
printf '%s\n' '#!/usr/bin/env bash' 'tmp="$(mktemp -d)"' 'cp tests/fixtures/*.json tests/fixtures/*.expect "$tmp"/' > "$tmp/tests/zz-planted-copier-test.sh"
out="$(bash scripts/fixture-copiers-check.sh "$tmp" 2>&1)"; code=$?
echo "$out"
if [ "$code" = 1 ]; then echo "ok: planted tree fails (exit 1)"; else echo "BAD: planted tree exit $code (want 1)"; ok=0; fi
if grep -qE '^FAIL tests/zz-planted-copier-test\.sh:3 .*drops:.* \.env' <<<"$out"; then echo "ok: planted copier named with .env dropped"; else echo "BAD: planted copier not named"; ok=0; fi

if [ "$ok" = 1 ]; then echo "fixture-copiers-test: PASS"; exit 0; else echo "fixture-copiers-test: FAIL"; exit 1; fi
