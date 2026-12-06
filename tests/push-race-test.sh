#!/usr/bin/env bash
# chain-child-push-race-flag: build-chain.sh's is_push_race must flag a child run whose
# failed log has a rejected push (github-status run 47686518794 lost a push to main)
# and must not flag a clean run (hn-frontpage 47686521192).
set -u
cd "$(dirname "$0")/.."
REPO="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
eval "$(sed -n '/^is_push_race() {/,/^}/p' scripts/build-chain.sh)"
fail=0
if is_push_race 47686518794; then echo "PASS: 47686518794 (rejected push) -> push-race"; else echo "FAIL: 47686518794 not flagged"; fail=1; fi
if is_push_race 47686521192; then echo "FAIL: 47686521192 (clean run) flagged"; fail=1; else echo "PASS: 47686521192 (clean) -> not push-race"; fi
exit $fail
