# C-007-37: heartbeat.yml (cron '0,30 * * * *') got scheduled runs for fewer than 75% of its half-hour slots in the clock hours from its first to its last scheduled run, so GitHub drops or merges scheduled runs here.
- From findings: F-007-R1-47, F-007-R2-36
- Sources: https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows
- Test kind: github-live
- Testable here: yes
- Pass means: runs / (2 x clock hours spanned) < 0.75, with at least 2 hours spanned

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
python3 - <<'PY'
import subprocess, json, sys, datetime as d
out = subprocess.run(["gh", "run", "list", "--repo", "HeadHonchoXL/grok-research-program", "--workflow", "heartbeat.yml", "--event", "schedule", "--limit", "500", "--json", "createdAt"], capture_output=True, text=True)
if out.returncode: print("gh failed", out.stderr.strip()); sys.exit(3)
ts = sorted(d.datetime.fromisoformat(r["createdAt"].replace("Z", "+00:00")) for r in json.loads(out.stdout))
if not ts: print("no scheduled runs"); sys.exit(1)
h0 = ts[0].replace(minute=0, second=0, microsecond=0); h1 = ts[-1].replace(minute=0, second=0, microsecond=0)
hours = int((h1 - h0).total_seconds() // 3600) + 1
slots = 2 * hours
for t in ts: print("run", t.isoformat())
print(f"hours_spanned={hours} slots={slots} runs={len(ts)} ratio={len(ts)/slots:.2f}")
sys.exit(0 if hours >= 2 and len(ts) / slots < 0.75 else 1)
PY
```

