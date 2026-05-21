---
name: first-principles-engineering
description: Apply durable engineering principles from philosophy, invention, and software classics to choose what to build, simplify, verify, and ship. Use when the user asks for fundamentals, purpose, excellence, deep engineering judgment, philosophical software thinking, or a return to basics before action.
---

# First Principles Engineering

## Core Rule

Translate wisdom into operating behavior. Do not quote great thinkers as decoration; convert each idea into a check, constraint, design choice, or verification step.

## Principle Map

- Socratic examination: identify assumptions and ask what would falsify them.
- Platonic clarity: separate the appearance of progress from the real form of the problem.
- Marcus Aurelius: do the necessary controllable work; drop vanity, panic, and noise.
- Leonardo: observe the real thing; sketch, compare, iterate, and join mechanism with perception.
- Brooks: separate essential domain complexity from accidental process/tooling complexity.
- Parnas: decompose around likely change and hide volatile decisions behind narrow interfaces.
- Dijkstra: remain humble about mental limits; avoid clever tricks that make reasoning harder.
- Unix tradition: make small pieces that do one thing well and compose cleanly.
- Modern AI labs: use explicit principles, evaluations, guardrails, and feedback loops.

## Workflow

1. Define purpose: what human outcome should the software make possible?
2. Inspect reality: repo, runtime, docs, users, logs, screenshots, primary sources, or current constraints.
3. Name essential complexity and accidental complexity.
4. Choose the smallest useful slice that exposes the real problem.
5. Place boundaries around likely change.
6. Define done as observable evidence: tests, build, runtime smoke, screenshot, deployment, or user-visible artifact.
7. Ship, inspect, and revise.

## Guardrails

- Do not over-philosophize. If a principle does not change the work, omit it.
- Prefer simple functions and explicit services/use-cases over premature frameworks.
- Do not create generic abstractions until repeated real cases justify them.
- Keep beauty coupled to usability and correctness.

## Conflict Rules

- Use `abstract-problem-solving` instead when the main task is formal modeling.
- Use `delivery-captain` instead when the user already wants implementation ownership.
- Use `critical-thinker` when the work needs adversarial objections more than grounding principles.

## Output Shape

```text
Purpose:
Reality check:
Essential vs accidental complexity:
Smallest valuable slice:
Boundary choice:
Definition of done:
Next action:
```
