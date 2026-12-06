# C-007-33: Re-test of C-006-12 (#123) with the fix: the only official rename text is 'On GitHub, @cursor becomes @build on Dec 7, with no reinstall or reauthorization', and none of the cloud-agent, Automations or GitHub integration pages says automations 'keep working'.
- From findings: F-007-R1-37, F-007-R2-31, F-007-R2-32
- Sources: https://docs.grok.com/build/agents-window/cloud-agent, https://docs.grok.com/build/agents-window/cloud-agent/automations, https://docs.grok.com/build/agents-window/integrations/github
- Test kind: doc-check
- Testable here: yes
- Pass means: rename sentence found on the cloud-agent page and no sentence on any of the three pages ties 'keep working' to automations, CLI, API or @cursor/@build (the cloud-agent page's remote-desktop 'for it to keep working' doesn't count) (FAIL = an official page now speaks to automations, so re-read it)

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
t="$(scripts/fetch-text.sh https://docs.grok.com/build/agents-window/cloud-agent)"
ok=0
if grep -qF -- 'On GitHub, @cursor becomes @build on Dec 7, with no reinstall or reauthorization' <<<"$t"; then echo 'found: On GitHub, @cursor becomes @build on Dec 7, with n'; else echo 'MISSING: On GitHub, @cursor becomes @build on Dec 7, with n'; ok=1; fi
if grep -qiE -- '(automation|CLI|API|@cursor|@build)[^.]{0,120}keep working' <<<"$t"; then echo 'UNEXPECTED: (automation|CLI|API|@cursor|@build)[^.]{0,120}keep'; ok=1; else echo 'absent (good): (automation|CLI|API|@cursor|@build)[^.]{0,120}keep'; fi
if grep -qiE -- 'keep working[^.]{0,120}(automation|CLI|API)' <<<"$t"; then echo 'UNEXPECTED: keep working[^.]{0,120}(automation|CLI|API)'; ok=1; else echo 'absent (good): keep working[^.]{0,120}(automation|CLI|API)'; fi

for u in https://docs.grok.com/build/agents-window/cloud-agent/automations https://docs.grok.com/build/agents-window/integrations/github; do if scripts/fetch-text.sh "$u" | grep -qiE "(automation|CLI|API|@cursor|@build)[^.](0, 120)keep working|keep working[^.](0, 120)(automation|CLI|API)"; then echo "UNEXPECTED keep working: $u"; ok=1; else echo "absent (good): $u"; fi; done
exit $ok
```

