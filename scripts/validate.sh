#!/usr/bin/env bash
# Lint workflows with actionlint, parse every YAML file, and syntax-check every shell script.
set -u
cd "$(dirname "$0")/.."
export PATH="$HOME/.local/bin:$HOME/go/bin:$PATH"
AL="$(command -v actionlint || true)"
if [ -z "$AL" ]; then  # e.g. on a GitHub runner: fetch the official binary
  bash <(curl -sSL https://raw.githubusercontent.com/rhysd/actionlint/main/scripts/download-actionlint.bash) >/dev/null && AL=./actionlint
fi
rc=0
echo "== actionlint $("$AL" -version | head -1) (shellcheck: $(command -v shellcheck >/dev/null && shellcheck --version | sed -n 2p || echo not installed))"
"$AL" -no-color .github/workflows/*.yml && echo "actionlint: 0 problems" || rc=1
echo "== YAML parse"
python3 -c '
import sys, yaml, glob
for p in sorted(glob.glob(".github/workflows/*.yml")):
    d = yaml.safe_load(open(p))
    print(p, "OK", "jobs=" + ",".join(d["jobs"]), "triggers=" + ",".join(d[True].keys() if True in d else d["on"].keys()))
' || rc=1
echo "== bash -n"
for s in scripts/*.sh tests/cycle-*/run.sh; do bash -n "$s" && echo "$s OK" || rc=1; done
exit $rc
