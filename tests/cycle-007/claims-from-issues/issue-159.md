# C-007-43: Running Cursor's Terraform provider from the box with Ken's personal grok_ API key and scope 'user' creates a Grok Build Automation with an 'Issue label changed' (needs-test) trigger on HeadHonchoXL/grok-research-program, with no browser sign-in.
- From findings: F-007-R1-31, F-007-R1-32, F-007-R2-39
- Sources: https://docs.grok.com/build/agents-window/cloud-agent/automations, https://docs.grok.com/build/agents-window/account/enterprise/service-accounts, https://github.com/cursor/terraform-provider-cursor
- Test kind: agent
- Testable here: needs-grokbot-ui
- Pass means: Ken creates a personal API key (grok.com/dashboard) and saves it for the box. `terraform apply` of one cursor_platform_workflow (scope user, issue-label trigger) succeeds, and adding needs-test to a test issue starts a cloud agent. FAIL = auth error or 'service account required'. Needs Premium+ (F-007-R1-38). Unblocks C-006-10 (#121).

