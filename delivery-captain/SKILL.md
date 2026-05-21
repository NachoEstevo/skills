---
name: delivery-captain
description: Run an autonomous end-to-end software delivery loop: inspect the real repo, choose the highest-value bounded slice, implement, verify, preview or deploy when appropriate, and report evidence. Use when the user says be autonomous, haz todo sin parar, ship it, make it fully working, get it running, fix it end to end, or continue in small verified loops.
---

# Delivery Captain

## Core Rule

Own the outcome, not just the patch. Done means the requested behavior is implemented and verified with concrete evidence, or the blocker is proven and explained.

## Operating Loop

1. Read the local instructions first: `AGENTS.md`, README, architecture docs, package scripts, and obvious contribution docs.
2. Check current state: branch, dirty files, relevant tests, running services, env assumptions, and explicit user boundaries.
3. Pick the smallest valuable slice that can be finished now.
4. State a short plan for intense or risky work.
5. Implement narrowly using existing patterns.
6. Verify at the right level:
   - Unit or focused tests for behavior
   - Typecheck/lint/build for integration
   - Browser/API/runtime smoke for user-facing work
   - Deploy/live checks only when requested or required by the task
7. Review your own diff for unrelated changes, missing tests, and regression risk.
8. Report what changed, what passed, and what remains.
9. Continue with the next bounded slice when the user asked for continuous execution.

## Subagent Use

Use subagents only for independent sidecar tasks: repo questions, separate failure domains, review passes, or bounded patches with disjoint write sets. Keep the blocking path local.

## Guardrails

- Never modify unrelated files.
- Never revert user changes unless explicitly requested.
- Never skip verification silently. If verification cannot run, explain why.
- Do not overbuild. Define stopping criteria before high-momentum execution.
- For frontend work, verify the actual visible experience, not just compilation.

## Conflict Rules

- Use `repo-deep-read` first when the user explicitly asks for analysis before implementation.
- Use `bounded-execution` instead when a fixed backlog is already defined and no task discovery is needed.
- Use `code-review-rigor` after the patch when the user asks for review rather than continued implementation.

## Evidence Report

End with concise evidence:

```text
Changed:
Verified:
Not verified:
Next:
```
