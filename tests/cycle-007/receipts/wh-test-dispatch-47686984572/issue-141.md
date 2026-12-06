# C-007-06: The receipts-wake-group-a run that woke this cycle (47685591177) got HTTP 200 from the Group A webhook but failed in its log step with a 'cannot lock ref' push race, so a red run there does not mean Group A was not woken.
- From findings: F-007-R1-16
- Sources: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685591177
- Test kind: github-live
- Testable here: yes
- Pass means: failed log shows http=200 for f47134c and cannot lock ref

```bash test
# runs from the repo root; exit 0 = pass
log="$(gh run view 47685591177 --repo HeadHonchoXL/grok-research-program --log-failed 2>&1)"
ok=0
grep -q "sha=f47134c .*http=200" <<<"$log" && echo "found: http=200 for f47134c" || { echo "MISSING: http=200"; ok=1; }
grep -q "cannot lock ref" <<<"$log" && echo "found: cannot lock ref" || { echo "MISSING: cannot lock ref"; ok=1; }
exit $ok
```

