#!/usr/bin/env bash
# local-fixtures-match-ci: run every fixture with FIXTURE_OFFLINE=1 (gh stubbed from tests/fixtures/gh-stub) and
# require the same all-pass result the live run gives, so a local green on the box means a green build-ci.
# Picked up by tests/run-all.sh with no workflow edit.
set -uo pipefail
cd "$(dirname "$0")/.."
out="$(FIXTURE_OFFLINE=1 bash tests/run-fixtures.sh 2>&1)"; code=$?
echo "$out" | grep -E '^(offline|PASS|FAIL|fixtures:)|gh-stub: would'
grep -q '^offline: gh stubbed from tests/fixtures/gh-stub' <<<"$out" || { echo "FAIL: stub not on PATH"; exit 1; }
if grep -q 'gh-stub: would' <<<"$out"; then echo "FAIL: a dry fixture run tried a gh write"; exit 1; fi
[ "$code" = "0" ] || { echo "FAIL: offline fixtures exit $code"; exit 1; }
echo "offline fixtures: PASS"
