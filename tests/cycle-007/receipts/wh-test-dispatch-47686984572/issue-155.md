# C-007-39: Grok Bot fills a Vault login without the Bot seeing the password, but single sign-on, passkeys and CAPTCHAs still need a computer takeover, so C-006-24 (#128) can only pass with a plain password login.
- From findings: F-007-R1-39, F-007-R1-40, F-007-R2-33
- Sources: https://docs.grok.com/grok-bot/vault, https://docs.grok.com/grok-bot/faq
- Test kind: doc-check
- Testable here: yes
- Pass means: both sentences found

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
t="$(scripts/fetch-text.sh https://docs.grok.com/grok-bot/vault)"
ok=0
if grep -qF -- 'A Bot never sees a saved password' <<<"$t"; then echo 'found: A Bot never sees a saved password'; else echo 'MISSING: A Bot never sees a saved password'; ok=1; fi

if scripts/fetch-text.sh https://docs.grok.com/grok-bot/faq | grep -qF "single sign-on, passkeys, CAPTCHAs, and similar human-only steps use a computer takeover"; then echo "found: SSO takeover"; else echo "MISSING: SSO takeover"; ok=1; fi
exit $ok
```

