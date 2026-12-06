# C-007-36: Every scheduled run so far of this repo's fixed-slot cron workflows (research-cycle, daily-summary, hn-frontpage, repo-pulse, github-status) started at least 10 minutes after its cron slot (n >= 10).
- From findings: F-007-R1-47, F-007-R2-36, F-007-R2-37
- Sources: https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows
- Test kind: github-live
- Testable here: yes
- Pass means: at least 10 scheduled runs found and every one is >= 10 min late

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
python3 - <<'PY'
import subprocess, json, sys, datetime as d
slots = {"research-cycle.yml": (360, 0), "daily-summary.yml": (1440, 900), "hn-frontpage.yml": (60, 15), "repo-pulse.yml": (60, 45), "github-status.yml": (60, 0)}
n = bad = 0
for wf, (period, off) in slots.items():
    out = subprocess.run(["gh", "run", "list", "--repo", "HeadHonchoXL/grok-research-program", "--workflow", wf, "--event", "schedule", "--limit", "200", "--json", "createdAt"], capture_output=True, text=True)
    if out.returncode: print("gh failed", wf, out.stderr.strip()); sys.exit(3)
    for r in json.loads(out.stdout):
        t = d.datetime.fromisoformat(r["createdAt"].replace("Z", "+00:00"))
        late = (t.hour * 60 + t.minute - off) % period
        print(f"{wf} {r['createdAt']} late_by={late} min"); n += 1; bad += late < 10
print(f"runs={n} under_10_min={bad}")
sys.exit(0 if n >= 10 and bad == 0 else 1)
PY
```

