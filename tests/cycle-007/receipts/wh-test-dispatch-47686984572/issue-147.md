# C-007-10: pstack, the open skill stack samwise is built on, is public in cursor/plugins with skills, agents and an automations folder, so its checks can be tried on this repo without the samwise Bot.
- From findings: F-007-R2-06, F-007-R2-09, F-007-R2-10
- Sources: https://github.com/cursor/plugins/tree/main/pstack, https://x.com/BrandonWie/status/2129494553002385586
- Test kind: box
- Testable here: yes
- Pass means: gh lists skills, agents, automations and LICENSE under pstack/

```bash test
# runs from the repo root; exit 0 = pass
ls="$(gh api repos/cursor/plugins/contents/pstack --jq '.[].name')" || exit 1
echo "$ls" | tr "\n" " "; echo
ok=0; for x in skills agents automations LICENSE; do grep -qx "$x" <<<"$ls" || { echo "MISSING: $x"; ok=1; }; done
exit $ok
```

