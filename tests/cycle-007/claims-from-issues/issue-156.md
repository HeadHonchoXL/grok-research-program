# C-007-40: The official templates guide says template creation 'read through' a Bot's routines but has no sentence saying routines are copied or included in the template.
- From findings: F-007-R1-42
- Sources: https://grok.com/guides/bot/templates-for-grok-bot
- Test kind: doc-check
- Testable here: yes
- Pass means: 'read through' sentence found and no 'routines are copied/included' wording

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
t="$(scripts/fetch-text.sh https://grok.com/guides/bot/templates-for-grok-bot)"
ok=0
if grep -qF -- 'it read through memories, skills, routines and plugins' <<<"$t"; then echo 'found: it read through memories, skills, routines and plu'; else echo 'MISSING: it read through memories, skills, routines and plu'; ok=1; fi
if grep -qiE -- 'routines (are|were) (copied|included|carried)' <<<"$t"; then echo 'UNEXPECTED: routines (are|were) (copied|included|carried)'; ok=1; else echo 'absent (good): routines (are|were) (copied|included|carried)'; fi
if grep -qiE -- 'includes? (the |its )?routines' <<<"$t"; then echo 'UNEXPECTED: includes? (the |its )?routines'; ok=1; else echo 'absent (good): includes? (the |its )?routines'; fi
exit $ok
```

