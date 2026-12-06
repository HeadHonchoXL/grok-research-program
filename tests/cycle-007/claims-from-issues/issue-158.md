# C-007-42: Community technique: putting a burst of runs in one plain GitHub concurrency group lets only the first and last run (runners.io measured 5 pushes: runs 1 and 5 ran), which is what wake-group-b.yml relies on.
- From findings: F-007-R2-38
- Sources: https://www.runners.io/blog/github-actions-concurrency
- Test kind: doc-check
- Testable here: yes
- Pass means: measurement sentences found

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
t="$(scripts/fetch-text.sh https://www.runners.io/blog/github-actions-concurrency)"
ok=0
if grep -qF -- 'only runs 1 and 5 ran' <<<"$t"; then echo 'found: only runs 1 and 5 ran'; else echo 'MISSING: only runs 1 and 5 ran'; ok=1; fi
if grep -qF -- 'queue: max ran all five, in order' <<<"$t"; then echo 'found: queue: max ran all five, in order'; else echo 'MISSING: queue: max ran all five, in order'; ok=1; fi
exit $ok
```

