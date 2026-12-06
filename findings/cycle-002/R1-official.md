# Cycle 002 — R1 official findings

Agent: R1  ·  Date: 2026-12-06  ·  Questions answered: Group A 2 (doc side), 3, 4, 8, 9; Group B 2, 4, 5

### F-002-R1-01: Grok Bot routines have a native GitHub 'issue is assigned' trigger
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "A pull request is opened, updated, merged, or closed; a review is requested, approved, or asks for changes; a comment is posted; a review thread is resolved or reopened; an issue is assigned; or CI passes or fails"
- So what: Answers Q3 / Group B Q2: assigning a claim issue to a GitHub user can wake a Group B routine with no webhook secret. Narrowing is 'Repository, one pull request, or selected users' (page last updated December 1, 2026).

### F-002-R1-02: Grok Bot GitHub triggers use the GitHub app on the Cursor account, not the Bot's connectors, and can't be narrowed by description
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Slack, GitHub, Microsoft Teams, Linear, Sentry, and PagerDuty triggers use apps connected to your Cursor account, which are separate from the apps a Bot uses to read and post."
- So what: An assignment trigger needs GitHub connected on the Cursor side for HeadHonchoXL; the page also says 'Schedules and GitHub triggers can't be narrowed this way', so the filter is repo/users only.

### F-002-R1-03: A 200 from a routine webhook means a run started, not that it finished
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "A 200 response means the routine accepted the request: a run started, unless the routine narrows its webhook and the request didn't match. It doesn't mean the run finished; check the Bot's chat for the result."
- So what: Doc side of Q2 / C-001-02. Live side: research-cycle run 47650930460 (schedule, 2026-12-06T12:44:06Z) POSTed and this Group A run fired at 12:44:16Z, about 10 s later.

### F-002-R1-04: Routine rate limits: 300 runs/hour across all routines, 200/hour per routine; over-limit runs are not retried
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "A run past either hourly limit fails with Automation run rate limit exceeded and isn't retried; rerun it yourself, or resend the webhook call."
- So what: Our webhook chains fire a handful of times per hour, far under the limit; if one is ever refused, resending the POST is the documented fix.

### F-002-R1-05: Grok Build Automations have an 'Issue label changed' GitHub trigger and bill as cloud-agent usage
- Source: https://docs.grok.com/build/agents-window/cloud-agent/automations
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Issue label changed - When a label is added to or removed from a non-PR issue."
- So what: Re-confirms C-001-17's premise (page last updated November 24, 2026). Same page: 'Automations create cloud agents and are billed based on cloud agent usage.'

### F-002-R1-06: Cloud agents & automations are a Premium ($30/mo) feature; Free and Plus don't include them
- Source: https://grok.com/pricing
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Cloud agents & automations Not included Not included Included Included Included"
- So what: Answers Q4 / Group B Q5: a fresh account needs Premium or higher before C-001-17 can be tested. Premium's card lists 'Cloud agents & automations' under 'Premium $ 30 /month'.

### F-002-R1-07: A Grok Build Automation can be started by webhook and returns the cloud agent's ID
- Source: https://docs.grok.com/build/agents-window/cloud-agent/automations
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "When a cloud agent starts, the 200 response includes its ID as backgroundComposerId ."
- So what: If Group B ever needs a code-changing cloud agent, test-dispatch.yml can POST to an Automation webhook (body field 'context' becomes the prompt) instead of relying on the label trigger.

### F-002-R1-08: Grok Build 'Workflow run completed' trigger ignores runs started by workflow_dispatch or schedule
- Source: https://docs.grok.com/build/agents-window/cloud-agent/automations
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Workflow run completed - When a GitHub Actions workflow run started by a push event finishes. Runs started by pull_request , workflow_dispatch , or schedule don't match"
- So what: Our three workflows run on schedule, issues and workflow_dispatch, so this trigger would never fire for them; use Issue label changed or a webhook.

### F-002-R1-09: Automation identity on GitHub: comments run as cursor, PRs as the creator's account
- Source: https://docs.grok.com/build/agents-window/cloud-agent/automations
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "GitHub comments, review approvals, and reviewer requests run as cursor . Automations that run as you open pull requests as your GitHub account."
- So what: A label added by such an automation is a GitHub App event, not GITHUB_TOKEN, so it should chain workflows (untested).

### F-002-R1-10: @cursor becomes @build on GitHub on Dec 7 (re-verified)
- Source: https://docs.grok.com/build/agents-window/cloud-agent
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "On GitHub, @cursor becomes @build on Dec 7, with no reinstall or reauthorization"
- So what: C-001-06 still holds the day before the switch; any template that says @cursor should say @build from tomorrow.

### F-002-R1-11: GITHUB_TOKEN events don't start workflows, except workflow_dispatch and repository_dispatch (re-verified)
- Source: https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/trigger-a-workflow
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "events triggered by the GITHUB_TOKEN will not create a new workflow run, with the following exceptions: workflow_dispatch and repository_dispatch events always create workflow runs."
- So what: Unchanged; our chaining design (gh workflow run + webhook) stays correct.

### F-002-R1-12: GitHub disables scheduled workflows in public repos after 60 days without activity
- Source: https://code.claude.com/docs/en/github-actions
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "GitHub runs scheduled workflows only from the default branch and, in public repositories, disables the schedule after 60 days without repository activity."
- So what: grok-research-program is PUBLIC and research-cycle.yml / daily-summary.yml are cron workflows; the daily-summary commit keeps the repo active, so the timers survive as long as that keeps committing.

### F-002-R1-13: Claude Code's action rejects bot actors unless allowed_bots lists them (re-verified)
- Source: https://code.claude.com/docs/en/github-actions
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "on every event, the Claude Code GitHub Action rejects a bot actor unless you list it in allowed_bots , which keeps bots from triggering Claude in a loop."
- So what: Same as C-001-07; comparison point only.

### F-002-R1-14: run-gemini-cli documents event and schedule triggers plus @gemini-cli mentions
- Source: https://raw.githubusercontent.com/google-github-actions/run-gemini-cli/main/README.md
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "**Automation**: Trigger workflows based on events (e.g. issue opening) or schedules (e.g. nightly)."
- So what: Answers Q9 (the raw README works where the repo page fetch didn't). Its issue-triage workflow runs 'automatically or on a schedule', the same event+timer pattern we use.

### F-002-R1-15: Gemini Tasks: assign tasks and schedules in the Gemini app (consumer, not GitHub)
- Source: https://support.google.com/gemini/answer/17094507
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Assign Gemini tasks to automate complex workflows and manage schedules for ongoing tasks."
- So what: Q8 re-verified. Personal Google accounts only, 18+, not in EEA/UK/CH/Nigeria; no GitHub trigger, so not a model for this program.

### F-002-R1-16: Jules winds down on December 31, 2026; read-only after November 11, 2026
- Source: https://jules.google/docs/changelog/2026-10-29/
- Source type: official-blog
- Date seen: 2026-12-06
- Quote: "Jules will wind down on December 31, 2026. You have until November 11, 2026 to continue finishing up sessions. After November 11, 2026, we will be turning Jules to read-only until the end of the year."
- So what: Q8 re-verified: drop Jules as a comparison tool.

### F-002-R1-17: Claude Duet is a waitlisted research preview; no GitHub integration documented
- Source: https://support.claude.com/en/articles/17631495-get-started-with-claude-duet
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Claude Duet is available through a waitlist as a research preview for users on Pro, Max, and Ultra plans in the US, India, Indonesia, Brazil, and Japan."
- So what: Q8: no 'Claude Duet GitHub story' in Anthropic's own docs; GitHub repos named claude-duet are unrelated community tools.

### F-002-R1-18: Grok Bot 1.7.0 changelog: routines trigger instantly from GitHub, Origin, webhooks and more
- Source: https://grok.com/product/bot/changelog
- Source type: official-blog
- Date seen: 2026-12-06
- Quote: "Trigger instantly from Slack, GitHub, Origin, Microsoft Teams, Linear, Sentry, PagerDuty, Gmail, a Bot's own email inbox, and webhooks."
- So what: Event triggers are shipped (latest entry Dec 3, 2026), so dropping timers in favor of events is supported (feeds Group B Q6).

## Questions I couldn't answer
- Group A Q1 (live C-001-14 round trip) — answered live by Group B in cycle 002 (tests/cycle-002/T4-report.md), not by docs.
- Group A Q10 / Group B Q6 (runs/day schedule vs webhook) — a measurement, due on/after 2026-12-13 (C-001-16).
- Group A Q5–7 — community questions, see R2.
- Whether a fresh cursor.com account can create an Automation without Premium — docs say Premium; only a live sign-in can confirm (C-002-13).
