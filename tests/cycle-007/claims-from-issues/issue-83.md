# C-005-01: The three workflows named in C-001-04 (test-dispatch, research-cycle, daily-summary) pass actionlint, parse as YAML, and every script and run.sh passes bash -n; this rescopes C-001-04 after validate.sh started linting newer workflows.
- From findings: F-005-R1-14
- Sources: https://github.com/rhysd/actionlint
- Test kind: box
- Testable here: yes
- Pass means: actionlint exits 0 on exactly those three files, python yaml loads them, and bash -n passes on scripts/*.sh and tests/cycle-*/run.sh

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
export PATH="$HOME/.local/bin:$HOME/go/bin:$PATH"
AL="$(command -v actionlint || true)"
if [ -z "$AL" ]; then bash <(curl -sSL https://raw.githubusercontent.com/rhysd/actionlint/main/scripts/download-actionlint.bash) >/dev/null && AL=./actionlint; fi
rc=0
W=".github/workflows/test-dispatch.yml .github/workflows/research-cycle.yml .github/workflows/daily-summary.yml"
"$AL" -no-color $W && echo "actionlint: 0 problems on the 3 named workflows" || rc=1
python3 -c '
import sys, yaml
for p in sys.argv[1:]:
    d = yaml.safe_load(open(p)); print(p, "OK jobs=" + ",".join(d["jobs"]))
' $W || rc=1
for s in scripts/*.sh tests/cycle-*/run.sh; do bash -n "$s" && echo "$s OK" || rc=1; done
exit $rc
```

