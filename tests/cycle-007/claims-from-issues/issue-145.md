# C-007-08: Official pages make a routine's saved-login fill depend on four things: your own unshared Bot (1.7.0), not a Team Bot (no Vault there), a login saved for that site, and no SSO/passkey/CAPTCHA step (those use a computer takeover).
- From findings: F-007-R1-06, F-007-R1-07, F-007-R1-08, F-007-R2-04
- Sources: https://grok.com/product/bot/changelog, https://docs.grok.com/grok-bot/vault, https://docs.grok.com/grok-bot/faq
- Test kind: doc-check
- Testable here: yes
- Pass means: all four sentences found

```bash test
# runs from the repo root; exit 0 = pass
t="$(scripts/fetch-text.sh https://grok.com/product/bot/changelog)"
ok=0
if grep -qF -- 'A routine on your own unshared Bot can fill your saved logins on the sites they are saved for' <<<"$t"; then echo 'found: A routine on your own unshared Bot can fill your s'; else echo 'MISSING: A routine on your own unshared Bot can fill your s'; ok=1; fi
if grep -qF -- 'Before filling a saved login, the Bot opens the site' <<<"$t"; then echo 'found: Before filling a saved login, the Bot opens the si'; else echo 'MISSING: Before filling a saved login, the Bot opens the si'; ok=1; fi
t="$(scripts/fetch-text.sh https://docs.grok.com/grok-bot/vault)"
if grep -qF -- "Your Vault isn't available on Team Bots" <<<"$t"; then echo 'found: no Vault on Team Bots'; else echo 'MISSING: no Vault on Team Bots'; ok=1; fi
t="$(scripts/fetch-text.sh https://docs.grok.com/grok-bot/faq)"
if grep -qF -- 'passkeys, CAPTCHAs, and similar human-only steps use a computer takeover' <<<"$t"; then echo 'found: SSO/passkey -> takeover'; else echo 'MISSING: SSO/passkey -> takeover'; ok=1; fi
exit $ok
```

