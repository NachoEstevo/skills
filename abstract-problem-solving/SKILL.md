---
name: abstract-problem-solving
description: Reduce ambiguous, complex, or cross-domain problems into clear models, invariants, constraints, unknowns, and testable steps. Use when the user asks to solve a hard abstract problem, make sense of a messy situation, compare architectures, reason from first principles, or turn vague goals into a concrete path.
---

# Abstract Problem Solving

## Core Rule

Do not jump from confusion to implementation. Build the smallest useful model of the problem, then act on the part of the model that changes the outcome.

## Workflow

1. Define the object of reasoning: product, system, user flow, business model, architecture, bug, or decision.
2. Separate constants from variables:
   - Constants: hard constraints, facts already verified, user boundaries.
   - Variables: choices, unknowns, assumptions, adjustable scope.
3. Identify invariants: what must remain true even if implementation details change.
4. Draw boundaries: what is inside the problem, what is outside, and what interfaces matter.
5. Reduce the problem to the smallest decision or experiment that can create clarity.
6. Produce a concrete plan with verification points.

## Reasoning Tools

- Essential vs accidental complexity: keep domain complexity visible; remove tooling/process noise.
- State machine: define states, transitions, invalid states, and recovery paths.
- Contract model: define inputs, outputs, guarantees, and failure behavior.
- Cost-of-change map: identify decisions likely to change and isolate them.
- Evidence ladder: distinguish known facts, likely facts, assumptions, and guesses.

## Guardrails

- Keep abstraction connected to action. Every model must produce a next check, decision, or implementation slice.
- Do not invent generic frameworks when simple lists, tables, or diagrams are enough.
- If the model reveals missing evidence that is cheap to gather, gather it before concluding.

## Conflict Rules

- Use `first-principles-engineering` instead when the user asks for purpose, fundamentals, or philosophical engineering judgment.
- Use `repo-deep-read` first when the answer depends on an unknown repository.
- Use `critical-thinker` after the model exists and needs stress-testing.

## Output Shape

```text
Problem model:
Constants / variables:
Invariants:
Unknowns:
Smallest clarifying action:
Recommended path:
```
