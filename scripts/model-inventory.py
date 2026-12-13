#!/usr/bin/env python3
"""model-inventory: snapshot the public OpenRouter model list and diff it against the last snapshot.

From "What we learned running an LLM honeypot network" (HN, issue #176): 76% of scanner traffic was
inventory (model lists, version checks) and the most novel attack swapped the model behind an alias.
So we keep our own inventory of what is served, and flag any model whose price or context changed under
the same id (a swap signal), plus models added and removed.

Usage: model-inventory.py [--source URL_OR_FILE] [--out data/model-inventory.json] [--md data/model-inventory.md]
                          [--changes /tmp/model-changes.json]
Prints ADDED/REMOVED/CHANGED lines and a last line:
  model-inventory: <n> models, +<added> -<removed> ~<changed>
"""
import argparse, json, os, sys, urllib.request
from datetime import datetime, timezone, timedelta

def load_source(src):
    if src.startswith("http://") or src.startswith("https://"):
        req = urllib.request.Request(src, headers={"User-Agent": "grok-research-program/model-inventory"})
        with urllib.request.urlopen(req, timeout=60) as r:
            return json.load(r)
    with open(src) as f:
        return json.load(f)

def norm(m):
    p = m.get("pricing") or {}
    return {
        "id": m.get("id"),
        "name": m.get("name"),
        "created": m.get("created"),
        "context_length": m.get("context_length"),
        "prompt": p.get("prompt"),
        "completion": p.get("completion"),
    }

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--source", default="https://openrouter.ai/api/v1/models")
    ap.add_argument("--out", default="data/model-inventory.json")
    ap.add_argument("--md", default="data/model-inventory.md")
    ap.add_argument("--changes", default="")
    a = ap.parse_args()

    raw = load_source(a.source)
    models = sorted((norm(m) for m in raw.get("data", []) if m.get("id")), key=lambda m: m["id"])
    old = []
    if os.path.exists(a.out):
        try:
            old = json.load(open(a.out)).get("models", [])
        except Exception:
            old = []
    first = not old
    oldmap = {m["id"]: m for m in old}
    newmap = {m["id"]: m for m in models}
    added = [] if first else [m for m in models if m["id"] not in oldmap]
    removed = [] if first else [m for m in old if m["id"] not in newmap]
    changed = []
    for m in models:
        o = oldmap.get(m["id"])
        if not o:
            continue
        diffs = {k: [o.get(k), m.get(k)] for k in ("name", "context_length", "prompt", "completion") if o.get(k) != m.get(k)}
        if diffs:
            changed.append({"id": m["id"], "diffs": diffs})

    pt = datetime.now(timezone(timedelta(hours=-8))).strftime("%Y-%m-%d %H:%M PT")
    os.makedirs(os.path.dirname(a.out) or ".", exist_ok=True)
    with open(a.out, "w") as f:
        json.dump({"source": a.source, "fetched": pt, "count": len(models), "models": models}, f, indent=1)
        f.write("\n")

    for m in added: print(f"ADDED {m['id']} ctx={m['context_length']} prompt={m['prompt']} completion={m['completion']}")
    for m in removed: print(f"REMOVED {m['id']}")
    for c in changed:
        print("CHANGED " + c["id"] + " " + " ".join(f"{k}:{v[0]}->{v[1]}" for k, v in c["diffs"].items()))
    summary = f"model-inventory: {len(models)} models, +{len(added)} -{len(removed)} ~{len(changed)}" + (" (first snapshot)" if first else "")

    lines = ["# Model inventory", "", f"Source: {a.source}", f"Fetched: {pt}", "", summary, ""]
    lines += ["## Added", ""] + ([f"- {m['id']} ({m['name']}, ctx {m['context_length']}, prompt {m['prompt']}, completion {m['completion']})" for m in added] or ["- none"]) + [""]
    lines += ["## Removed", ""] + ([f"- {m['id']}" for m in removed] or ["- none"]) + [""]
    lines += ["## Changed under the same id (swap signal)", ""] + ([f"- {c['id']}: " + ", ".join(f"{k} {v[0]} -> {v[1]}" for k, v in c['diffs'].items()) for c in changed] or ["- none"]) + [""]
    with open(a.md, "w") as f:
        f.write("\n".join(lines))

    if a.changes:
        with open(a.changes, "w") as f:
            json.dump({"count": len(models), "first": first, "added": [m["id"] for m in added],
                       "removed": [m["id"] for m in removed], "changed": changed}, f)
    print(summary)

if __name__ == "__main__":
    main()
