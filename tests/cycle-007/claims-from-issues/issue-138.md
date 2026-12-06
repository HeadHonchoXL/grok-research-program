# C-007-31: Grok Build service accounts, the documented auth for the Automations Terraform/API route, are Enterprise-only.
- From findings: F-007-R1-32
- Sources: https://docs.grok.com/build/agents-window/account/enterprise/service-accounts
- Test kind: doc-check
- Testable here: yes
- Pass means: Enterprise-only sentence found

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
t="$(scripts/fetch-text.sh https://docs.grok.com/build/agents-window/account/enterprise/service-accounts)"
ok=0
if grep -qF -- 'Service accounts are available on the Enterprise plan' <<<"$t"; then echo 'found: Service accounts are available on the Enterprise p'; else echo 'MISSING: Service accounts are available on the Enterprise p'; ok=1; fi
exit $ok
```

