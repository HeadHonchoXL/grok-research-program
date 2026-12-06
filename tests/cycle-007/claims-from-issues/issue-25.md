# C-002-06: research-cycle.yml POSTs to the Group A routine webhook, and its latest scheduled run succeeded (so Group A wakes on cycle events, not only on its own timer).
- From findings: F-002-R1-03
- Sources: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47650930460
- Test kind: github-live
- Testable here: yes
- Pass means: the workflow has the webhook step and the latest research-cycle run concluded success

```bash test
# runs from the repo root; exit 0 = pass
grep -q 'Wake Grok Bot research group (webhook)' .github/workflows/research-cycle.yml || { echo "no webhook step"; exit 1; }
c="$(gh run list -R HeadHonchoXL/grok-research-program --workflow research-cycle.yml --limit 1 --json conclusion,createdAt,databaseId -q '.[0] | "\(.conclusion) \(.databaseId) \(.createdAt)"')"
echo "latest research-cycle run: $c"; [ "${c%% *}" = success ]
```

