# Receipt: build-ci-red-validate-fix (2026-12-06)

**Woken by:** build-ci webhook `result: fail` for 5c932b5 ("build: keywords-from-issue-ops (code)"), run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686353107

## What broke
- Both jobs showed green, but the checks result was `fail`: `tests/cycle-003/run.sh` claim **C-001-04** (`bash scripts/validate.sh` exits 0) started failing at 5c932b5.
- Cause: actionlint's shellcheck flagged two new `run:` blocks in `.github/workflows/issue-ops-build.yml` from keywords-from-issue-ops:
  - line 103: SC2129 (several separate `>> "$GITHUB_OUTPUT"` redirects)
  - line 136: SC2016 (escaped backticks inside a single-quoted printf format)
- Red on every build-ci run since: 47686353107, 47686372267, 47686393229, 47686397347. The last green-result run before it was 47686287693.
- C-001-11 also FAILs (exit 4), but it did that before this and does not flip the result, so it is left alone here.

## Fix
- Put the five `$GITHUB_OUTPUT` writes in one `{ ...; } >> "$GITHUB_OUTPUT"` block.
- Moved the markdown fence into a `fence='\`\`\`'` variable and passed it to printf as `%s` arguments. The reply body is unchanged.

## Ran
```
$ bash scripts/validate.sh; echo validate_exit=$?
== actionlint v1.7.12 (shellcheck: version: 0.11.0)
actionlint: 0 problems
...
validate_exit=0
```
Verified: build-ci run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47686622407 on 41876e2 reported `C-001-04 PASS`, `checks result: pass`, and HH webhook HTTP 200.
