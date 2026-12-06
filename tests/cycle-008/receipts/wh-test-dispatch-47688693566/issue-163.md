# C-008-62: The API-keys page lets a team key carry an automations permission and lists no automations permission for a personal key, so a non-Enterprise Terraform apply needs a team-admin key or a personal key with scope "user".
- From findings: F-008-R1-64, F-008-R1-65
- Sources: https://docs.grok.com/build/agents-window/security/api-keys
- Test kind: doc-check
- Testable here: yes
- Pass means: team permission list with automations found; personal list found with no automations word

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
k="$(scripts/fetch-text.sh https://docs.grok.com/build/agents-window/security/api-keys)"
ok=0
if grep -qF -- 'security findings, automations, Cloud Agents, and Grok Bot.' <<<"$k"; then echo 'found: security findings, automations, Cloud Agents, and Grok Bot.'; else echo 'MISSING: security findings, automations, Cloud Agents, and Grok Bot.'; ok=1; fi
if grep -qF -- 'Run agents. Sign in to the Cursor CLI and SDK.' <<<"$k"; then echo 'found: Run agents. Sign in to the Cursor CLI and SDK.'; else echo 'MISSING: Run agents. Sign in to the Cursor CLI and SDK.'; ok=1; fi
if grep -qF -- 'Personal Run agents. Sign in to the Cursor CLI and SDK. Team' <<<"$k"; then echo 'found: personal row has no automations'; else echo 'MISSING: personal row boundary'; ok=1; fi
exit $ok
```

