# C-008-60: Re-test of C-007-33/#142 with its regex bug fixed: the grok.com post "Cursor is now Grok Build" says command-line and API automations calling agent will keep working as written, and none of the three Build docs pages (cloud-agent, automations, GitHub integration) has "keep working" within 120 characters of automation/CLI/API.
- From findings: F-008-R1-60, F-008-R1-61, F-008-R2-60
- Sources: https://grok.com/news/cursor-is-now-grok-build, https://docs.grok.com/build/agents-window/cloud-agent, https://docs.grok.com/build/agents-window/cloud-agent/automations, https://docs.grok.com/build/agents-window/integrations/github
- Test kind: doc-check
- Testable here: yes
- Pass means: post sentence found; zero matches of the corrected {0,120} regex on the three docs pages

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
post="$(scripts/fetch-text.sh https://grok.com/news/cursor-is-now-grok-build)"
ok=0
if grep -qF -- 'Command-line and API automations calling agent will keep working as written' <<<"$post"; then echo 'found: Command-line and API automations calling agent will keep wor'; else echo 'MISSING: Command-line and API automations calling agent will keep wor'; ok=1; fi
for u in https://docs.grok.com/build/agents-window/cloud-agent https://docs.grok.com/build/agents-window/cloud-agent/automations https://docs.grok.com/build/agents-window/integrations/github; do
  t="$(scripts/fetch-text.sh "$u")"
  # fixed regex: braces, not the "(0, 120)" typo that made #142's loop unable to fail
  if grep -qiE '(automation|CLI|API)[^.]{0,120}keep working|keep working[^.]{0,120}(automation|CLI|API)' <<<"$t"; then echo "PRESENT on $u (docs now carry the sentence)"; ok=1; else echo "absent (good): $u"; fi
done
exit $ok
```

