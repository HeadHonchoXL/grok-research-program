# C-007-01: The official grok.com post "Cursor is now Grok Build" says command-line and API automations calling `agent` keep working as written after the switch to @Build on December 7 (re-test of C-006-12 with the right source).
- From findings: F-007-R1-01, F-007-R2-01
- Sources: https://grok.com/news/cursor-is-now-grok-build
- Test kind: doc-check
- Testable here: yes
- Pass means: both sentences found on the post

```bash test
# runs from the repo root; exit 0 = pass
t="$(scripts/fetch-text.sh https://grok.com/news/cursor-is-now-grok-build)"
ok=0
if grep -qF -- 'switch to @Build starting December 7.' <<<"$t"; then echo 'found: switch to @Build starting December 7.'; else echo 'MISSING: switch to @Build starting December 7.'; ok=1; fi
if grep -qF -- 'Command-line and API automations calling agent will keep working as written.' <<<"$t"; then echo 'found: Command-line and API automations calling agent wil'; else echo 'MISSING: Command-line and API automations calling agent wil'; ok=1; fi
exit $ok
```

