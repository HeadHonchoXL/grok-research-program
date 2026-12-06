# C-008-68: A wake-group-b.yml workflow exists, triggers on workflow_run, and does not set queue: max (the default concurrency group coalesces a burst into at most two runs) (#130, #63, #91).
- From findings: F-007-R1-44
- Sources: https://docs.github.com/en/actions
- Test kind: box
- Testable here: yes
- Pass means: file exists with workflow_run and no 'queue: max' (expected FAIL until built)

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
cd "$(git rev-parse --show-toplevel)"
f=.github/workflows/wake-group-b.yml
[ -f "$f" ] || { echo "MISSING $f"; exit 1; }
grep -q 'workflow_run' "$f" || { echo 'no workflow_run trigger'; exit 1; }
grep -q 'queue: max' "$f" && { echo 'queue: max is set'; exit 1; }
echo 'wake-group-b.yml ok'; exit 0
```

