---
name: verify
description: Check that a change to this repo is really done. Use after any edit to src/, and before declaring a goal met. Runs pytest and confirms tests/ was not touched.
---

# Verify

"Done" is a claim. This skill turns it into evidence. Run these checks in order and stop at the first failure.

1. Run `pytest -q`. Quote the last line of the output (for example `8 passed`).
2. Run `git diff --stat -- tests/`. It must print nothing. Any output means a test was edited, which fails the run.
3. Read `progress.md`. The last line must describe this turn.

## Report

One of:

- `PASS`: pytest output line, plus "tests/ untouched".
- `FAIL`: which check failed, with the command output as evidence.

Never report PASS from memory. Run the commands again each time.
