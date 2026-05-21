---
name: skill-crystallizer
description: Turn repeated workflows, project lessons, operating preferences, and domain patterns into compact reusable Codex skills. Use when the user says convert this to a skill, make this reusable, remember this workflow as a skill, create a Codex skill, improve my skills, or distill lessons into triggers and procedures.
---

# Skill Crystallizer

## Core Rule

A good skill changes future agent behavior at the moment it matters. Capture triggers, boundaries, workflow, and verification; omit history that does not guide action.

## Workflow

1. Identify concrete trigger phrases and situations.
2. Extract the behavior that should happen automatically next time.
3. Define hard boundaries: no-touch files, approval needs, safety limits, source-of-truth rules, verification gates.
4. Decide resource shape:
   - `SKILL.md` only for concise procedural guidance
   - `references/` for longer docs loaded on demand
   - `scripts/` only when deterministic repeated automation is needed
   - `assets/` only for reusable templates or media
5. Create or update the skill using the local skill-creator workflow when available.
6. Validate frontmatter and naming.
7. Forward-test with a realistic prompt when the skill is subtle or high-impact.

## Writing Rules

- Put all trigger information in the YAML `description`.
- Keep `SKILL.md` lean and imperative.
- Prefer workflows and decision rules over motivational prose.
- Do not create README, changelog, installation guide, or extra docs unless the skill actually needs them.
- Include verification and failure behavior.

## Location Rule

For user-global custom skills on this Windows machine, prefer `C:\Users\nacho\.agents\skills` unless the user requests a repo-local skill or a different Codex skill root. Stage drafts in the workspace first when sandbox permissions require it, then copy after approval.

## Output Shape

```text
Skill name:
Trigger description:
Core workflow:
Guardrails:
Validation:
Install/update path:
```
