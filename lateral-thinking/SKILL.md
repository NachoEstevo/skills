---
name: lateral-thinking
description: Generate non-obvious but practical options by reframing the problem, inverting assumptions, borrowing from adjacent domains, and converting creative ideas into testable next actions. Use when the user asks for lateral thinking, non-generic angles, alternative strategies, creative product/architecture options, or says they want unusual but useful ideas before deciding, including older sideways prompts.
---

# Lateral Thinking

## Core Rule

Creativity is only useful if it changes what gets built, tested, removed, or decided. Produce surprising options, then ground them in constraints, evidence, and a concrete next action.

## Workflow

1. Name the current frame: outcome, audience, constraints, existing default plan, and what success would look like.
2. Generate reframes from at least three lenses:
   - Inversion: what would make this fail, and what is the opposite move?
   - Constraint removal: what would change if time, budget, team, stack, or UI surface were different?
   - Adjacent domain: how would a marketplace, game, operating system, studio, lab, or concierge solve it?
   - User emotion: what fear, desire, status signal, or friction is really driving the workflow?
   - Mechanism shift: what can become event-driven, visual, automated, collaborative, or evidence-backed?
3. Convert the best reframes into concrete options with tradeoffs.
4. Recommend one path and one cheap validation probe.

## Guardrails

- Do not treat novelty as value. Reject ideas that do not improve the user outcome.
- Respect explicit user constraints, repo conventions, budgets, and no-touch boundaries.
- Avoid long idea lists. Favor 3 to 5 high-quality angles.
- End with decisions, risks, and the next experiment.

## Conflict Rules

- Use `pattern-reframe` instead when the user asks for meaning, paradigm shifts, hidden patterns, or a deliberately stranger lens.
- Use `abstract-problem-solving` instead when the problem needs a model more than options.
- Use `critical-thinker` after this skill when an option is attractive but unproven.

## Output Shape

Use this shape unless the user asks otherwise:

```text
Current frame:
Non-obvious angles:
Practical options:
Recommendation:
Fast validation:
```
