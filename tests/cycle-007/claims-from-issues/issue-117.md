# C-006-06: GitHub cron schedules on this repo start late: every scheduled research-cycle run so far started at least 10 minutes after its 0 */6 UTC slot.
- From findings: F-006-R1-07, F-006-R2-01, F-006-R2-02
- Sources: https://github.com/HeadHonchoXL/grok-research-program/actions/workflows/research-cycle.yml
- Test kind: box
- Testable here: yes
- Pass means: gh lists at least one scheduled research-cycle run and each started 10+ minutes after the slot (needs a gh login or GH_TOKEN)

```bash test
# runs from the repo root; exit 0 = pass
runs="$(gh run list --repo HeadHonchoXL/grok-research-program --workflow research-cycle.yml --event schedule --limit 50 --json createdAt -q '.[].createdAt')" || { echo "gh failed"; exit 3; }
[ -n "$runs" ] || { echo "no scheduled runs yet"; exit 1; }
python3 - "$runs" <<'PY'
import sys, datetime as d
bad = 0
for l in sys.argv[1].split():
    t = d.datetime.fromisoformat(l.replace("Z", "+00:00"))
    late = (t.hour % 6) * 60 + t.minute
    print(f"{l} late_by={late} min")
    bad += late < 10
sys.exit(1 if bad else 0)
PY
```

