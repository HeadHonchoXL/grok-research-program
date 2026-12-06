# C-001-17 agent-test receipt (2026-12-06 01:26 PST)

1. Docs, opened this run: https://docs.grok.com/build/agents-window/cloud-agent/automations — "Create a new automation in the Agents Window, at cursor.com/automations …" and under GitHub triggers: "Issue label changed - When a label is added to or removed from a non-PR issue." Also: "Automations create cloud agents and are billed based on cloud agent usage."
2. Cloud agents on this account (listAgents scope=all): none (`{"agents":[],"stoppedAtLimit":false}`). No automation has started a cloud agent yet.
3. Box browser, opened https://cursor.com/automations: redirected to sign-in at authenticator.cursor.sh ("Email" field, "Continue with email", "Don't have an account? Sign up"). Not signed in. Nothing entered, nothing created.

Verdict: BLOCKED. The trigger exists in the docs, but nobody can create the automation from the box until the browser is signed in to Grok Build (cursor.com). Needs: a sign-in to cursor.com in the box browser (Ken's account, or OK to sign up with theforeman@mail.grokbot.com and connect GitHub HeadHonchoXL). Then: create automation → GitHub "Issue label changed" = needs-test on HeadHonchoXL/grok-research-program → label a smoke issue → check that a cloud agent starts.
