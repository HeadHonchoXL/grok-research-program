# C-008-71: MLH's own Global Hack Week: Open Source Week event page shows Dec 4 to Dec 10 1:00 PM EST but states no X Premium offer and no 30-day account rule, so the promo's eligibility terms are not on that page.
- From findings: F-008-R1-80
- Sources: https://events.mlh.com/events/15199-global-hack-week-open-source-week
- Test kind: doc-check
- Testable here: yes
- Pass means: dates found; 'X Premium' and '30 days' absent

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
t="$(scripts/fetch-text.sh https://events.mlh.com/events/15199-global-hack-week-open-source-week)"
ok=0
if grep -qF -- 'Friday December 4, 2026 10:00AM to Dec 10, 1:00PM EST' <<<"$t"; then echo 'found: Friday December 4, 2026 10:00AM to Dec 10, 1:00PM EST'; else echo 'MISSING: Friday December 4, 2026 10:00AM to Dec 10, 1:00PM EST'; ok=1; fi
if grep -qiE 'X Premium|30\+? days' <<<"$t"; then echo 'PRESENT: page does carry promo/30-day text'; ok=1; else echo 'absent (good): X Premium / 30 days'; fi
exit $ok
```

