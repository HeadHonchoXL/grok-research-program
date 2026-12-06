# Receipt: chain-result-webhook

- Date: 2026-12-06 (PST)
- Item: chain-result-webhook
- Status: tested, shipped

## What changed
`.github/workflows/build-chain.yml` has a new final step, "POST chain result to HH builder webhook" (`if: always()`). After `data/chain-last.md` is written and committed, it reads the Overall line and every child row, then POSTs to `BUILD_HH_WEBHOOK_URL` (bearer `BUILD_HH_WEBHOOK_KEY`):

```json
{"event":"build-chain","parent_run_url":"...","child_run_url":"<space-separated child URLs>","conclusion":"success|failure","children":[{"workflow","run_url","conclusion"}]}
```

The HTTP status goes to the log and the job summary. The chain is scheduled every 3 hours (`15 */3 * * *`), so it now wakes the builder with no human push.

## Commands
```
git commit -m "build-chain: POST result to HH webhook [skip ci]" && git push
gh workflow run build-chain.yml
gh run watch 47658773431
gh run view 47658773431 --log | grep 'webhook HTTP status'
```

## Result
- Parent run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47658773431 — conclusion **success**
- Log: `"event": "build-chain"`, `"conclusion": "success"`, three children each `"conclusion": "success"`
- Log: `webhook HTTP status: 200`
