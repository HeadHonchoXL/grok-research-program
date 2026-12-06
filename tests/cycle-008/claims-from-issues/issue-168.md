# C-008-67: build-ci.yml's 'Run checks' step sets GH_TOKEN, so gh-based claims no longer fail on every Actions push (#103).
- From findings: F-007-R1-36
- Sources: https://docs.github.com/en/actions
- Test kind: box
- Testable here: yes
- Pass means: 'Run checks' step env contains GH_TOKEN

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
cd "$(git rev-parse --show-toplevel)"
python3 - <<'PY'
import re,sys
t=open('.github/workflows/build-ci.yml').read()
m=re.search(r'- name: Run checks\n(.*?)(?=\n      - name:|\Z)',t,re.S)
if not m: print('step Run checks not found'); sys.exit(2)
print('found step; GH_TOKEN present' if 'GH_TOKEN' in m.group(1) else 'GH_TOKEN MISSING in Run checks'); sys.exit(0 if 'GH_TOKEN' in m.group(1) else 1)
PY
```

