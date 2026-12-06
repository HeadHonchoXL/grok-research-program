# C-008-72: The grok.com pricing page lists Grok Bot and 'Cloud agents & automations' under the $30 Premium tier, so one free promo month of X Premium is enough to get Grok Bot and Automations on a second account.
- From findings: F-008-R1-81
- Sources: https://grok.com/pricing
- Test kind: doc-check
- Testable here: yes
- Pass means: Premium $30 block names Grok Bot and Cloud agents & automations

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
t="$(scripts/fetch-text.sh https://grok.com/pricing)"
ok=0
if grep -qE -- 'Premium \$ 30 /month Get Premium Everything in Plus, and: 4x more usage compared to Plus AI features Grok Bot' <<<"$t"; then echo 'found: Premium \$ 30 /month Get Premium Everything in Plus, and: 4x'; else echo 'MISSING: Premium \$ 30 /month Get Premium Everything in Plus, and: 4x'; ok=1; fi
if grep -qF -- 'Cloud agents & automations' <<<"$t"; then echo 'found: Cloud agents & automations'; else echo 'MISSING: Cloud agents & automations'; ok=1; fi
exit $ok
```

