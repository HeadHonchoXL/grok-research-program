# Cycle 001 — T4 report

## Results
| Claim | Verdict (after T3) | One line |
| --- | --- | --- |
| C-001-01 | pass | Grok Bot routines can't wake on issue labels; Grok Build can. |
| C-001-02 | pass (doc) | Routine webhooks exist: the bridge from Actions to Grok Bot. |
| C-001-03 | pass (doc) | GITHUB_TOKEN events don't chain workflows; dispatch does. |
| C-001-04 | pass | All 3 workflows lint clean. |
| C-001-05 | pass | 5-minute minimum; press Test after creating a routine. |
| C-001-06 | pass | Use `@build` on GitHub from Dec 7. |
| C-001-07 | pass | Claude's action needs `allowed_bots` for bot-made events. |
| C-001-08 | pass | CI trigger needs one PR or one branch. |
| C-001-09 | pass | One-job roles in place (Stitch pod pattern). |
| C-001-10 | pass | gh installed. |
| C-001-11 | pass (rewritten) | Was a fail until `gh` was signed in as HeadHonchoXL; now reaches the repo from the box and from Actions. |
| C-001-12 | pass | bootstrap.sh is complete; only needs auth. |
| C-001-13 | pass | The recursive hand-off (questions carry into the next cycle) works. |
| C-001-14 | **pass (live)** | Label → Actions → `tested-pass` works on the new account. |
| C-001-16/17 | not run | Need live routines / Grok Build. |

## Safe to build on
- The workflows, scripts, label scheme and cycle hand-off all ran here.
- Design choice proven by docs: wake Grok Bot with the webhook (or issue assignment), not labels.

## Broken and why
- Nothing open. C-001-11 cleared when HeadHonchoXL signed in.

## Questions for Group A (appended to cycle-002/QUESTIONS.md)
1. After bootstrap, does C-001-14 pass live, and how long from label to `tested-pass`?
2. Is issue assignment to the bot's GitHub user a simpler wake-up for Group B than the webhook (no secrets to copy)?
3. Should C-001-11 be split into "box login" and "runner token" claims so GitHub runs don't flag a false fail?
