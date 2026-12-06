# issue #81 C-005-10 agent test, 2026-12-06 06:10 PST
Checked .github/workflows/test-dispatch.yml at HEAD (file last changed 0694b6a, 2026-12-06 01:23 PST), step "Wake Grok Bot test group (webhook)":

```
curl -sS -X POST "$GROKBOT_WEBHOOK_URL" \
  -H "Authorization: Bearer $GROKBOT_WEBHOOK_KEY" -H "Content-Type: application/json" \
  -d "{...}"
```

No -w '%{http_code}', no --fail/--fail-with-body, no retry loop. The live run that woke this cycle (https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659009242) logged only the body: {"success":true,"runUuid":"fd8033c7-9c74-4670-9fa0-d0ab0dddfdf6"} and no HTTP status line.

Result: the fix the claim describes is not built yet, so its pass condition (log prints status; bad key fails after one retry) can't be checked. Verdict HOLD (precondition missing). Bad-key run not attempted: there is nothing to fail yet.
