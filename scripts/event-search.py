#!/usr/bin/env python3
"""Raw event search for the build loop (FTS5 + SQL; sibling of scripts/event-log.py) ("the bitter lesson for agent memory").

No summaries, no extraction: every event the repo produces is appended verbatim
to data/event-search.jsonl (one JSON object per line, keyed so nothing is added twice),
and agents answer questions by running FTS5 search or SQL over it.

  python3 scripts/event-search.py ingest            # append new commits, receipts, log lines, issues, comments, runs
  python3 scripts/event-search.py query "seen again" [limit]   # FTS5 search, ranked
  python3 scripts/event-search.py sql "SELECT kind, count(*) FROM events GROUP BY kind"
  python3 scripts/event-search.py stats

Schema (built in memory from the JSONL each query):
  events(key, kind, ts, actor, ref, title, body)   + events_fts(title, body)
"""
import json, os, sqlite3, subprocess, sys, glob

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LOG = os.environ.get("EVENT_LOG", os.path.join(ROOT, "data", "event-search.jsonl"))
REPO = os.environ.get("GITHUB_REPOSITORY", "HeadHonchoXL/grok-research-program")


def sh(*args):
    r = subprocess.run(args, cwd=ROOT, capture_output=True, text=True)
    if r.returncode != 0:
        print("warn: %s failed: %s" % (" ".join(args[:3]), r.stderr.strip()[:300]), file=sys.stderr)
        return ""
    return r.stdout


def load():
    rows = []
    if os.path.exists(LOG):
        with open(LOG) as f:
            for line in f:
                line = line.strip()
                if line:
                    rows.append(json.loads(line))
    return rows


def ev(key, kind, ts, actor, ref, title, body):
    return {"key": key, "kind": kind, "ts": ts or "", "actor": actor or "", "ref": ref or "",
            "title": title or "", "body": body or ""}


def collect():
    out = []
    # commits on the current branch, full message
    raw = sh("git", "log", "--format=%H%x1f%cI%x1f%an%x1f%s%x1f%b%x1e")
    for rec in raw.split("\x1e"):
        rec = rec.strip("\n")
        if not rec:
            continue
        p = rec.split("\x1f")
        if len(p) < 5:
            continue
        out.append(ev("commit:" + p[0], "commit", p[1], p[2], "https://github.com/%s/commit/%s" % (REPO, p[0]), p[3], p[4]))
    # receipts, verbatim
    for path in sorted(glob.glob(os.path.join(ROOT, "build", "receipts", "*.md"))):
        name = os.path.basename(path)
        with open(path) as f:
            body = f.read()
        ts = sh("git", "log", "-1", "--format=%cI", "--", os.path.relpath(path, ROOT)).strip()
        out.append(ev("receipt:" + name, "receipt", ts, "", "build/receipts/" + name, name[:-3], body))
    # append-only data logs, one event per line
    for path in sorted(glob.glob(os.path.join(ROOT, "data", "*.log"))):
        name = os.path.basename(path)
        with open(path) as f:
            for i, line in enumerate(f, 1):
                line = line.rstrip("\n")
                if line.strip():
                    out.append(ev("log:%s:%d:%s" % (name, i, line[:80]), "log:" + name, line[:25], "", "data/" + name, name, line))
    # issues + comments
    issues = sh("gh", "api", "--paginate", "repos/%s/issues?state=all&per_page=100" % REPO)
    for chunk in _json_chunks(issues):
        for it in chunk:
            kind = "pr" if it.get("pull_request") else "issue"
            labels = ",".join(l["name"] for l in it.get("labels", []))
            out.append(ev("%s:%d" % (kind, it["number"]), kind, it["created_at"], it["user"]["login"], it["html_url"],
                          "#%d %s [%s] {%s}" % (it["number"], it["title"], it["state"], labels), it.get("body") or ""))
    comments = sh("gh", "api", "--paginate", "repos/%s/issues/comments?per_page=100" % REPO)
    for chunk in _json_chunks(comments):
        for c in chunk:
            num = c["issue_url"].rsplit("/", 1)[-1]
            out.append(ev("comment:%d" % c["id"], "comment", c["created_at"], c["user"]["login"], c["html_url"],
                          "comment on #%s" % num, c.get("body") or ""))
    # workflow runs
    runs = sh("gh", "run", "list", "-R", REPO, "--limit", "200", "--json",
              "databaseId,workflowName,event,status,conclusion,createdAt,headSha,displayTitle,url")
    for r in (json.loads(runs) if runs.strip() else []):
        if r.get("status") != "completed":
            continue
        out.append(ev("run:%d" % r["databaseId"], "run", r["createdAt"], r["event"], r["url"],
                      "%s %s" % (r["workflowName"], r["conclusion"]),
                      "%s | event=%s sha=%s" % (r["displayTitle"], r["event"], r["headSha"][:7])))
    return out


def _json_chunks(text):
    # gh --paginate concatenates JSON arrays: "[...][...]"
    text = text.strip()
    dec = json.JSONDecoder()
    i = 0
    while i < len(text):
        obj, j = dec.raw_decode(text, i)
        yield obj
        i = j
        while i < len(text) and text[i] in " \n\r\t":
            i += 1


def ingest():
    seen = {r["key"] for r in load()}
    new = [e for e in collect() if e["key"] not in seen]
    new.sort(key=lambda e: e["ts"])
    os.makedirs(os.path.dirname(LOG), exist_ok=True)
    with open(LOG, "a") as f:
        for e in new:
            f.write(json.dumps(e, ensure_ascii=False) + "\n")
    print("event-log: appended %d new events (total %d) -> %s" % (len(new), len(seen) + len(new), os.path.relpath(LOG, ROOT)))
    kinds = {}
    for e in new:
        kinds[e["kind"]] = kinds.get(e["kind"], 0) + 1
    for k in sorted(kinds):
        print("  %s: %d" % (k, kinds[k]))


def db():
    con = sqlite3.connect(":memory:")
    con.execute("CREATE TABLE events(key TEXT PRIMARY KEY, kind TEXT, ts TEXT, actor TEXT, ref TEXT, title TEXT, body TEXT)")
    con.execute("CREATE VIRTUAL TABLE events_fts USING fts5(title, body, content='events', content_rowid='rowid')")
    for r in load():
        con.execute("INSERT OR IGNORE INTO events VALUES(?,?,?,?,?,?,?)",
                    (r["key"], r["kind"], r["ts"], r["actor"], r["ref"], r["title"], r["body"]))
    con.execute("INSERT INTO events_fts(rowid, title, body) SELECT rowid, title, body FROM events")
    return con


def query(q, limit=10):
    con = db()
    rows = con.execute(
        "SELECT e.ts, e.kind, e.ref, e.title, snippet(events_fts, 1, '[', ']', ' … ', 24) "
        "FROM events_fts JOIN events e ON e.rowid = events_fts.rowid "
        "WHERE events_fts MATCH ? ORDER BY rank LIMIT ?", (q, int(limit))).fetchall()
    print("query %r: %d hits" % (q, len(rows)))
    for ts, kind, ref, title, snip in rows:
        print("- %s %s %s\n  %s\n  %s" % (ts, kind, title, ref, snip.replace("\n", " ")))


def sql(stmt):
    con = db()
    cur = con.execute(stmt)
    cols = [d[0] for d in cur.description or []]
    print(" | ".join(cols))
    for row in cur.fetchall():
        print(" | ".join(str(x) for x in row))


if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else "stats"
    if cmd == "ingest":
        ingest()
    elif cmd == "query":
        query(sys.argv[2], sys.argv[3] if len(sys.argv) > 3 else 10)
    elif cmd == "sql":
        sql(sys.argv[2])
    else:
        sql("SELECT kind, count(*) AS n, min(ts) AS first, max(ts) AS last FROM events GROUP BY kind ORDER BY n DESC")
