#!/usr/bin/env bash
# Fetch the public Hacker News API top stories (top 10) and write data/hn-frontpage.json
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p data
python3 - data/hn-frontpage.json << 'PY'
import json, sys, urllib.request, zoneinfo
from datetime import datetime

dest = sys.argv[1]
api = "https://hacker-news.firebaseio.com/v0"
def get(url):
    with urllib.request.urlopen(url, timeout=30) as r:
        return json.load(r)

ids = get(f"{api}/topstories.json")[:10]
stories = []
for rank, sid in enumerate(ids, 1):
    item = get(f"{api}/item/{sid}.json") or {}
    stories.append({
        "rank": rank,
        "id": sid,
        "title": item.get("title"),
        "url": item.get("url") or f"https://news.ycombinator.com/item?id={sid}",
        "score": item.get("score"),
    })
now = datetime.now(zoneinfo.ZoneInfo("America/Los_Angeles"))
out = {
    "fetched_at": now.strftime("%Y-%m-%d %H:%M:%S %Z"),
    "source": f"{api}/topstories.json",
    "stories": stories,
}
with open(dest, "w") as f:
    json.dump(out, f, indent=2)
    f.write("\n")
print("wrote", dest, "fetched_at:", out["fetched_at"])
for s in stories:
    print(f"{s['rank']:>2}. [{s['score']}] {s['title']}")
PY
