#!/usr/bin/env bash
# Read data/github-events.json; if the newest event is older than QUIET_MINUTES (default 60),
# POST {event:'repo-quiet', minutes, last_event, run_url} to BUILD_HH_WEBHOOK_URL.
# Without the webhook env set it only prints what it would send.
set -euo pipefail
cd "$(dirname "$0")/.."
THRESH="${QUIET_MINUTES:-60}"
RUN_URL="${GITHUB_SERVER_URL:-https://github.com}/${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}/actions/runs/${GITHUB_RUN_ID:-local}"
body="$(python3 - data/github-events.json "$THRESH" "$RUN_URL" << 'PY'
import json, sys
from datetime import datetime, timezone
d = json.load(open(sys.argv[1])); thresh = float(sys.argv[2])
ev = d["events"][0] if d.get("events") else None
if not ev:
    print(""); sys.exit()
age = (datetime.now(timezone.utc) - datetime.fromisoformat(ev["created_at"].replace("Z", "+00:00"))).total_seconds() / 60
if age < thresh:
    print(""); sys.stderr.write(f"repo active: newest event {age:.1f} min old < {thresh} min threshold\n"); sys.exit()
print(json.dumps({"event": "repo-quiet", "minutes": round(age, 1), "threshold": thresh, "last_event": ev, "run_url": sys.argv[3]}))
PY
)"
if [ -z "$body" ]; then echo "no quiet wake"; exit 0; fi
echo "quiet wake body: $body"
if [ -z "${BUILD_HH_WEBHOOK_URL:-}" ]; then echo "BUILD_HH_WEBHOOK_URL not set, not posting"; exit 0; fi
code="$(curl -sS -o /tmp/quiet-out -w "%{http_code}" -X POST "$BUILD_HH_WEBHOOK_URL" \
  -H "Authorization: Bearer $BUILD_HH_WEBHOOK_KEY" -H "Content-Type: application/json" -d "$body")"
echo "repo-quiet webhook HTTP $code"
