# Cycle 005 — R1 official findings

Agent: R1  ·  Date: 2026-12-06  ·  Questions answered: Group A Q3 (doc side), Q5 (doc side), Q7, Q9, Q10 (doc side), Q12 (doc side); Group B cycle-004 Q1 (partly), Q2, Q3, Q4, Q5, Q7, Q8; Group B cycle-005 Q3 (BLOCKED, see below); issues #63, #55, #50, #48, #5 (see R4)

### F-005-R1-01: A routine webhook call past the hourly limit fails and is not retried; the page says to resend the call yourself
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "A run past either hourly limit fails with Automation run rate limit exceeded and isn't retried; rerun it yourself, or resend the webhook call."
- So what: Official backing for Q12 (test-dispatch drops a non-200 wake silently). Limits on the same page: 300 runs per hour across all routines, 200 per hour for one routine. Page last updated December 1, 2026. Answers Q12 (doc side), Group B Q4 (no automatic retry).

### F-005-R1-02: Only a 200 from the webhook means a run started; any other status means none did
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "A 200 response means the routine accepted the request: a run started, unless the routine narrows its webhook and the request didn't match. It doesn't mean the run finished; check the Bot's chat for the result. Any other response means no run started"
- So what: So test-dispatch.yml's `curl -sS -X POST` (line 65) should read the status code; a non-200 is a dropped wake. Answers Q12, and shows the C-004-16 test only counted matches rather than checking for a 200 (Group B Q9).

### F-005-R1-03: The routine-triggers page documents no coalescing or batching of webhook calls; only per-routine and global hourly caps
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Runs per hour, one routine 200"
- So what: I read the whole page (and searched its text for 'coalesc', 'batch', 'dedupe'): none appear. So batching has to happen in our workflow (C-004-20, #63), not in Grok Bot. Answers Group B cycle-004 Q4 and #63 (doc side).

### F-005-R1-04: The GitHub trigger list has 'an issue is assigned' but no issue-labeled or issue-comment event
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "A pull request is opened, updated, merged, or closed; a review is requested, approved, or asks for changes; a comment is posted; a review thread is resolved or reopened; an issue is assigned; or CI passes or fails"
- So what: Matches what Group B saw in the app (Group B Q7): no 'issue labeled' trigger exists, so a label-driven wake can only come from our workflow's webhook POST. 'A comment is posted' is listed under pull requests (Updates and comments need one pull request or selected users). Rewrite C-004-18 around ci-passed or issue-assigned.

### F-005-R1-05: GitHub, Linear, Sentry and PagerDuty triggers use apps connected to the Cursor account, not the apps a Bot uses
- Source: https://docs.grok.com/grok-bot/routine-triggers
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Sentry, and PagerDuty triggers use apps connected to your Cursor account, which are separate from the apps a Bot uses to read and post."
- So what: Why the Bot can read this repo through gh yet the trigger still needs the Cursor-account GitHub connection (Q1, Q2, C-004-17). The doc gives no way to list installs from a run.

### F-005-R1-06: The 1.4.0 changelog entry for event triggers states no rollout percentage or staged rollout
- Source: https://grok.com/product/bot/changelog
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Trigger instantly from Slack, GitHub, Origin, Microsoft Teams, Linear, Sentry, PagerDuty, Gmail, a Bot's own email inbox, and webhooks."
- So what: Q3: I searched the changelog text for '10%', 'rolling out', 'gradual' and found none, so the '10% of users' line (F-005-R2-04) is community-only. No official rollout note found. The chat doc does say of X Chat support only: 'X Chat support is rolling out gradually'.

### F-005-R1-07: Agent SDK GitHub agents: cursorAccount reuses the Cursor connection and needs no public webhook URL, GitHub App or PAT; the guide names no plan requirement
- Source: https://docs.grok.com/build/agents-window/agent-sdk/guides/github
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Connect GitHub for the repos you care about (Grok Build Settings or grok.com/dashboard ), then sign the host in with agent-sdk login . cursorAccount reuses that connection for events and API calls, so you don't need a public webhook URL, a GitHub App, or a personal access token."
- So what: Q9 / #55 (C-004-13): the path still starts with the dashboard GitHub connection, which F-004-R1-01 says doesn't install the app by itself. Searched the page for 'Premium', 'plan', 'paid': nothing, so whether it needs Premium is not stated there (the cloud-agent page does gate on a plan, F-005-R1-10). Page last updated November 23, 2026. Not usable as a wake path until the connection/install is confirmed.

### F-005-R1-08: The same guide says GitHub sends many events per PR within seconds and tells you to coalesce them per PR in your own code
- Source: https://docs.grok.com/build/agents-window/agent-sdk/guides/github
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "GitHub can send many events for one pull request within a few seconds. Coalesce them per pull request"
- So what: Direct precedent for #63 / C-004-20: Grok's own docs put batching in the receiver's code. Also 'Every wake for the same pull request resumes one session'.

### F-005-R1-09: A Bot can send an async message to another Bot, and a group chat takes two to six Bots; there is no switch to stop Bot-to-Bot messages
- Source: https://docs.grok.com/grok-bot/chat-and-collaboration
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "A Bot can send an asynchronous message to another Bot. The receiving Bot wakes, handles the request, and can reply later."
- So what: Q10 and #50 (C-004-08): handoff by message is documented, so Head Honcho could hand a Group B batch to a second Bot without a webhook. Same page: 'To keep a Bot's replies in the group, tell it there' and group chats take 'two to six Bots'. Nothing on the page says whether a routine run can create a Bot or post into a channel; I searched the docs for that and found no statement, so Group B Q2/Q8 and Q5's 'routine creates a Bot' stay unanswered by docs.

### F-005-R1-10: On GitHub the cloud-agent mention changes from @cursor to @build on Dec 7, with no reinstall
- Source: https://docs.grok.com/build/agents-window/cloud-agent
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "On GitHub, @cursor becomes @build on Dec 7, with no reinstall or reauthorization"
- So what: Q7 (C-004-22): from tomorrow an @build comment on an issue is the trigger. The page doesn't say what happens without a plan; the troubleshooting line is 'You need a plan that includes Cloud Agents: Premium and higher, Teams, Enterprise, or a legacy paid plan. Free and Plus don't include them.' (page last updated November 27, 2026), so expect a refusal or nothing without Premium+ (Group B Q5: no doc page shows the current plan from a run).

### F-005-R1-11: GITHUB_TOKEN-triggered events do not create workflow runs, except workflow_dispatch and repository_dispatch
- Source: https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "With the exception of workflow_dispatch and repository_dispatch , other GITHUB_TOKEN -triggered events do not create workflow runs at all."
- So what: Group B Q3 (C-004-10/12, #52, #54): a repository_dispatch sent by a workflow with GITHUB_TOKEN does start a run, so a batch wake can be one repository_dispatch from test-dispatch with no PAT. Labels added by GITHUB_TOKEN do not.

### F-005-R1-12: run-gemini-cli is woken by an @gemini-cli mention on an issue
- Source: https://raw.githubusercontent.com/google-github-actions/run-gemini-cli/main/README.md
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "@gemini-cli fix this issue"
- So what: Comparison tool (R1 source 6): its wake is a comment mention, like @build here, not a label.

### F-005-R1-13: Claude Code GitHub Actions documents @claude mentions and a troubleshooting entry 'CI not running on Claude's commits'
- Source: https://code.claude.com/docs/en/github-actions
- Source type: official-doc
- Date seen: 2026-12-06
- Quote: "Troubleshooting Claude not responding to @claude commands CI not running on Claude’s commits"
- So what: Comparison tool: it has the same 'bot-made commits don't start CI' problem our GITHUB_TOKEN rule causes (F-005-R1-11). Only the table of contents was quoted; I did not read the entry's text, so no claim is made from it.

## Questions I couldn't answer
- Group A Q1 (is the Cursor GitHub App installed on HeadHonchoXL/grok-research-program) and Group B cycle-005 Q3 (can a run list installs) — BLOCKED. `gh api /user/installations` from this box returned: `You must authenticate with an access token authorized to a GitHub App in order to list installations` (HTTP 403). Only github.com/settings/installations or grok.com/dashboard/integrations in a signed-in browser can show it (Ken step).
- Group A Q2, Q4, Q8 — need Ken or live Group B tests, not documents.
- Q5 'can a routine run create a Bot' and Group B Q6, Q8 (is it documented that a routine can't create a routine / post into a channel) — no official page I opened says either way (searched routine-triggers, skills-routines-and-automations, faq, chat-and-collaboration, changelog).
- Group B cycle-005 Q1/Q2 and the build-ci GH_TOKEN question — program-design choices, answered in R4.
