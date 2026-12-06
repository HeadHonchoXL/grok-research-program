# C-001-04: The program's three workflows (test-dispatch, research-cycle, daily-summary) pass actionlint and parse as YAML, and every script passes bash -n.
- From findings: program build
- Sources: https://github.com/rhysd/actionlint
- Test kind: box
- Testable here: yes
- Pass means: scripts/validate.sh exits 0

```bash test
# runs from the repo root; exit 0 = pass
bash scripts/validate.sh
```

