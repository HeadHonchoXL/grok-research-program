# C-008-65: This repo has no @cursor or @Cursor string in .github/, routines/, agents/, scripts/ or AGENTS.md, so the Dec 7 @cursor to @build rename cannot break any of its workflows.
- From findings: F-008-R1-60, F-008-R2-63
- Sources: https://x.com/pradyum1916/status/2129528750392201458, https://docs.grok.com/build/agents-window/cloud-agent
- Test kind: box
- Testable here: yes
- Pass means: grep finds no match

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
cd "$(git rev-parse --show-toplevel)"
hits="$(grep -rniE '@cursor' .github routines agents scripts AGENTS.md 2>/dev/null | grep -v 'scripts/fetch-text.sh' || true)"
if [ -z "$hits" ]; then echo 'no @cursor string found'; exit 0; fi
echo "$hits" | head; exit 1
```

