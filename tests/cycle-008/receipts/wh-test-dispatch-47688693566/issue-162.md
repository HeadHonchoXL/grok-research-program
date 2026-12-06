# C-008-61: The Grok Build docs contradict each other on who can manage automations through Terraform: the Automations page says to authenticate with a team service account's API key, while the API-keys page says a service-account key has every team permission area except automations.
- From findings: F-008-R1-62, F-008-R1-63
- Sources: https://docs.grok.com/build/agents-window/cloud-agent/automations, https://docs.grok.com/build/agents-window/security/api-keys
- Test kind: doc-check
- Testable here: yes
- Pass means: both sentences found

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
a="$(scripts/fetch-text.sh https://docs.grok.com/build/agents-window/cloud-agent/automations)"
k="$(scripts/fetch-text.sh https://docs.grok.com/build/agents-window/security/api-keys)"
ok=0
if grep -qF -- 'Authenticate it with a team service account' <<<"$a"; then echo 'found: Authenticate it with a team service account'; else echo 'MISSING: Authenticate it with a team service account'; ok=1; fi
if grep -qF -- 'Team permission areas, except automations.' <<<"$k"; then echo 'found: Team permission areas, except automations.'; else echo 'MISSING: Team permission areas, except automations.'; ok=1; fi
exit $ok
```

