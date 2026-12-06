# C-007-41: A Grok Build Automation can be started by a POST to https://api2.cursor.sh/automations/webhook/<id> with a Bearer key, and a string `context` field in the JSON body reaches the agent.
- From findings: F-007-R1-33
- Sources: https://docs.grok.com/build/agents-window/cloud-agent/automations
- Test kind: doc-check
- Testable here: yes
- Pass means: endpoint and context sentence found

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
t="$(scripts/fetch-text.sh https://docs.grok.com/build/agents-window/cloud-agent/automations)"
ok=0
if grep -qF -- 'https://api2.cursor.sh/automations/webhook/YOUR_AUTOMATION_ID' <<<"$t"; then echo 'found: https://api2.cursor.sh/automations/webhook/YOUR_AU'; else echo 'MISSING: https://api2.cursor.sh/automations/webhook/YOUR_AU'; ok=1; fi
if grep -qF -- 'object with a string context field' <<<"$t"; then echo 'found: object with a string context field'; else echo 'MISSING: object with a string context field'; ok=1; fi
exit $ok
```

