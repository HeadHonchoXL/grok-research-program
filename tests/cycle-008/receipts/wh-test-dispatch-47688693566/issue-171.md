# C-008-70: scripts/hn-commit-snapshot.sh recovers from a rebase conflict on data/hn-frontpage.json: hn-frontpage.yml calls it, and the forced-conflict dispatch run 47687737662 concluded success.
- From findings: build receipt hn-snapshot-commit-conflict
- Sources: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687737662
- Test kind: github-live
- Testable here: yes
- Pass means: script present and called by the workflow; gh reports conclusion success

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
cd "$(git rev-parse --show-toplevel)"
ok=0
[ -f scripts/hn-commit-snapshot.sh ] && echo 'script present' || { echo 'script missing'; ok=1; }
grep -q 'hn-commit-snapshot.sh' .github/workflows/hn-frontpage.yml && echo 'workflow calls it' || { echo 'workflow does not call it'; ok=1; }
c="$(gh run view 47687737662 -R HeadHonchoXL/grok-research-program --json conclusion --jq .conclusion 2>&1)"; echo "conclusion: $c"
[ "$c" = success ] || ok=1
exit $ok
```

