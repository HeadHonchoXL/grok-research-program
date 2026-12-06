# C-007-09: GitHub's concurrency doc says the default keeps one pending run per group (a new one cancels and replaces it) and only `queue: max` lets up to 100 wait, so wake-group-b.yml must use the default to coalesce a label burst.
- From findings: F-007-R1-11
- Sources: https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/control-workflow-concurrency
- Test kind: doc-check
- Testable here: yes
- Pass means: both sentences found

```bash test
# runs from the repo root; exit 0 = pass
t="$(scripts/fetch-text.sh https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/control-workflow-concurrency)"
ok=0
if grep -qF -- 'any existing pending job or workflow run in the same group is canceled and replaced' <<<"$t"; then echo 'found: any existing pending job or workflow run in the sa'; else echo 'MISSING: any existing pending job or workflow run in the sa'; ok=1; fi
if grep -qF -- 'up to 100 jobs or workflow runs can wait in the concurrency group' <<<"$t"; then echo 'found: up to 100 jobs or workflow runs can wait in the co'; else echo 'MISSING: up to 100 jobs or workflow runs can wait in the co'; ok=1; fi
exit $ok
```

