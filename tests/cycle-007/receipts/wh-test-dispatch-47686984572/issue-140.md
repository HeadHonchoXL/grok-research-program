# C-007-32: The Grok Build GitHub integration page says a first-time Connect links the GitHub account without installing the Cursor GitHub App.
- From findings: F-007-R1-35
- Sources: https://docs.grok.com/build/agents-window/integrations/github
- Test kind: doc-check
- Testable here: yes
- Pass means: sentence found

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
t="$(scripts/fetch-text.sh https://docs.grok.com/build/agents-window/integrations/github)"
ok=0
if grep -qF -- 'Connect signs in with GitHub to link your GitHub account without installing the app' <<<"$t"; then echo 'found: Connect signs in with GitHub to link your GitHub a'; else echo 'MISSING: Connect signs in with GitHub to link your GitHub a'; ok=1; fi
exit $ok
```

