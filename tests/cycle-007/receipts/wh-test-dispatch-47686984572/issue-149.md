# C-007-35: GitHub's concurrency docs say a group keeps at most one pending run by default and replaces it, while `queue: max` keeps up to 100, so wake-group-b.yml (C-006-26) must leave `queue` unset.
- From findings: F-007-R1-44, F-007-R1-45, F-007-R2-38
- Sources: https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/control-workflow-concurrency
- Test kind: doc-check
- Testable here: yes
- Pass means: both sentences found

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
t="$(scripts/fetch-text.sh https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/control-workflow-concurrency)"
ok=0
if grep -qF -- 'At most one job or workflow run can be pending in the concurrency group' <<<"$t"; then echo 'found: At most one job or workflow run can be pending in '; else echo 'MISSING: At most one job or workflow run can be pending in '; ok=1; fi
if grep -qF -- 'Up to 100 jobs or workflow runs can be pending in the concurrency group' <<<"$t"; then echo 'found: Up to 100 jobs or workflow runs can be pending in '; else echo 'MISSING: Up to 100 jobs or workflow runs can be pending in '; ok=1; fi
exit $ok
```

