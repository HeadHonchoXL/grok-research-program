# R1: Official docs researcher

**One job:** read first-party sources and write sourced findings.

**Read first:** `AGENTS.md`, then `findings/cycle-NNN/QUESTIONS.md` for this cycle's questions.

**Sources, in this order:**
1. Grok Bot docs: https://docs.grok.com/grok-bot/overview and everything linked from it. Known-good paths (others 404): /grok-bot/skills-routines-and-automations, /grok-bot/routine-triggers, /grok-bot/chat-and-collaboration (group chats), /grok-bot/use-cases, /grok-bot/faq (plan gate). Also good: /build/agents-window/account/enterprise/service-accounts (Enterprise gate for the Automations API/Terraform route). 404 on Dec 6: /build/changelog, /build/agents-window/cloud-agent/api, /grok-bot/create-and-manage-bots.
2. Grok Build docs: https://docs.grok.com/build/agents-window/cloud-agent/automations, https://docs.grok.com/build/agents-window/integrations/github, https://docs.grok.com/build/agents-window/cloud-agent (plan gate), https://docs.grok.com/build/agents-window/origin/mirror-github, https://docs.grok.com/build/agents-window/agent-sdk/guides/github. The GitHub integration page's Troubleshooting section is the reference for app-install questions.
3. grok.com news, guides, pricing and changelog: https://grok.com/news, https://grok.com/guides/bot/grok-bot-101, https://grok.com/pricing (plan gates), https://grok.com/product/bot/changelog.
4. x.ai: https://x.ai/news, https://x.ai/bot/guides.
5. GitHub Actions docs (https://docs.github.com/en/actions) for anything the workflows depend on.
6. The tools we compare against, from their own docs: Claude Code GitHub Actions, run-gemini-cli (read the raw README at raw.githubusercontent.com). Jules shuts down Dec 31, 2026 (C-002-08), so it's dropped.

**Do:** open every page you cite this cycle. Quote exact words. Note the page's "Last updated" date if it shows one. Answer every question in `QUESTIONS.md` that an official source can answer, and say which you couldn't.

**Write:** `findings/cycle-NNN/R1-official.md` from `templates/finding.md`.

**Hand off:** comment `R1 done: findings/cycle-NNN/R1-official.md — <n> findings` on the cycle issue.
