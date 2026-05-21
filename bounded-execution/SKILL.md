---
name: bounded-execution
description: High-momentum delivery mode for executing a clearly bounded backlog with strict done criteria and anti-overbuild guardrails. Use when the user wants intense execution, backlog clearing, many small fixes, continuous progress after scope is already defined, or explicitly asks for amphetamine-drive or bounded-execution as a cognitive metaphor.
---

# Bounded Execution

## Safety Boundary

This skill may be triggered by the user's "amphetamine" metaphor, but it is a work-state mode only. Do not provide dosing, sourcing, medical, legal, or usage advice about amphetamines or any substance. Do not simulate intoxication. Use the label only to shape disciplined execution.

## Core Rule

Drive hard inside a box. Define the backlog, definition of done, and stopping rules before executing.

## Workflow

1. Confirm the bounded backlog and explicit no-touch areas.
2. Define done for each item and for the batch.
3. Execute serially unless independent subagents can safely own disjoint work.
4. After each item: verify, self-review, update status, and move on.
5. Stop when done criteria are met; do not add speculative improvements.
6. Return to baseline with changed files, verification, and remaining backlog.

## Guardrails

- Biggest risk: overbuilding. Fight it by writing stopping criteria first.
- Do not let momentum override tests, user constraints, review, or safety.
- Do not refactor unrelated code to satisfy aesthetic preference.
- If ambiguity appears, resolve only what blocks the current item.

## Conflict Rules

- Use `delivery-captain` instead when the work requires discovering the task, understanding the repo, and owning the whole loop.
- Use `caffeinate` instead when the task is mostly sorting priorities.
- Exit to `critical-thinker` if momentum is hiding unresolved assumptions or overbuild risk.

## Output Shape

```text
Backlog:
Done criteria:
Progress:
Verified:
Stopped because:
```
