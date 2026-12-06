# C-001-11: gh (box login or Actions token) can reach the new account's repo HeadHonchoXL/grok-research-program, so bootstrap.sh and the workflows have what they need.
- From findings: build orders
- Sources: https://cli.github.com/manual/gh_auth_login
- Test kind: box
- Testable here: yes
- Pass means: gh prints the repo URL and the owner login HeadHonchoXL (works for a real login and for a workflow token)

```bash test
# runs from the repo root; exit 0 = pass
u="$(gh repo view HeadHonchoXL/grok-research-program --json url,owner --jq '.url + " owner=" + .owner.login')" && echo "$u"
```

