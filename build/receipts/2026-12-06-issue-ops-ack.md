# Receipt: issue-ops-ack (2026-12-06)

- Date: 2026-12-06 06:08 PST (America/Los_Angeles)
- Built by: HH builder routine, woken by build-ci pass on 3f953af (build: label-to-backlog-ack)
- Also covers backlog item **issue-ops-react** (rocket on the /build comment).

## What shipped
- `scripts/issue-ops-ack.sh` — reacts with a rocket on the /build comment (`gh api .../issues/comments/<id>/reactions -f content=rocket`) and replies on the same issue with the new backlog line, the backlog commit link and the run link.
- `.github/workflows/issue-ops-build.yml` — `issues: write`; the append step now outputs the full backlog `line`; the commit step outputs the backlog commit `sha`; new step "Ack on the issue (reply + rocket)" runs between the commit and the HH webhook POST.

## Real run
```
gh issue comment 40 --body "/build issue-ops-ack-smoke — Smoke test for issue-ops-ack: ..."
```
- /build comment: https://github.com/HeadHonchoXL/grok-research-program/issues/40#issuecomment-7458736076 → reaction on it: `rocket`
- Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659025713 (success)
- Backlog commit by the workflow: https://github.com/HeadHonchoXL/grok-research-program/commit/e2727be0e2eacc751a4a741153d67def83fb50cb (`backlog: /build from issue #40`)
- Ack reply: https://github.com/HeadHonchoXL/grok-research-program/issues/40#issuecomment-7458738276 (new backlog line + commit link + run link)
- Log: `reaction: rocket`, `webhook HTTP status: 200`

Tested end to end: /build comment → backlog commit → rocket + reply on the issue → HH webhook 200.
