# Receipt: label-to-backlog

- Date: 2026-12-06 06:02 PST (America/Los_Angeles)
- Built by: HH builder routine, woken by build-ci fail on d1e94de (Cycle 004: T1-T4), run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658267393 (the 3 failing checks were research claims C-001-04, C-001-11, C-002-06; Group B was woken with HTTP 200 for those).
- What shipped:
  - `scripts/label-to-backlog.sh` — takes ISSUE_TITLE / ISSUE_BODY / ISSUE_NUMBER / ISSUE_URL, derives a slug (first token if kebab-case, else first 5 words of the title), and appends `- [ ] **<slug>** — <title rest>. <body> (from issue #N: <url>, label build)` to `build/BACKLOG.md`. Exits 3 on an empty title.
  - `.github/workflows/label-to-backlog.yml` — on `issues: labeled` with label `build` (or `workflow_dispatch` with an issue number): read the issue, append, commit `backlog: label build on issue #N`, push, POST `{event:'label-to-backlog', issue, title, run_url}` to `BUILD_HH_WEBHOOK_URL`.

## Local run

```
ISSUE_TITLE='local-test — just a local check' ISSUE_BODY=$'line one\nline two' ISSUE_NUMBER=0 ISSUE_URL=local bash scripts/label-to-backlog.sh
slug=local-test
- [ ] **local-test** — just a local check. line one line two (from issue #0: local, label build)
ISSUE_TITLE='' bash scripts/label-to-backlog.sh   -> "empty issue title", exit 3
```
(local test line reverted)

## Real run

```
gh issue create --title "label-to-backlog-ack — After label-to-backlog appends an issue, ..." --body "Prove it by labeling one issue build ..."
gh issue edit 69 --add-label build
```
- Issue: https://github.com/HeadHonchoXL/grok-research-program/issues/69
- Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658380589 — success (9s)
- Commit pushed by the workflow: https://github.com/HeadHonchoXL/grok-research-program/commit/a1fa38184e82f19e0eac1eec7f918c0e65be814e
- New backlog line:
  `- [ ] **label-to-backlog-ack** — After label-to-backlog appends an issue, comment the new backlog line and commit link on that issue and close it as moved to the backlog. Prove it by labeling one issue build and showing the reply comment and the closed state. (from issue #69: https://github.com/HeadHonchoXL/grok-research-program/issues/69, label build)`
- Webhook log line: `webhook HTTP status: 200`

Tested end to end: label → backlog commit → HH webhook 200. Note: every other label event (needs-test, claim, cycle...) also starts this workflow and shows as "skipped" in the run list; that is the job-level `if`, working as intended.
