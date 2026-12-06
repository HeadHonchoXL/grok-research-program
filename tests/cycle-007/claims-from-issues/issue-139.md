# C-007-05: On main, the three Grok Bot webhook POSTs (test-dispatch, research-cycle, daily-summary) still use a bare `curl -sS -X POST` with no --fail-with-body, and there is no wake-group-b.yml (PASS = the #81/#92 and #130 fixes are still unbuilt).
- From findings: F-007-R1-12, F-007-R1-17
- Sources: https://curl.se/docs/manpage.html, https://github.com/HeadHonchoXL/grok-research-program/blob/main/data/workflow-map.md
- Test kind: box
- Testable here: yes
- Pass means: 3 bare curls, no --fail-with-body, no wake-group-b.yml. Flips to FAIL once the builder ships the fixes (expected).

```bash test
# runs from the repo root; exit 0 = pass
ok=0
for w in test-dispatch research-cycle daily-summary; do
  if grep -q 'curl -sS -X POST "$GROKBOT_WEBHOOK_URL"' .github/workflows/$w.yml && ! grep -q -- --fail-with-body .github/workflows/$w.yml; then echo "bare curl: $w"; else echo "fixed or changed: $w"; ok=1; fi
done
if [ -e .github/workflows/wake-group-b.yml ]; then echo "wake-group-b.yml exists"; ok=1; else echo "no wake-group-b.yml"; fi
exit $ok
```

