# C-008-64: The cursor/terraform-provider-cursor docs define a git_label trigger that watches GitHub issue labels (label_name, on_added), so the C-006-10 'label needs-test added' Automation can be written in Terraform.
- From findings: F-008-R1-69
- Sources: https://raw.githubusercontent.com/cursor/terraform-provider-cursor/main/docs/resources/platform_workflow.md
- Test kind: doc-check
- Testable here: yes
- Pass means: git_label description, issues, label_name, on_added all present

```bash test
# runs from the repo root; exit 0 = pass, anything else = fail
t="$(scripts/fetch-text.sh https://raw.githubusercontent.com/cursor/terraform-provider-cursor/main/docs/resources/platform_workflow.md)"
ok=0
if grep -qF -- 'Trigger when a label is added to or removed from a GitHub pull request or issue.' <<<"$t"; then echo 'found: Trigger when a label is added to or removed from a GitHub pu'; else echo 'MISSING: Trigger when a label is added to or removed from a GitHub pu'; ok=1; fi
if grep -qF -- '`issues` (Boolean) Watch issue labels.' <<<"$t"; then echo 'found: `issues` (Boolean) Watch issue labels.'; else echo 'MISSING: `issues` (Boolean) Watch issue labels.'; ok=1; fi
if grep -qF -- '`label_name` (String) Case-insensitive label name filter.' <<<"$t"; then echo 'found: `label_name` (String) Case-insensitive label name filter.'; else echo 'MISSING: `label_name` (String) Case-insensitive label name filter.'; ok=1; fi
if grep -qF -- '`on_added` (Boolean) Fire when a label is added.' <<<"$t"; then echo 'found: `on_added` (Boolean) Fire when a label is added.'; else echo 'MISSING: `on_added` (Boolean) Fire when a label is added.'; ok=1; fi
exit $ok
```

