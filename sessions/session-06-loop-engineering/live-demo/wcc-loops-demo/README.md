# WCC loops demo: four loops in Antigravity

A tiny cart module with three deliberate bugs, used to show four loop types in Antigravity (`agy`) on the Session 6 slide 23. Each loop does one job, with a visible check and a turn cap. Everything is local files: no secrets, no network.

## Setup (under a minute)

```bash
cd sessions/session-06-loop-engineering/live-demo/wcc-loops-demo
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
pytest -q
```

You should see `4 failed, 4 passed`. Between rehearsals, run `./scripts/reset.sh`. It restores `src/`, `tests/` and `status/` from `scripts/pristine/`, so it works before anything is committed. If you ever fix the bugs on purpose, update `scripts/pristine/` too.

## The bugs

| Where | Bug | Test that catches it |
| --- | --- | --- |
| `cheapest_items` | off-by-one: `n - 1` items returned | `test_cheapest_items_returns_n` |
| `apply_discount` | truncates instead of rounding to the nearest penny | `test_discount_rounds_to_nearest_penny` |
| `average_price`, `most_expensive` | empty cart crashes | two `..._of_empty_cart_is_zero` tests |

## The four loops

Start each in a fresh terminal tab. Say the one-line job first.

| # | Loop | Type this | Job |
| --- | --- | --- | --- |
| 1 | Manual | `Fix the off-by-one bug in src/cart.py` | You are the loop: read the diff, run `pytest -q`, decide. Three tests stay red. |
| 2 | Goal | `/goal all tests in tests/ pass, or stop after 10 turns` | The agent edits, runs pytest and repeats until green or turn 10. |
| 3 | Time-based, in session | `/schedule every 2 minutes for the next 30 minutes, read status/ci.txt and tell me when it says green` | Edit `status/ci.txt` to `green` live. Check with `/tasks`. Closing the tab ends it. |
| 4 | Persistent schedule | `/automation`, then: `every weekday at 08:00, run pytest and write the result to reports/nightly.md` | Created paused. Open the sidecar file, then resume once. It survives restarts. |

Loop 2 is the one that can overrun. If the agent is on turn 6 at 6:00 of its slot, say it is still iterating and show your recorded green run.

## What makes each loop safe

- **Stopping condition:** `/goal` has a check a machine can run (pytest) and a cap (10 turns). `AGENTS.md` makes every turn fix one failing test and write a line to `progress.md`, so the goal takes about 4 turns and you can see the spine of the run.
- **Checker:** `.agents/skills/verify/SKILL.md` is the verification skill, and `.agents/agents/checker.md` is a read-only second agent that fails the run if `tests/` was edited. Ask it to check after loop 2: `Use the checker agent to verify the work`.
- **Automation permissions:** allow `pytest` in the automation's settings. Unattended runs auto-deny anything needing approval, and the nightly run would silently do nothing.

## Layout

```
AGENTS.md                    three rules: pytest, never edit tests/, log progress
progress.md                  one line per turn
src/cart.py                  the three bugs
tests/test_cart.py           8 tests, 4 failing at the start
status/ci.txt                "pending"; change to "green" live in loop 3
reports/                     nightly.md lands here from loop 4
scripts/reset.sh             restore the starting state (from scripts/pristine/)
.agents/skills/verify/       the verification skill
.agents/agents/checker.md    the read-only checker
```

## Claude Code equivalents

| Idea | Antigravity | Claude Code |
| --- | --- | --- |
| Manual | normal prompt | normal prompt |
| Goal | `/goal <condition>` | `/goal <condition>` |
| Time-based, in session | `/schedule every 2 minutes ...` | `/loop 2m ...` |
| Persistent schedule | `/automation` | `/schedule` routine |

The same repo works in Claude Code: it reads `AGENTS.md` through a one-line `CLAUDE.md` import if you add one.

## Check before the session

The Antigravity config paths and frontmatter fields (`.agents/skills/`, `.agents/agents/`, the checker's `tools:` line) were written from the session 5 skills and the plan, not checked against the current Antigravity docs, which have changed recently. Confirm them once with `agy` before going live.
