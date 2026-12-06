#!/usr/bin/env bash
# Fetch the public GitHub events API for this repo and write the latest 15 events
# (type, actor, created_at in UTC and Pacific) to data/github-events.json.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p data
REPO="${GITHUB_REPOSITORY:-HeadHonchoXL/grok-research-program}"
python3 - data/github-events.json "$REPO" << 'PY'
import json, sys, urllib.request, zoneinfo
from datetime import datetime
dest, repo = sys.argv[1], sys.argv[2]
url = f"https://api.github.com/repos/{repo}/events?per_page=15"
req = urllib.request.Request(url, headers={"Accept": "application/vnd.github+json", "User-Agent": "grok-research-program"})
with urllib.request.urlopen(req, timeout=30) as r:
    events = json.load(r)
pac = zoneinfo.ZoneInfo("America/Los_Angeles")
rows = []
for e in events[:15]:
    ts = e.get("created_at")
    local = datetime.fromisoformat(ts.replace("Z", "+00:00")).astimezone(pac).strftime("%Y-%m-%d %H:%M:%S %Z") if ts else None
    rows.append({"type": e.get("type"), "actor": (e.get("actor") or {}).get("login"), "created_at": ts, "created_at_pacific": local})
out = {"fetched_at": datetime.now(pac).strftime("%Y-%m-%d %H:%M:%S %Z"), "source": url, "count": len(rows), "events": rows}
with open(dest, "w") as f:
    json.dump(out, f, indent=2); f.write("\n")
print("wrote", dest, "events:", len(rows), "fetched_at:", out["fetched_at"])
for r in rows:
    print(f"{r['created_at_pacific']}  {r['type']:<28} {r['actor']}")
PY
