# C-007-07: Doing X gets Y: replacing a single `git pull --rebase; git push` with a 3-try `git pull --rebase && git push` loop gets a data-log commit pushed after another writer moved main, where the single push is rejected.
- From findings: F-007-R1-16
- Sources: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47685591177
- Test kind: box
- Testable here: yes
- Pass means: single push after a concurrent push fails; retry loop succeeds

```bash test
# runs from the repo root; exit 0 = pass
set -u; d="$(mktemp -d)"; cd "$d"
git init -q --bare -b main o.git
git clone -q o.git a 2>/dev/null; git clone -q o.git b 2>/dev/null
for c in a b; do git -C $c config user.email t@t; git -C $c config user.name t; done
(cd a && echo 1 > f && git add f && git commit -qm a1 && git push -q origin HEAD:main)
(cd b && git pull -q --rebase origin main && echo x >> log && git add log && git commit -qm log)
(cd a && echo 2 >> f && git commit -qam a2 && git push -q origin HEAD:main)  # main moves after b pulled
if (cd b && git push -q origin HEAD:main 2>/dev/null); then echo "single push unexpectedly worked"; exit 1; else echo "single push rejected (as in run 47685591177)"; fi
(cd a && echo 3 >> f && git commit -qam a3 && git push -q origin HEAD:main)
cd b; ok=1; for i in 1 2 3; do git pull -q --rebase origin main && git push -q origin HEAD:main && { ok=0; echo "retry loop pushed on try $i"; break; }; sleep 1; done
exit $ok
```

