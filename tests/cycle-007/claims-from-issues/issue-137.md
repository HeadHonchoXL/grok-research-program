# C-007-04: Every scheduled run so far of research-cycle, daily-summary, github-status, repo-pulse and build-chain on this repo started at least 10 minutes after its cron slot, over at least 10 runs (C-006-06 with a bigger sample).
- From findings: F-007-R1-10, F-007-R1-15
- Sources: https://github.com/HeadHonchoXL/grok-research-program/actions, https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows
- Test kind: github-live
- Testable here: yes
- Pass means: n>=10 and every delay >= 10 min

```bash test
# runs from the repo root; exit 0 = pass
set -o pipefail
python3 - <<'E'
import json,subprocess,datetime as d,sys
crons={'research-cycle.yml':([0],lambda h:h%6==0),'daily-summary.yml':([0],lambda h:h==15),'github-status.yml':([0],lambda h:True),'repo-pulse.yml':([45],lambda h:True),'build-chain.yml':([15],lambda h:h%3==0)}
n=0;bad=0
for w,(mins,hok) in crons.items():
    runs=json.loads(subprocess.check_output(['gh','run','list','--workflow',w,'--event','schedule','--limit','50','--json','createdAt']))
    for r in runs:
        ts=d.datetime.strptime(r['createdAt'],'%Y-%m-%dT%H:%M:%SZ')
        late=next(b for b in range(0,1500) if (ts-d.timedelta(minutes=b)).minute in mins and hok((ts-d.timedelta(minutes=b)).hour))
        n+=1; bad+= late<10; print(w, r['createdAt'], 'late_min', late)
print('runs',n,'under_10',bad)
sys.exit(0 if n>=10 and bad==0 else 1)
E
```

