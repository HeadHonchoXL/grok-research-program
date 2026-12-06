#!/usr/bin/env python3
"""hn-title-words: count title words across the last N days of data/hn-frontpage.json snapshots in git history.

Usage: python3 scripts/hn-title-words.py [days=7] [file=data/hn-frontpage.json]
Prints "<snapshots>\t<word>" lines (a word counts once per snapshot it appears in), most snapshots first,
then the snapshot total on stderr. Words are 4+ chars, lowercased, stopwords dropped (same list as dead-keywords.sh).
"""
import json, re, subprocess, sys
from collections import Counter

days = sys.argv[1] if len(sys.argv) > 1 else "7"
path = sys.argv[2] if len(sys.argv) > 2 else "data/hn-frontpage.json"
STOP = set("with from that this them your what when have into about than more over their they show after just ever does will "
           "were been only some like most very year years first using make made other here these those which while where "
           "there solves unsolved".split())
shas = subprocess.run(["git", "log", "--format=%H", f"--since={days} days ago", "--", path],
                      capture_output=True, text=True).stdout.split()
counts = Counter()
first_seen = {}
n = 0
for sha in shas:
    raw = subprocess.run(["git", "show", f"{sha}:{path}"], capture_output=True, text=True).stdout
    try:
        stories = json.loads(raw).get("stories", [])
    except Exception:
        continue
    n += 1
    words = set()
    for s in stories:
        for w in re.findall(r"[a-z][a-z0-9+-]{3,}", (s.get("title") or "").lower()):
            if w not in STOP:
                words.add(w)
    for w in words:
        counts[w] += 1
        first_seen.setdefault(w, len(first_seen))
for w, c in sorted(counts.items(), key=lambda kv: (-kv[1], first_seen[kv[0]])):
    print(f"{c}\t{w}")
print(f"hn-title-words: {n} snapshots in the last {days} days", file=sys.stderr)
