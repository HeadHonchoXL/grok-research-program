# C-008-63: The Terraform Registry's latest cursor/cursor provider is older than v0.9.1, the GitHub release that added grok_ key exchange, so a registry install may not accept a raw grok_ key.
- From findings: F-008-R1-67, F-008-R1-68
- Sources: https://registry.terraform.io/v1/providers/cursor/cursor, https://github.com/cursor/terraform-provider-cursor/releases
- Test kind: github-live
- Testable here: yes
- Pass means: registry latest < 0.9.1 and the GitHub v0.9.1 release body mentions grok_ (fails once the registry catches up, which is the signal to drop the pin)

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
ok=0
reg="$(curl -s https://registry.terraform.io/v1/providers/cursor/cursor | python3 -c 'import sys,json;print(json.load(sys.stdin)["version"])')"
echo "registry latest: $reg"
python3 - "$reg" <<'PY' || ok=1
import sys
v=tuple(int(x) for x in sys.argv[1].split('.'))
sys.exit(0 if v < (0,9,1) else 1)
PY
rel="$(curl -s https://api.github.com/repos/cursor/terraform-provider-cursor/releases/tags/v0.9.1)"
if grep -q 'Exchange grok_ API keys for session tokens' <<<"$rel"; then echo 'found: v0.9.1 release mentions grok_ exchange'; else echo 'MISSING: v0.9.1 grok_ line'; ok=1; fi
exit $ok
```

