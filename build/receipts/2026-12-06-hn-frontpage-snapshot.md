# Receipt: hn-frontpage-snapshot

- Date: 2026-12-06 05:39 PST (America/Los_Angeles)
- Built by: HH builder routine, woken by build-ci pass on 4e16ece (build: workflow-chain)
- What shipped:
  - `scripts/hn-frontpage-snapshot.sh` — fetches `https://hacker-news.firebaseio.com/v0/topstories.json` plus the top 10 item URLs and writes `data/hn-frontpage.json` (rank, id, title, url, score)
  - `.github/workflows/hn-frontpage.yml` — hourly at :15, `workflow_dispatch`, and `workflow_call`; commits `data/hn-frontpage.json`

## Local run

```
bash scripts/hn-frontpage-snapshot.sh
wrote data/hn-frontpage.json fetched_at: 2026-12-06 05:38:35 PST
 1. [265] OpenSSH adds support for composite ML-DSA 87 / ECDSA p384
 2. [35] How Hot Are Mitochondria?
 3. [290] MAI Transcribe 2.5: The new frontier of speech recognition
 4. [1157] Joint statement from Anthropic and OpenAI on recent advances in cryptography
 5. [172] Intel confirms Hyper-Threading flaw in several CPUs
 6. [114] Minisign 2 Is Here
 7. [211] Snakes can cartwheel, hilarious new slow-motion footage shows
 8. [75] Evidence for the Tomb of Alexander the Great at Alexandria's Shallalat Gardens
 9. [225] Gaia unveils two-billion-star map of our galaxy and beyond
10. [397] The bitter lesson for agent memory
```

`scripts/validate.sh` and tests cycle-001..004: all OK, exit 0.

## Actions run

```
gh workflow run hn-frontpage.yml --ref main
```

- Run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47656192215
- Conclusion: success (13:38:51Z → 13:39:01Z, ~10 s)
- The run fetched the front page (`fetched_at: 2026-12-06 05:38:57 PST`) and pushed commit `396799b data: hn frontpage snapshot` to main.

Tested: script locally and the workflow via dispatch. The hourly schedule is untested until it fires.
