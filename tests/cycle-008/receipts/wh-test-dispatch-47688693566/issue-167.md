# C-008-66: test-dispatch.yml, research-cycle.yml and daily-summary.yml now all use curl --fail-with-body on the Group B/A webhook POST, so a non-2xx response fails the step (#81, #92).
- From findings: F-007-R1-44
- Sources: https://docs.github.com/en/actions
- Test kind: box
- Testable here: yes
- Pass means: each of the three workflow files contains --fail-with-body (expected FAIL until the builder ships Q5; a pass means the fix landed)

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
cd "$(git rev-parse --show-toplevel)"
ok=0
for f in test-dispatch research-cycle daily-summary; do
  if grep -q -- '--fail-with-body' .github/workflows/$f.yml; then echo "found --fail-with-body in $f.yml"; else echo "MISSING --fail-with-body in $f.yml"; ok=1; fi
done
exit $ok
```

