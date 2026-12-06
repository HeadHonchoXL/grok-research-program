# Receipt: issue-ops-build-comment

- Date: 2026-12-06 05:43 PST (America/Los_Angeles)
- Built by: HH builder routine, woken by build-ci pass on f92e339 (build: build-dashboard), run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656398328
- What shipped:
  - `scripts/issue-ops-build.sh` — takes a comment body starting with `/build `, derives a slug (first token if it is already kebab-case, else first 5 words), and appends `- [ ] **<slug>** — <idea> (from issue #N: <comment url>)` to `build/BACKLOG.md`. Exits 3 when the comment is not a /build command.
  - `.github/workflows/issue-ops-build.yml` — on `issue_comment` (created) starting with `/build `: append, commit `backlog: /build from issue #N`, push, and POST `{event:'issue-ops', idea, issue, comment_url, run_url}` to `BUILD_HH_WEBHOOK_URL`. `workflow_dispatch` with an `idea` input is a dry run (append + print, no commit, no POST).
  - Issue #40 "Build ideas (/build)" as the place to drop ideas: https://github.com/HeadHonchoXL/grok-research-program/issues/40

## Local run

```
COMMENT_BODY='/build local-test — just a local test line' ISSUE_NUMBER=0 COMMENT_URL=local bash scripts/issue-ops-build.sh
slug=local-test
- [ ] **local-test** — just a local test line (from issue #0: local)
COMMENT_BODY='hello' bash scripts/issue-ops-build.sh   -> "comment does not start with '/build ', nothing to do", exit 3
```
(local test lines reverted). `scripts/validate.sh`: actionlint 0 problems, all OK.

## Actions runs

Dry run:
```
gh workflow run issue-ops-build.yml --ref main -f idea="dry-run-idea — test line from workflow_dispatch"
```
- https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656505696 — success, printed `slug=dry-run-idea`, no commit.

Real comment:
```
gh issue comment 40 --body "/build issue-ops-ack — After issue-ops-build appends a /build idea, reply on the same issue ..."
```
- Comment: https://github.com/HeadHonchoXL/grok-research-program/issues/40#issuecomment-7458376968
- Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656515744 — success
- Commit pushed by the workflow: `40757f3 backlog: /build from issue #40`
- New backlog line:
  `- [ ] **issue-ops-ack** — After issue-ops-build appends a /build idea, reply on the same issue with the new backlog line and the commit link, and react with a rocket on the triggering comment. (from issue #40: ...issuecomment-7458376968)`
- Webhook log line: `webhook HTTP status: 200` (that POST woke another builder run, which went on to the next item).

Tested end to end: comment → backlog commit → HH webhook 200.
