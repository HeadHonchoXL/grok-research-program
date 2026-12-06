# C-007-30: Grok Build's Automations page says an automation can be saved through the API or the Terraform provider (cursor_platform_workflow), not only in the editor.
- From findings: F-007-R1-31
- Sources: https://docs.grok.com/build/agents-window/cloud-agent/automations
- Test kind: doc-check
- Testable here: yes
- Pass means: both sentences found on the page

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
t="$(scripts/fetch-text.sh https://docs.grok.com/build/agents-window/cloud-agent/automations)"
ok=0
if grep -qF -- 'whether from the automation editor or through the API or Terraform provider' <<<"$t"; then echo 'found: whether from the automation editor or through the '; else echo 'MISSING: whether from the automation editor or through the '; ok=1; fi
if grep -qF -- 'manages automations as cursor_platform_workflow resources' <<<"$t"; then echo 'found: manages automations as cursor_platform_workflow re'; else echo 'MISSING: manages automations as cursor_platform_workflow re'; ok=1; fi
exit $ok
```

