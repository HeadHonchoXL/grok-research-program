#!/usr/bin/env bash
# issue-ops-help: print the open backlog (unchecked items, not done) as a markdown list:
#   - `slug` — first sentence
# Used by issue-ops-build.yml when a comment is exactly "/build help" or "/build list".
# Usage: bash scripts/issue-ops-help.sh [backlog file]   (default build/BACKLOG.md)
set -euo pipefail
cd "$(dirname "$0")/.."
f="${1:-build/BACKLOG.md}"
python3 - "$f" <<'PY'
import re, sys
items = []
for line in open(sys.argv[1], encoding="utf-8"):
    m = re.match(r'^- \[ \] \*\*([^*]+)\*\*\s*(?:—|-)?\s*(.*)$', line.rstrip("\n"))
    if not m:
        continue
    slug, rest = m.group(1).strip(), m.group(2).strip()
    # first sentence: up to the first ". " / "! " / "? " outside backticks
    out, tick = [], False
    for i, ch in enumerate(rest):
        out.append(ch)
        if ch == "`":
            tick = not tick
        elif ch in ".!?" and not tick and (i + 1 == len(rest) or rest[i + 1] == " "):
            break
    items.append((slug, "".join(out).strip()))
print(f"open={len(items)}")
print("--- list ---")
for slug, first in items:
    print(f"- `{slug}` — {first}" if first else f"- `{slug}`")
PY
