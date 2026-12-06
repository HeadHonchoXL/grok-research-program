#!/usr/bin/env bash
# Fetch the public GitHub Status API and write data/github-status.json
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p data
tmp="$(mktemp)"
curl -sS "https://www.githubstatus.com/api/v2/summary.json" -o "$tmp"
python3 - "$tmp" data/github-status.json << 'PY'
import json, sys, zoneinfo
from datetime import datetime

src, dest = sys.argv[1], sys.argv[2]
payload = json.load(open(src))
now = datetime.now(zoneinfo.ZoneInfo("America/Los_Angeles"))
out = {
    "fetched_at": now.strftime("%Y-%m-%d %H:%M:%S %Z"),
    "source": "https://www.githubstatus.com/api/v2/summary.json",
    "status": payload.get("status"),
    "page": payload.get("page"),
    "components": payload.get("components"),
    "incidents": payload.get("incidents"),
    "scheduled_maintenances": payload.get("scheduled_maintenances"),
}
with open(dest, "w") as f:
    json.dump(out, f, indent=2)
    f.write("\n")
status = payload.get("status") or {}
print("wrote", dest)
print("indicator:", status.get("indicator"))
print("description:", status.get("description"))
print("fetched_at:", out["fetched_at"])
PY
rm -f "$tmp"
