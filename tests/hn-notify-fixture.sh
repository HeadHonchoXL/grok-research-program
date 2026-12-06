#!/usr/bin/env bash
# hn-notify-fixture-test-in-ci: run hn-watch-notify.sh in dry mode on the #109 fixture and fail
# unless look-at-dedupe recognizes HN item 50779419 as already filed under issue #109.
# Needs GH_TOKEN (issues read). Never posts: HN_WATCH_DRY=1, NOTIFY_SKIP_COMMENT=true, no webhook URL.
set -uo pipefail
expect='look-at-dedupe: HN item 50779419 already has issue #109'
out="$(env -u BUILD_HH_WEBHOOK_URL NOTIFY_SKIP_COMMENT=true HN_WATCH_DRY=1 bash scripts/hn-watch-notify.sh tests/fixtures/hn-109.json 2>&1)"
code=$?
echo "$out"
echo "hn-watch-notify exit: $code"
if [ "$code" != "0" ]; then echo "FAIL hn-notify-fixture: notify script exited $code"; exit 1; fi
if grep -qF "$expect" <<<"$out"; then echo "PASS hn-notify-fixture: dedupe path found #109"; exit 0; fi
echo "FAIL hn-notify-fixture: output is missing: $expect"; exit 1
