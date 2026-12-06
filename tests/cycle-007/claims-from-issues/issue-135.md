# C-007-03: The Grok Bot routine-triggers page still lists no issue-labeled event for GitHub (its row ends at 'an issue is assigned; or CI passes or fails') and says busy-time scheduled runs can start late.
- From findings: F-007-R1-05
- Sources: https://docs.grok.com/grok-bot/routine-triggers
- Test kind: doc-check
- Testable here: yes
- Pass means: GitHub row and late-start sentence found, no label event

```bash test
# runs from the repo root; exit 0 = pass
t="$(scripts/fetch-text.sh https://docs.grok.com/grok-bot/routine-triggers)"
ok=0
if grep -qF -- 'an issue is assigned; or CI passes or fails' <<<"$t"; then echo 'found: an issue is assigned; or CI passes or fails'; else echo 'MISSING: an issue is assigned; or CI passes or fails'; ok=1; fi
if grep -qF -- 'a scheduled run waits and tries again, so it can start a little late.' <<<"$t"; then echo 'found: a scheduled run waits and tries again, so it can s'; else echo 'MISSING: a scheduled run waits and tries again, so it can s'; ok=1; fi
if grep -qiE -- 'issue is labeled' <<<"$t"; then echo 'UNEXPECTED: issue is labeled'; ok=1; else echo 'absent as expected: issue is labeled'; fi
if grep -qiE -- 'label is added' <<<"$t"; then echo 'UNEXPECTED: label is added'; ok=1; else echo 'absent as expected: label is added'; fi
exit $ok
```

