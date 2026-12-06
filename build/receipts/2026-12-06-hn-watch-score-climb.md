# Receipt: hn-watch-score-climb

- Commit: db8b9f0 `build: hn-watch-score-climb (script + dispatch input)`
- What: `scripts/hn-diff.sh` now also flags top-10 stories whose score rose by the climb threshold since the previous snapshot; `hn-frontpage.yml` has a `climb_threshold` dispatch input (default 100).
- Command: `gh workflow run hn-frontpage.yml -f climb_threshold=1`
- Actions run: https://github.com/HeadHonchoXL/grok-research-program/actions/runs/47659139626 (success)
- HN watch comment with Climbing section: https://github.com/HeadHonchoXL/grok-research-program/issues/70#issuecomment-7458754848
- Webhook to HH builder: HTTP 200 (from run log)

Excerpt of the comment:

```
### Climbing
- #6 Snakes can cartwheel, hilarious new slow-motion footage shows — 233 → 234 points (+1)
- #9 Gaia unveils two-billion-star map of our galaxy and beyond — 235 → 236 points (+1)
- #10 Dexterity assessment of hospital workers: prospective comparative study — 7 → 8 points (+1)
```

Result: tested, works.
