# Receipt: look-at-local-llm-development

Date: 2026-12-13 (Pacific), woken by the "Build loop: HH builder" schedule (10:39 AM PT).
Item: Look at "Local LLM Development is here?" (HN 50806994, issue #179), https://blog.klabbet.com/2026/12/07/local-llm-development-is-here/

## What the story says, and what got built from it
A local Qwen4 35B wrote code as well as a frontier model but needed 10 corrections vs 4, because it was worse at
"filling in the blanks" of underspecified requirements. His fix: spell requirements out (plan with the strong model,
implement with the cheap one). For this repo that means every backlog item should name what to touch and how to prove it.

- `scripts/backlog-spec-check.py [BACKLOG] [--md OUT] [--issues OUT]`: prints `SPEC <slug>` or
  `BLANK <slug> missing=proof,files [issue=#N]` for every unchecked item (proof = a "Prove it" step, files = a repo path).
- `.github/workflows/backlog-spec.yml`: on push to build/BACKLOG.md, every 6h and on dispatch. Writes
  `data/backlog-spec.md`, puts the BLANK list in the step summary, labels each open blank Look at: issue `needs-spec`
  (creates the label), commits the report.
- `tests/backlog-spec-test.sh` (picked up by tests/run-all.sh, so build-ci runs it on every push).

## Runs
Local:
```
$ bash tests/backlog-spec-test.sh
... backlog-spec-test: PASS
$ python3 scripts/backlog-spec-check.py build/BACKLOG.md
backlog-spec: 137 unchecked, 97 spelled out, 40 with blanks
```
Shipped 41a7468 with `bash scripts/ship-build.sh look-at-local-llm-development` (validate PASS, dup-keys PASS).

Actions on 41a7468:
- backlog-spec: success, https://github.com/HeadHonchoXL/grok-research-program/actions/runs/49148367294
  (`backlog-spec: 138 unchecked, 99 spelled out, 39 with blanks`, committed 794e816 data/backlog-spec.md;
  label step ran: 14 blank Look at: issues #176-#191 all CLOSED, so skipped, 0 labeled)
- build-ci: success, https://github.com/HeadHonchoXL/grok-research-program/actions/runs/49148367215 (webhook back to the builder)
- build-dashboard: failure, https://github.com/HeadHonchoXL/grok-research-program/actions/runs/49148367252 (push collided
  with the backlog-spec commit: "cannot lock ref refs/heads/main"; same collision as backlog item snapshot-conflict-helper-shared)

## Learned
14 Look at: issues are closed on GitHub while their backlog lines are still `- [ ]`. New item look-at-closed-issue-sync added.
Wake sweep this run: shipped 0, refused 0, dropped 0 (22 no-drop folders), pushed fb0270d data/unshipped-builds.md.

Tested: script, test, workflow run on Actions. Untested: the `needs-spec` label actually landing (no open blank issue yet).
