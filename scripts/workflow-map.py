#!/usr/bin/env python3
"""workflow-map: read every .github/workflows/*.yml (strict loader, same as workflow-dup-keys.py)
and write data/workflow-map.md: one row per workflow with its triggers, schedules,
the secrets/webhooks it POSTs to, and the workflows it dispatches or calls.
Usage: python3 scripts/workflow-map.py [repo_root] [out_file]"""
import glob, os, re, sys, datetime
import yaml

class StrictLoader(yaml.SafeLoader):
    pass

def construct_mapping(loader, node, deep=False):
    seen = set()
    for key_node, _ in node.value:
        key = loader.construct_object(key_node, deep=deep)
        if key in seen:
            raise yaml.YAMLError(f"duplicate key {key!r} at line {key_node.start_mark.line + 1}")
        seen.add(key)
    return yaml.SafeLoader.construct_mapping(loader, node, deep)

StrictLoader.add_constructor(yaml.resolver.BaseResolver.DEFAULT_MAPPING_TAG, construct_mapping)

root = sys.argv[1] if len(sys.argv) > 1 else "."
out = sys.argv[2] if len(sys.argv) > 2 else os.path.join(root, "data/workflow-map.md")
files = sorted(glob.glob(os.path.join(root, ".github/workflows/*.yml")) + glob.glob(os.path.join(root, ".github/workflows/*.yaml")))

rows = []
edges = []
for f in files:
    name = os.path.basename(f)
    text = open(f).read()
    try:
        doc = yaml.load(text, Loader=StrictLoader) or {}
    except yaml.YAMLError as e:
        rows.append((name, "PARSE ERROR: " + str(e).splitlines()[0], "", "", "", ""))
        continue
    on = doc.get("on", doc.get(True, {}))  # YAML 1.1 reads bare 'on' as True
    if isinstance(on, str):
        on = {on: None}
    elif isinstance(on, list):
        on = {k: None for k in on}
    triggers, schedules = [], []
    for k, v in (on or {}).items():
        if k == "schedule":
            schedules += [s.get("cron", "") for s in (v or [])]
            triggers.append("schedule")
        elif isinstance(v, dict) and v.get("types"):
            triggers.append(f"{k}({','.join(v['types'])})")
        elif isinstance(v, dict) and v.get("workflows"):
            triggers.append(f"{k}({','.join(v['workflows'])})")
        elif isinstance(v, dict) and v.get("paths"):
            triggers.append(f"{k}[{len(v['paths'])} paths]")
        else:
            triggers.append(str(k))
    # drop comment lines, then pull in the text of any repo scripts the workflow runs
    code = "\n".join(l for l in text.splitlines() if not l.lstrip().startswith("#"))
    script_text = ""
    script_dispatch = []
    for m in re.finditer(r"(?:bash|python3|sh)\s+(scripts/[\w.-]+)([^\n]*)", code):
        sp = os.path.join(root, m.group(1))
        if os.path.exists(sp):
            script_text += "\n" + "\n".join(l for l in open(sp).read().splitlines() if not l.lstrip().startswith("#"))
        if os.path.exists(sp) and re.search(r"gh workflow run", open(sp).read()):
            script_dispatch += [y for y in re.findall(r"([\w-]+\.ya?ml)", "\n".join(l for l in open(sp).read().splitlines() if not l.lstrip().startswith("#")))]
            script_dispatch += re.findall(r"([\w.-]+\.ya?ml)", m.group(2))
    listens = []
    wr = (on or {}).get("workflow_run") if isinstance(on, dict) else None
    if isinstance(wr, dict):
        listens = wr.get("workflows") or []
    for l in listens:
        edges.append((str(l), "workflow_run ->", name))
    text_all = code + script_text
    secrets = sorted(set(re.findall(r"secrets\.([A-Z0-9_]+)", code)) - {"GITHUB_TOKEN"})
    posts = sorted(s for s in secrets if s.endswith("_URL"))
    dispatches = sorted(set(re.findall(r"gh workflow run\s+[\x27\x22]?([\w.-]+\.ya?ml)", text_all)) | set(script_dispatch))
    calls = sorted(set(os.path.basename(u) for u in re.findall(r"uses:\s*\./\.github/workflows/([\w.-]+\.ya?ml)", code)))
    for d in dispatches:
        edges.append((name, "dispatch", d))
    for c in calls:
        edges.append((name, "workflow_call", c))
    for p in posts:
        edges.append((name, "POST", p))
    rows.append((name, ", ".join(triggers), "<br>".join(f"`{s}`" for s in schedules), ", ".join(posts), ", ".join(dispatches + [f"{c} (call)" for c in calls]), ", ".join(s for s in secrets if s not in posts)))

now = datetime.datetime.now(datetime.timezone.utc).astimezone(datetime.timezone(datetime.timedelta(hours=-8))).strftime("%Y-%m-%d %H:%M PT")
lines = [
    "# Workflow trigger map",
    "",
    f"Generated: {now} by scripts/workflow-map.py ({len(files)} workflows)",
    "",
    "| Workflow | Triggers | Schedules | POSTs to (secret URL) | Dispatches / calls | Other secrets |",
    "|---|---|---|---|---|---|",
]
for r in rows:
    lines.append("| " + " | ".join([f"`{r[0]}`"] + [c or "-" for c in r[1:]]) + " |")
lines += ["", "## Edges", "", "| From | How | To |", "|---|---|---|"]
for a, how, b in edges:
    lines.append(f"| `{a}` | {how} | `{b}` |")
lines += ["", f"Totals: {len(files)} workflows, {sum(1 for e in edges if e[1]=='dispatch')} dispatch edges, {sum(1 for e in edges if e[1]=='workflow_call')} workflow_call edges, {sum(1 for e in edges if e[1]=='POST')} webhook POST edges", ""]
os.makedirs(os.path.dirname(out) or ".", exist_ok=True)
open(out, "w").write("\n".join(lines))
print("\n".join(lines))
summary = os.environ.get("GITHUB_STEP_SUMMARY")
if summary:
    open(summary, "a").write("\n".join(lines) + "\n")
