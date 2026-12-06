# C-007-34: No Grok Bot release note removes group chats, and the chat docs still say a group chat takes two to six Bots.
- From findings: F-007-R1-39, F-007-R1-41
- Sources: https://grok.com/product/bot/changelog, https://docs.grok.com/grok-bot/chat-and-collaboration
- Test kind: doc-check
- Testable here: yes
- Pass means: 'two to six' found on the chat page; no 'group chats are going away / removed / deprecated' wording in the release notes

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
t="$(scripts/fetch-text.sh https://docs.grok.com/grok-bot/chat-and-collaboration)"
ok=0
if grep -qF -- 'add two to six' <<<"$t"; then echo 'found: add two to six'; else echo 'MISSING: add two to six'; ok=1; fi

if scripts/fetch-text.sh https://grok.com/product/bot/changelog | grep -qiE "group chats? (are|is) (going away|being removed|deprecated|removed)|(remov|deprecat)[a-z]* group chats?"; then echo "UNEXPECTED: group chat removal wording"; ok=1; else echo "absent (good): group chat removal"; fi
exit $ok
```

