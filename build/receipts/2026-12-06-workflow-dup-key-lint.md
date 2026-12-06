# Receipt: workflow-dup-key-lint

Date: 2026-12-06 (Pacific)
Code commit: b6203062ebebfad7d90e183f498a21e41918eba7 ("build: workflow-dup-key-lint (test)")

## What shipped
- `tests/workflow-dup-keys-test.sh`, picked up by `tests/run-all.sh` with no workflow edit. It runs `scripts/workflow-dup-keys.py` on the real tree (must exit 0), then on a temp copy of every workflow plus a planted `zz-planted-dup.yml` that defines the `force_unbuilt` input twice (the e7eaa4e 422 case). It passes only when the planted run exits non-zero and names `zz-planted-dup.yml:7` and `force_unbuilt`.

## Commands run
Local (10:46 AM PT):
```
$ bash tests/workflow-dup-keys-test.sh
== real tree ==
workflow files checked: 23
duplicates: 0
parse errors: 0
real tree: clean (exit 0)
== planted duplicate ==
workflow files checked: 24
DUPLICATE .github/workflows/zz-planted-dup.yml:7 key 'force_unbuilt' (first at line 5)
duplicates: 1
parse errors: 0
planted duplicate: caught (exit 1, file:line and key named)
workflow-dup-keys-test: PASS
EXIT=0
```

On Actions: build-ci run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47687125002 (push of 3e9433b, which includes b620306):
```
workflow-dup-keys-test: PASS
| `tests/workflow-dup-keys-test.sh` | PASS | 0 | 0s |
checks result: pass
webhook HTTP status: 200
```

## What happened
The test row shows up in the run-all table on every push, the planted duplicate fails with file:line and key, the real tree passes, and build-ci woke the HH builder (HTTP 200), which is this run.
