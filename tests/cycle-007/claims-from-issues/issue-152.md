# C-007-13: No official page removes group chats: the collaboration page still says to add two to six Bots, and the Grok Bot changelog has no line removing or deprecating group chats.
- From findings: F-007-R1-14
- Sources: https://docs.grok.com/grok-bot/chat-and-collaboration, https://grok.com/product/bot/changelog
- Test kind: doc-check
- Testable here: yes
- Pass means: "add two to six Bots" found; no removal wording in the changelog

```bash test
# runs from the repo root; exit 0 = pass
t="$(scripts/fetch-text.sh https://docs.grok.com/grok-bot/chat-and-collaboration)"
ok=0
if grep -qF -- 'add two to six Bots' <<<"$t"; then echo 'found: add two to six Bots'; else echo 'MISSING: add two to six Bots'; ok=1; fi
t="$(scripts/fetch-text.sh https://grok.com/product/bot/changelog)"
if grep -qiE -- 'group chats? (are|is|will be) (removed|going away|deprecated|retired)|remov(e|ed|ing) group chats?' <<<"$t"; then echo 'UNEXPECTED: group chat removal'; ok=1; else echo 'absent as expected: group chat removal'; fi
exit $ok
```

