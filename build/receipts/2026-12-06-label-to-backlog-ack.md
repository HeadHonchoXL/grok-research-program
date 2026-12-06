# label-to-backlog-ack — receipt (2026-12-06)

**What shipped:** `.github/workflows/label-to-backlog.yml` now has an **Ack on issue and close it** step (permissions bumped to `issues: write`). After the backlog commit is pushed, it comments on the labeled issue with the exact new `build/BACKLOG.md` line, the commit link and the run link, then closes the issue as completed ("moved to the backlog"). The HH webhook body now also carries `line`, `commit_url` and `comment_url`.

## Runs

1. Filed smoke issue #71 (https://github.com/HeadHonchoXL/grok-research-program/issues/71) and ran `gh issue edit 71 --add-label build`.
   - First run https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658501364 → **failure**: `git pull --rebase` hit a BACKLOG.md conflict because another builder pushed a backlog append at the same second. Pressed the button again.
2. `gh workflow run label-to-backlog.yml -f issue=71` → https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658591472 → **success**:
   - `commit: https://github.com/HeadHonchoXL/grok-research-program/commit/8cf540e721083a394f69bc2678c0dea42835e7a0`
   - `comment: https://github.com/HeadHonchoXL/grok-research-program/issues/71#issuecomment-7458676188`
   - `state: CLOSED` (stateReason COMPLETED)
   - `webhook HTTP status: 200`

## Ack comment posted on #71

~~~
Moved to the build backlog by label-to-backlog.

New line in build/BACKLOG.md (https://github.com/HeadHonchoXL/grok-research-program/blob/main/build/BACKLOG.md):

- [ ] **label-ack-smoke** — Smoke test for label-to-backlog-ack: ... (from issue #71: https://github.com/HeadHonchoXL/grok-research-program/issues/71, label build)

Commit: https://github.com/HeadHonchoXL/grok-research-program/commit/8cf540e721083a394f69bc2678c0dea42835e7a0
Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658591472

Closing this issue; the HH builder picks it up from the backlog.
~~~

## Backfill

Issues #66 and #69 were appended before the ack step existed; the builder commented their backlog lines and closed them by hand with `gh issue comment` + `gh issue close --reason completed`.
