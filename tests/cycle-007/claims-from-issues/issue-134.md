# C-007-02: The Grok Build API can only read automations and change their model; creating one needs the Automations dashboard, so there is no API route to create the C-006-10 label automation.
- From findings: F-007-R1-03
- Sources: https://docs.grok.com/build/agents-window/cloud-agent/api/endpoints
- Test kind: doc-check
- Testable here: yes
- Pass means: both sentences found

```bash test
# runs from the repo root; exit 0 = pass
t="$(scripts/fetch-text.sh https://docs.grok.com/build/agents-window/cloud-agent/api/endpoints)"
ok=0
if grep -qF -- 'These endpoints read the automations your API key can see and change an automation'\''s model.' <<<"$t"; then echo 'found: These endpoints read the automations your API key '; else echo 'MISSING: These endpoints read the automations your API key '; ok=1; fi
if grep -qF -- 'Create, edit, and delete automations in the Automations dashboard' <<<"$t"; then echo 'found: Create, edit, and delete automations in the Automa'; else echo 'MISSING: Create, edit, and delete automations in the Automa'; ok=1; fi
exit $ok
```

