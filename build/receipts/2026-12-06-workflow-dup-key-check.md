# Receipt: workflow-dup-key-check

Date: 2026-12-06 (Pacific)
Commit: b603b41d6356914c1f30c7b895c479fb16d6278a ("build: workflow-dup-key-check (script + ci step)")

## What shipped
- `scripts/workflow-dup-keys.py`: parses every `.github/workflows/*.yml` with a strict PyYAML loader that records duplicate mapping keys (file:line, key, first line) and parse errors, prints a total, writes it to `$GITHUB_STEP_SUMMARY`, and exits 1 on any duplicate.
- `build-ci.yml`: new "Workflow duplicate-key check" step before "Run checks"; a non-zero exit sets `result=fail`, so the HH builder webhook (and the Group B fail wake) get told.

## Commands run
Local, on the real repo:
```
$ python3 scripts/workflow-dup-keys.py .
workflow files checked: 17
duplicates: 0
parse errors: 0
EXIT=0
```
Local, on a planted duplicate (`on: push / push`):
```
$ python3 scripts/workflow-dup-keys.py /tmp/dupt
workflow files checked: 1
DUPLICATE .github/workflows/x.yml:3 key 'push' (first at line 2)
duplicates: 1
EXIT=1
```
On Actions (push to main): https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659245195 — conclusion success
```
Workflow duplicate-key check: success
workflow files checked: 17
duplicates: 0
parse errors: 0
checks result: pass
webhook HTTP status: 200
```

## Result
Tested. Every workflow currently parses with 0 duplicate keys; a duplicate now turns build-ci red with the exact file and line.
