---
name: repo-deep-read
description: Build a working mental model of a repository before implementation, strategy, or architecture decisions. Use when the user says read the repo, understand in depth, super analyze, before implementation, review the flow, map the architecture, or asks for repo-backed recommendations.
---

# Repo Deep Read

## Core Rule

Do not give architecture advice from vibes. Read enough of the real repository to explain how the system works, where changes belong, and what evidence supports the recommendation.

## Read Order

1. Local instructions: `AGENTS.md`, README, docs, ADRs, architecture notes, env examples.
2. Project shape: package/build files, scripts, app directories, services, tests, deploy configs.
3. Domain flow: main user paths, data model, API routes, jobs/workers, integrations, permissions.
4. Verification surface: test commands, health checks, storybook/previews, smoke scripts, CI workflows.
5. Current state: branch, dirty files, running services, known failures, recent commits if relevant.

## Analysis Pass

- Identify the core product loop in plain language.
- Map the major modules and ownership boundaries.
- Trace one or two representative flows from UI/API entrypoint to persistence/external side effects.
- Separate source-of-truth docs from stale or generated artifacts.
- Find risky areas: hidden env vars, brittle tests, duplicated business logic, thin/no coverage, deployment mismatch.

## Guardrails

- Default to read-only unless the user asks for edits.
- Do not summarize every file. Surface the structure that affects decisions.
- If the user asked a specific question, answer it after building only the necessary mental model.
- Label evidence level: inspected code, ran command, runtime checked, live endpoint checked, or memory-derived.

## Output Shape

```text
Mental model:
Key flows:
Change points:
Verification map:
Risks / gaps:
Recommended next moves:
```
