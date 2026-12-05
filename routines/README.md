# Routines (ready to paste)

Paste each block into Head Honcho's chat as-is. Each one becomes one Grok Bot routine. Times are Pacific (America/Los_Angeles).
Replace `<owner/repo>` with the new account's repo (bootstrap prints it). The repo must be cloned on the box at `/workspace/grok-research-program` (it already is).

| Routine | File | When |
| --- | --- | --- |
| Inbox watcher (GitHub verification) | `inbox-watcher.md` | Mail to theforeman@mail.grokbot.com from *@github.com |
| Group A research cycle | `group-a-research.md` | Every 6 hours at :30 (after research-cycle.yml), plus the webhook |
| Group B test cycle | `group-b-test.md` | Every 2 hours, plus the webhook |
| Morning brief | `morning-brief.md` | Daily 7:15 AM |

Grok Bot routines can't fire on GitHub issue labels (only PR, comment, review, assign, and CI events: https://docs.grok.com/grok-bot/routine-triggers). So each group gets a schedule plus a webhook trigger, and the workflows POST to the webhook when the repo secrets `GROKBOT_WEBHOOK_URL` / `GROKBOT_WEBHOOK_KEY` are set. Ask for the webhook trigger in the same message and copy the URL and key from the routine's Webhook section.

Minimum time between scheduled runs is 5 minutes, and a new routine waits for its next scheduled time; press Test to run it right away (https://docs.grok.com/grok-bot/skills-routines-and-automations).
