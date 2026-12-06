# C-006-12: An official Grok Build page says command-line and API automations that call `agent` keep working after @cursor becomes @build (the community claim in F-006-R2-14).
- From findings: F-006-R1-13, F-006-R2-14
- Sources: https://docs.grok.com/build/agents-window/cloud-agent, https://grok.com/product/bot/changelog, https://x.com/orendev_/status/2129581003991580805
- Test kind: doc-check
- Testable here: yes
- Pass means: "keep working as written" appears on the cloud-agent page or the changelog (expected FAIL today: only the X post says it)

```bash test
# runs from the repo root; exit 0 = pass
a="$(scripts/fetch-text.sh https://docs.grok.com/build/agents-window/cloud-agent)"
c="$(scripts/fetch-text.sh https://grok.com/product/bot/changelog)"
grep -qF -- '@cursor becomes @build on Dec 7' <<<"$a" && echo 'found: rename line' || echo 'MISSING: rename line'
if grep -qiF -- 'keep working as written' <<<"$a$c"; then echo 'found: keep working as written'; exit 0; else echo 'MISSING: keep working as written'; exit 1; fi
```

