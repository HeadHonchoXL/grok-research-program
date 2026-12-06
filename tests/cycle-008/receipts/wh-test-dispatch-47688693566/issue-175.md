# C-008-74: After Dec 7, an '@build' comment on an issue in HeadHonchoXL/grok-research-program starts a Grok Build cloud agent with no reinstall, if the Cursor GitHub App is installed on the repo.
- From findings: F-008-R1-60, F-008-R1-72, F-008-R2-60
- Sources: https://docs.grok.com/build/agents-window/cloud-agent, https://x.com/CursorHQ/status/2129437338648433080
- Test kind: agent
- Testable here: needs-github
- Pass means: Ken confirms the App is installed at github.com/settings/installations (gh api /user/installations is HTTP 403), then a comment containing '@build' on a throwaway issue produces an agent run

