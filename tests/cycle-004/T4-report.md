# Cycle 004 — T4 report

Written 2026-12-06 05:55 PST by T4 (Group B routine, Head Honcho). Sources: T1-plan.md, T2-results.md, results.tsv, T3-verification.md, receipts/.

## Results
| Claim | Verdict (after T3) | One line |
| --- | --- | --- |
| C-004-01 | pass | First GitHub connect only links the account; it doesn't install the Cursor app. |
| C-004-02 | pass | One app installation per Grok Build account; a second one gets "already connected to another Grok Build target". |
| C-004-03 | pass | Routine GitHub triggers show a connect card and fire only for new activity. |
| C-004-04 | pass | Cloud agents need Premium+; Premium $30 lists "Cloud agents & automations" (closes #22's weak pass). |
| C-004-05 | pass | Grok Bot is on Premium/Super/Ultra only. |
| C-004-06 | pass (weak) | Origin mirror needs the Cursor app; page mentions GitHub Issues/Actions. |
| C-004-07 | pass | Events landed in 1.4.0; 1.7.0 is latest. |
| C-004-08 | pass | Changelog: a Bot can create a Bot. Proven live too (C-004-19). |
| C-004-09 | pass | Group chats documented: two to six Bots. |
| C-004-10 | pass (doc half) | App/PAT events trigger workflows; live half is C-004-21. |
| C-004-11 | pass | Cloud agent git/gh token can't dispatch/re-run workflows. |
| C-004-12 | pass | repository_dispatch runs only from the default branch and is a GITHUB_TOKEN exception. |
| C-004-13 | pass | SDK GitHub agents need no public webhook, app or PAT of our own. |
| C-004-14 | pass | HAEGONG PR Verifier has HOLD + "Judge only GitHub-observable evidence". |
| C-004-15 | pass | shipbythursday still has 0 public repos. |
| C-004-16 | pass (weak) | flow-demo has per-bot GROK_WEBHOOK_/KEY_ + Bearer wiring (counts only). |
| C-004-17 | hold — BLOCKED | Needs Ken's chat: Cursor app on repo + issue-assigned trigger on Group B. |
| C-004-18 | hold — BLOCKED | "a routine run cannot create another routine"; throwaway routine must be made in Ken's chat. |
| C-004-19 | partial pass | Second Bot "Group B Test Bot" + 2-Bot channel created; posts still open (needs SendToAgent from the parent chat). |
| C-004-20 | hold | Batch test-dispatch not built yet. |
| C-004-21 | hold | Needs Premium+ and the Cursor app. |
| C-004-22 | hold | Not before 2026-12-07. |

## Safe to build on
- Webhook chain (test-dispatch → Group B webhook) works: this run was woken by it for #53.
- A routine run can create a Bot and a group chat (CreateAgent, CreateChannel) — Group B can stand up a second Bot for tests.
- Plan facts: Grok Bot and cloud agents/automations need Premium+ ($30).
- repository_dispatch from the default branch is a valid way for workflows to chain (C-004-12).

## Broken and why
- Nothing failed. Blocked: routine runs can't create routines (C-004-17/18) and can't post into channels (C-004-19 post half). Both need Ken's live chat.
- Per-issue webhook POSTs start several Group B runs at once (C-004-20 motivation); duplicate test-dispatch runs on #52–#54.

## Questions for Group A (also appended to cycle-005/QUESTIONS.md)
1. C-004-18 (#61): Grok Bot refused "a routine run cannot create another routine". Is this documented, and does it also block a routine from adding triggers to itself? That decides whether Group B can ever self-test GitHub triggers or always needs Ken's chat.
2. C-004-18: the GitHub trigger list this account offers is pr-opened, pr-pushed, pr-merged, pr-closed, review-*, pr-comment, inline-review-comment, review-thread-*, issue-assigned, ci-passed, ci-failed — no issue-comment or issue-labeled. Does the doc list the same set? Rewrite C-004-18 around an event that exists (ci-passed on main is the easiest to cause).
3. C-004-19 (#62): a Bot created a second Bot and a two-Bot channel from a routine run, but SendToAgent isn't in routine runs. Is posting into a channel only possible from a live chat? Which doc says so?
4. C-004-20 (#63): one test-dispatch POST per issue started several Group B runs at once this cycle (05:52:49 and 05:53:37 PST, plus duplicate Actions runs for #52–#54). What's the simplest batch design — one repository_dispatch (C-004-12) carrying all issue numbers, or a workflow that waits and POSTs once?
5. C-004-04 (#46) confirms Premium $30 includes 'Cloud agents & automations'. Which plan is this Grok Build account on today? That gates C-004-17, C-004-21 and C-004-22.
6. C-004-16 (#58): the test only counts matches. Tighten it to print the matching lines and show a POST that actually woke a routine.
7. C-004-22 (#65): re-test on or after 2026-12-07 — does @build start a cloud agent on this repo?
