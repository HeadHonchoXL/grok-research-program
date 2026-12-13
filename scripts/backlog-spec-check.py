#!/usr/bin/env python3
"""backlog-spec-check: find unchecked backlog items with blanks the builder would have to guess at.

Built from the HN look-at "Local LLM Development is here?" (issue #179): a cheaper model writes code as well as a
frontier one but is worse at "filling in the blanks" of underspecified requirements. So: make every backlog item
spell out what to touch and how to prove it, and flag the ones that don't.

Each unchecked "- [ ] **slug** — text" item is checked for:
  proof : a "Prove it" / "Proof:" clause (how the builder shows it ran)
  files : at least one repo path (scripts/, tests/, .github/workflows/, data/, build/) or a *.sh/*.py/*.yml name
An item missing either is BLANK. Look-at items (from issue #N) report their issue number.

Usage: backlog-spec-check.py [BACKLOG.md] [--md OUT.md] [--issues OUT.txt]
  prints one line per item: "SPEC <slug>" or "BLANK <slug> missing=proof,files [issue=#N]", then a summary line
  --md      writes a markdown report
  --issues  writes the issue numbers of BLANK look-at items, one per line
Exit 0 always (it is a report, not a gate).
"""
import re, sys, datetime

args = sys.argv[1:]
md_out = issues_out = None
if "--md" in args:
    i = args.index("--md"); md_out = args[i + 1]; del args[i:i + 2]
if "--issues" in args:
    i = args.index("--issues"); issues_out = args[i + 1]; del args[i:i + 2]
path = args[0] if args else "build/BACKLOG.md"

item_re = re.compile(r"^- \[ \] \*\*([^*]+)\*\*\s*(.*)$")
proof_re = re.compile(r"\bprove it\b|\bproof:|\bprove (it|this) with\b", re.I)
file_re = re.compile(r"(scripts|tests|\.github/workflows|data|build)/[\w./-]+|\b[\w-]+\.(sh|py|ya?ml|json|md)\b")
issue_re = re.compile(r"\(from issue #(\d+)")

rows = []
for line in open(path, encoding="utf-8"):
    m = item_re.match(line.rstrip("\n"))
    if not m:
        continue
    slug, text = m.group(1).strip(), m.group(2)
    missing = []
    if not proof_re.search(text):
        missing.append("proof")
    # strip URLs so a link path never counts as a repo file
    if not file_re.search(re.sub(r"https?://\S+", "", text)):
        missing.append("files")
    im = issue_re.search(text)
    rows.append((slug, missing, im.group(1) if im else None))

blank = [r for r in rows if r[1]]
for slug, missing, issue in rows:
    if missing:
        print(f"BLANK {slug} missing={','.join(missing)}" + (f" issue=#{issue}" if issue else ""))
    else:
        print(f"SPEC {slug}")
print(f"backlog-spec: {len(rows)} unchecked, {len(rows) - len(blank)} spelled out, {len(blank)} with blanks")

if md_out:
    now = datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=-8))).strftime("%Y-%m-%d %H:%M PT")
    with open(md_out, "w", encoding="utf-8") as f:
        f.write("# Backlog spec check\n\n")
        f.write(f"Updated {now}. {len(rows)} unchecked items, {len(rows) - len(blank)} spelled out, {len(blank)} with blanks.\n\n")
        f.write("An item has blanks when it names no repo file to touch (files) or no \"Prove it with ...\" step (proof). ")
        f.write("Fill those in before building, so the builder never guesses (see build/receipts/2026-12-13-look-at-local-llm-development.md).\n\n")
        f.write("| item | missing | issue |\n|---|---|---|\n")
        for slug, missing, issue in blank:
            f.write(f"| {slug} | {', '.join(missing)} | {'#' + issue if issue else ''} |\n")
if issues_out:
    with open(issues_out, "w", encoding="utf-8") as f:
        for slug, missing, issue in blank:
            if issue:
                f.write(issue + "\n")
