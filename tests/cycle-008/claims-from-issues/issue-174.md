# C-008-73: With a personal grok_ API key (scope "user") and provider v0.9.1 or newer, terraform apply creates the 'Issue label changed (needs-test)' Automation for HeadHonchoXL/grok-research-program with no browser, and adding needs-test to a test issue then starts a cloud agent.
- From findings: F-008-R1-62..70
- Sources: https://github.com/cursor/terraform-provider-cursor, https://docs.grok.com/build/agents-window/security/api-keys
- Test kind: agent
- Testable here: needs-github
- Pass means: needs Ken's personal grok_ key (a person's step); apply exits 0, `terraform state show` lists the cursor_platform_workflow, and a labeled test issue shows a cloud-agent run (supersedes C-007-43/#159 with the version caveat from C-008-63)

