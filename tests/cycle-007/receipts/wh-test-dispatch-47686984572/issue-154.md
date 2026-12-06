# C-007-38: The Automations 'Workflow run completed' trigger only matches GitHub Actions runs started by a push event, so it can't chain off this repo's issues/schedule/workflow_run workflows.
- From findings: F-007-R1-34
- Sources: https://docs.grok.com/build/agents-window/cloud-agent/automations
- Test kind: doc-check
- Testable here: yes
- Pass means: sentence found

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
t="$(scripts/fetch-text.sh https://docs.grok.com/build/agents-window/cloud-agent/automations)"
ok=0
if grep -qF -- 'Workflow run completed - When a GitHub Actions workflow run started by a push event finishes' <<<"$t"; then echo 'found: Workflow run completed - When a GitHub Actions wor'; else echo 'MISSING: Workflow run completed - When a GitHub Actions wor'; ok=1; fi
if grep -qF -- 'Runs started by pull_request' <<<"$t"; then echo 'found: Runs started by pull_request'; else echo 'MISSING: Runs started by pull_request'; ok=1; fi
exit $ok
```

