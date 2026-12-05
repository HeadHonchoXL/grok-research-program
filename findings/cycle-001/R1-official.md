# Cycle 001 — R1 official findings

Agent: R1 (run by Head Honcho)  ·  Date: 2026-12-04  ·  Questions answered: 1, 2, 3

### F-001-R1-01: Grok Bot's building blocks are skills (how) and routines (when)
- Source: https://docs.grok.com/grok-bot/skills-routines-and-automations
- Source type: official-doc
- Date seen: 2026-12-04
- Quote: "A skill is a reusable set of instructions for how to do a task. A routine tells one Bot when to run a workflow: on a schedule, or as soon as something happens in an app you use." … "Start with a one-time task. Make it reliable, save the method as a skill, and only then automate it."
- So what: each R/T role file should become a saved skill once it runs reliably by hand; routines then only say when.

### F-001-R1-02: A new routine doesn't run when created; use Test
- Source: https://docs.grok.com/grok-bot/skills-routines-and-automations
- Source type: official-doc
- Date seen: 2026-12-04
- Quote: "A new routine waits for its next scheduled time; it doesn't run when it's created. … To try it right away, use Test."
- So what: after pasting each routine, press Test once to prove it runs.

### F-001-R1-03: Grok Bot routine triggers: GitHub events cover PRs, reviews, comments, assignment and CI — not issue labels
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-04
- Quote: "GitHub | A pull request is opened, updated, merged, or closed; a review is requested, approved, or asks for changes; a comment is posted; a review thread is resolved or reopened; an issue is assigned; or CI passes or fails | Repository, one pull request, or selected users. Updates and comments need one pull request or selected users, and CI needs one pull request or one branch"
- So what: a Grok Bot routine can't wake on `needs-test`. The bridge is the webhook trigger (F-001-R1-04), an issue assignment, or a schedule.

### F-001-R1-04: Routines take webhook triggers with a URL and bearer key
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-04
- Quote: "Send an HTTP POST with that header and, optionally, a JSON body, which the Bot receives with the routine's instruction. A `200` response means the routine accepted the request"
- So what: our three workflows POST to `GROKBOT_WEBHOOK_URL` so GitHub Actions wakes Group A/B instantly.

### F-001-R1-05: Bot email trigger can wake on mail from a whole domain
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-04
- Quote: "A routine can run when mail reaches your Bot's address from senders you list, as addresses or whole domains such as `*@example.com`, or from anyone."
- So what: the inbox watcher for the GitHub verification email uses `*@github.com`.

### F-001-R1-06: Routine limits that shape the loop
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-04
- Quote: "Routines per Bot | 50 … Time between scheduled runs | At least 5 minutes … Triggers per routine | 8"
- So what: 4 + 4 roles fit easily in one bot; the 6-hour / 2-hour cadences are far inside the limits.

### F-001-R1-07: Bots work as a team, with group chats and a coordinating bot
- Source: https://grok.com/news/designing-grok-bot
- Source type: official-blog
- Date seen: 2026-12-04
- Quote: "Tools and Skills live at the account level … Memory and Routines belong to the Bot because they reflect what that particular role knows and does over time." … "Group chats provide shared context for a project or team while allowing each Bot to retain its specialized memory."
- So what: if the groups become 8 separate bots, skills (role files) are shared, but each bot keeps its own routines and memory; the repo stays the shared truth.

### F-001-R1-08: Bots share one persistent cloud computer
- Source: https://docs.grok.com/grok-bot/overview
- Source type: official-doc
- Date seen: 2026-12-04
- Quote: "Under the hood, your Bots share a persistent cloud computer with a browser, filesystem, and terminal, just like yours."
- So what: Group A and Group B bots can all work in `/workspace/grok-research-program` on the same box.

### F-001-R1-09: Grok Build Automations fire cloud agents on GitHub events, including issue labels and CI
- Source: https://docs.grok.com/build/agents-window/cloud-agent/automations
- Source type: official-doc
- Date seen: 2026-12-04
- Quote: "Grok Build Automations run cloud agents in the background, either on a schedule or in response to events from GitHub, GitLab, Slack, webhooks, Linear, and more." … "Issue label changed - When a label is added to or removed from a non-PR issue." … "Workflow run completed - When a GitHub Actions workflow run started by a `push` event finishes. Runs started by `pull_request`, `workflow_dispatch`, or `schedule` don't match"
- So what: Grok Build is the product that can react to `needs-test` directly; it's an upgrade path for Group B. Its "Workflow run completed" trigger won't match our scheduled/dispatched runs.

### F-001-R1-10: Grok Build's GitHub app connects repos; setup needs admin on both sides
- Source: https://docs.grok.com/build/agents-window/integrations/github
- Source type: official-doc
- Date seen: 2026-12-04
- Quote: "The Cursor GitHub App connects your repositories so you can use features like Cloud Agents and Bugbot. On GitHub the app is still listed as Cursor." … "Requires Grok Build admin access and GitHub org admin access."
- So what: on the new account, Ken owns everything, so he can install it right after bootstrap.

### F-001-R1-11: `@cursor` becomes `@build` on GitHub on Dec 7
- Source: https://docs.grok.com/build/agents-window/cloud-agent
- Source type: official-doc
- Date seen: 2026-12-04
- Quote: "Comment `@cursor` on a GitHub PR or issue, or `@build` on a Bitbucket PR, to kick off an agent. On GitHub, `@cursor` becomes `@build` on Dec 7, with no reinstall or reauthorization"
- So what: any comment-triggered agent in this repo should use `@build` from 2026-12-07.

### F-001-R1-12: Consumer Grok Automations run on a schedule or on email
- Source: https://grok.com/news/grok-automations
- Source type: official-blog
- Date seen: 2026-12-04
- Quote: "Describe a job once and Grok runs it on a schedule or when an email arrives, then reports back." … "Scheduled automations are available to everyone; email triggers are included with SuperGrok."
- So what: grok.com Automations don't trigger on GitHub; for this program, Grok Bot routines and Grok Build Automations are the ones that matter.

### F-001-R1-13: GitHub: events made with GITHUB_TOKEN don't start new workflow runs, except dispatch
- Source: https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/trigger-a-workflow
- Source type: official-doc
- Date seen: 2026-12-04
- Quote: "When you use the repository's `GITHUB_TOKEN` to perform tasks, events triggered by the `GITHUB_TOKEN` will not create a new workflow run, with the following exceptions: `workflow_dispatch` and `repository_dispatch` events always create workflow runs."
- So what: labels must be added by a real login (Ken's or the bot's `gh`) to fire test-dispatch; workflows chain through `gh workflow run` or the Grok Bot webhook.

### F-001-R1-14: Claude Code GitHub Actions: `@claude` mentions or any event; rejects bot actors by default
- Source: https://code.claude.com/docs/en/github-actions
- Source type: official-doc
- Date seen: 2026-12-04
- Quote: "Mention `@claude` in a pull request or issue comment to have Claude analyze code, implement changes, and push commits. You can also give the Claude Code GitHub Action a prompt to run automatically on any GitHub event." … "the Claude Code GitHub Action rejects a bot actor unless you list it in `allowed_bots`, which keeps bots from triggering Claude in a loop."
- So what: if Group B ever adds Claude's action, bot-made events need `allowed_bots`.

### F-001-R1-15: Jules scheduled tasks and the Stitch "pod" of role-scoped daily agents
- Source: https://blog.google/innovation-and-ai/technology/developers-tools/jules-proactive-updates/
- Source type: official-blog
- Date seen: 2026-12-04
- Quote: "They configured a \"pod\" of daily Jules agents using scheduled tasks, each assigned a specific role — ranging from performance tuning and security patching to accessibility improvements and increasing test coverage. This background work has made Jules one of the largest contributors to the Stitch repository"
- So what: the model for this program: fixed one-job agents on a schedule, landing work in the repo.

### F-001-R1-16: run-gemini-cli is Google's GitHub Action for Gemini CLI
- Source: https://github.com/google-github-actions/run-gemini-cli
- Source type: official-doc
- Date seen: 2026-12-04
- Quote: "A GitHub Action invoking the Gemini CLI."
- So what: a comparison point only; the page fetch returned little detail this cycle (see questions).

## Questions I couldn't answer
- Gemini Tasks (https://support.google.com/gemini/answer/17094507) and the Jules shutdown date: from an earlier session, not re-verified this cycle. No claim made.
- Claude Duet: earlier session found it has no documented GitHub integration; not re-verified this cycle.
