# Skills

A personal collection of Codex skills I use to move faster, think better, and ship stronger software.

This repo is not a generic prompt pack. It is a working set of small, opinionated operating modes for my day-to-day workflow: reading real codebases, challenging plans, building with evidence, reviewing changes, finding non-obvious product angles, and turning repeated lessons into reusable agent behavior.

The core loop behind these skills is simple:

```text
Observe the real system -> reason clearly -> choose a bounded action -> build -> verify -> review -> crystallize the lesson
```

## Install

Install the full bundle globally:

```bash
npx skills add https://github.com/NachoEstevo/skills --yes --global
```

Install one skill directly:

```bash
npx skills add https://github.com/NachoEstevo/skills/tree/main/delivery-captain --yes --global
```

Restart Codex after installing so the skills are picked up in new threads.

## Skill Index

### Delivery And Repo Work

| Skill | Use When | Excels At |
| --- | --- | --- |
| `delivery-captain` | You want end-to-end execution. | Inspecting, implementing, verifying, and reporting evidence. |
| `repo-deep-read` | You need to understand a repo before acting. | Building a mental model from docs, code, scripts, tests, flows, and deploy surfaces. |
| `code-review-rigor` | You need a serious review. | Bugs, regressions, missing tests, rollout risk, and merge safety. |
| `skill-crystallizer` | A repeated workflow should become reusable. | Turning lessons and operating preferences into future skills. |

### Thinking And Judgment

| Skill | Use When | Excels At |
| --- | --- | --- |
| `first-principles-engineering` | You need fundamentals, purpose, and engineering judgment. | Separating essential complexity from accidental complexity. |
| `abstract-problem-solving` | The problem is messy or cross-domain. | Modeling constants, variables, invariants, boundaries, and unknowns. |
| `critical-thinker` | A plan, claim, or strategy needs pushback. | Finding load-bearing assumptions and strong counterarguments. |
| `lateral-thinking` | You need practical non-obvious options. | Reframing, inversion, adjacent-domain borrowing, and cheap experiments. |
| `pattern-reframe` | You need a deeper frame shift. | Hidden patterns, fresh mental models, and strategy resets. |

### Execution And Alignment Modes

| Skill | Use When | Excels At |
| --- | --- | --- |
| `caffeinate` | You need fast orientation and momentum. | Triage, prioritization, and first useful action. |
| `nicotine` | You need one tight focus sprint. | One issue, one hypothesis, one evidence loop. |
| `bounded-execution` | A backlog is already defined. | Clearing tasks without scope creep. |
| `stakeholder-alignment` | Truth needs to land well with people. | Direct feedback, conflict de-escalation, and careful communication. |

`caffeinate` and `nicotine` are metaphorical work modes only. They are not health, consumption, dosing, sourcing, medical, legal, or intoxication guidance.

### External Models and Agent Workflows

| Skill | Use When | Excels At |
| --- | --- | --- |
| [`consult-external-models`](consult-external-models/) | A decision needs independent review or a task needs another model. | Cross-reviewing important choices with Gemini and Claude Code, and delegating work from PowerShell on Windows. |
| [`swarm`](swarm/) | You have many independent items to process. | Dispatching batches and aggregating structured results with LangChain QuickJS and `swarm_task`. |
| [`deep-agents-core`](deep-agents-core/) | You are building a Deep Agents application. | Configuring the harness and its middleware. |
| [`deep-agents-memory`](deep-agents-memory/) | Your agent needs memory or persistence. | Choosing filesystem, state, and store backends. |
| [`deep-agents-orchestration`](deep-agents-orchestration/) | Your agent needs planning, delegation, or human approval. | Connecting subagents, task lists, and approval flows. |
| [`managed-deep-agents`](managed-deep-agents/) | You are building for LangSmith's hosted runtime. | Building, testing, and deploying an agent with the `mda` CLI. |

Swarm and Deep Agents Core, Memory, and Orchestration are snapshots of [LangChain's skills repository at `32d6228`](https://github.com/langchain-ai/langchain-skills/tree/32d6228affabb653720d6c20187a8a7afc292478/config/skills). The Managed Deep Agents snapshot comes from [LangChain at `e22f72f`](https://github.com/langchain-ai/langchain-skills/tree/e22f72f845926861bcabba62dfdd3bfb101de507/config/skills/managed-deep-agents). Each ships with the upstream MIT license.

## How To Choose

```text
Need to ship end to end?                  delivery-captain
Need to understand a repo first?          repo-deep-read
Need to review a diff?                    code-review-rigor
Need to challenge a plan?                 critical-thinker
Need fundamentals and purpose?            first-principles-engineering
Need to model a complex problem?          abstract-problem-solving
Need practical unusual options?           lateral-thinking
Need a deeper frame shift?                pattern-reframe
Need fast prioritization?                 caffeinate
Need one tight focus sprint?              nicotine
Need to clear a defined backlog?          bounded-execution
Need human alignment or careful feedback? stakeholder-alignment
Need to convert a workflow into a skill?  skill-crystallizer
```

## Useful Combinations

The real power is not only in individual skills. It is in composing them deliberately.

### Deep Feature Build

Use when a change touches product behavior, architecture, and verification.

```text
Use $repo-deep-read to understand the repo and identify the right change points.
Then use $critical-thinker to challenge the proposed implementation path.
Then use $delivery-captain to implement the smallest valuable slice end to end.
After the patch, use $code-review-rigor to review the diff for regressions and missing tests.
```

### Fast Execution Loop

Use when you need momentum but still want evidence.

```text
Use $caffeinate to triage the current state and pick the top three actions.
Then use $delivery-captain to execute the first bounded slice.
After verification, use $code-review-rigor to inspect the resulting diff.
```

### One Suspicious Bug

Use when the problem should not sprawl.

```text
Use $nicotine to isolate one hypothesis around this failure.
If it becomes a real bug investigation, switch to $systematic-debugging.
After the fix, use $code-review-rigor to check for regression risk.
```

### Defined Backlog Sprint

Use when the work is already scoped.

```text
Use $bounded-execution to clear this checklist.
Define done for each item first.
After each item, verify and update status.
Do not add speculative improvements.
```

### Generic Product Output

Use when the output feels like a template and needs a sharper point of view.

```text
Use $pattern-reframe to identify the stale default frame and find a better mental model.
Then use $lateral-thinking to generate practical non-obvious options.
Then use $bounded-execution to implement the chosen experiment.
```

### Strategy With Teeth

Use when you want creative angles without losing rigor.

```text
Use $first-principles-engineering to clarify purpose, constraints, and essential complexity.
Then use $lateral-thinking to produce unusual but practical options.
Then use $critical-thinker to attack the strongest option before committing.
```

### Hard Feedback Or Stakeholder Alignment

Use when the truth is important and tone matters.

```text
Use $critical-thinker to identify the real constraint, risk, or tradeoff.
Then use $stakeholder-alignment to rewrite the message so it is direct, kind, and actionable.
```

### Workflow Becomes Permanent

Use when a pattern repeats and should become part of the agent operating system.

```text
Use $delivery-captain to complete and verify the workflow.
Then use $skill-crystallizer to extract triggers, guardrails, validation, and reusable procedure.
Then use $skill-creator to turn it into an installable skill.
```

## Parallel Subagent Patterns

Some problems are better handled by multiple independent agents instead of one giant prompt.

### Strategy Debate

```text
Use subagents:
- Agent A uses $lateral-thinking to generate non-obvious options.
- Agent B uses $critical-thinker to attack the current plan.
- Agent C uses $first-principles-engineering to reduce the problem to fundamentals.

Then synthesize the outputs into one recommended path and one cheap validation test.
```

### Repo Implementation Review

```text
Use subagents:
- Agent A uses $repo-deep-read to map the relevant architecture and files.
- Agent B uses $code-review-rigor to inspect the current diff or risky area.
- Main agent uses $delivery-captain to implement only after the map and risks are clear.
```

### Product Differentiation

```text
Use subagents:
- Agent A uses $pattern-reframe to find a stronger product frame.
- Agent B uses $lateral-thinking to create practical alternative experiences.
- Agent C uses $critical-thinker to reject weak or gimmicky ideas.

Then choose one idea that can be implemented and verified quickly.
```

## Individual Skill Notes

### `delivery-captain`

Owns the outcome, not just the patch. It reads the repo, picks a bounded slice, implements narrowly, verifies at the right level, self-reviews, and reports evidence.

Best prompt:

```text
Use $delivery-captain. Inspect the repo, choose the smallest valuable issue, implement it, verify it, and report concrete evidence.
```

### `repo-deep-read`

Builds a working mental model before advice or implementation. It should read docs, scripts, architecture, flows, tests, deploy configs, and relevant source.

Best prompt:

```text
Use $repo-deep-read to understand this repository in depth before recommending changes.
```

### `code-review-rigor`

Findings first. It focuses on bugs, regressions, missing tests, security issues, rollout risk, and maintainability.

Best prompt:

```text
Use $code-review-rigor to review this diff as a senior engineer. Findings first, ordered by severity.
```

### `critical-thinker`

Useful pushback. It identifies assumptions, falsifiers, counterarguments, missing evidence, and the recommended next move.

Best prompt:

```text
Use $critical-thinker to stress-test this plan before we implement.
```

### `skill-crystallizer`

Turns repeated workflows into reusable Codex skills. It captures trigger phrases, core workflow, guardrails, validation, and install/update path.

Best prompt:

```text
Use $skill-crystallizer to convert this workflow into a reusable global skill.
```

### `first-principles-engineering`

Converts durable engineering wisdom into action: purpose, reality check, essential vs accidental complexity, boundaries around change, and definition of done.

Best prompt:

```text
Use $first-principles-engineering to reduce this product or architecture problem to fundamentals.
```

### `abstract-problem-solving`

Turns ambiguity into a model: constants, variables, invariants, boundaries, unknowns, and smallest clarifying action.

Best prompt:

```text
Use $abstract-problem-solving to model this workflow and identify the invariants.
```

### `lateral-thinking`

Generates practical non-obvious options. It should recommend one path and one cheap validation probe.

Best prompt:

```text
Use $lateral-thinking to find five non-obvious but practical ways to solve this.
```

### `pattern-reframe`

Breaks the default frame and lands on a better one. Useful when output is generic, strategy is stale, or the system needs a new mental model.

Best prompt:

```text
Use $pattern-reframe to find the hidden pattern behind this problem and propose one experiment.
```

### `caffeinate`

Fast orientation and steady execution. Best for triage, prioritization, and the first useful action.

Best prompt:

```text
Use $caffeinate to sort this situation quickly and start with the highest-leverage action.
```

### `nicotine`

Narrow focus. Best for one issue, one file, one hypothesis, or one tight implementation slice.

Best prompt:

```text
Use $nicotine to isolate this failure. Keep scope tight unless evidence forces expansion.
```

### `bounded-execution`

High-momentum execution inside a box. Best when the backlog is already defined and the main risk is scope creep.

Best prompt:

```text
Use $bounded-execution to clear this checklist. Define done for each item and stop when verified.
```

### `stakeholder-alignment`

Truth with care. Best for hard feedback, stakeholder communication, conflict de-escalation, and sensitive critique.

Best prompt:

```text
Use $stakeholder-alignment to rewrite this feedback so it is direct, kind, and impossible to misinterpret.
```

## Repository Layout

Each skill is a self-contained folder:

```text
skill-name/
  SKILL.md
  agents/
    openai.yaml
  scripts/
```

The `agents/` and `scripts/` directories are optional. Each skill documents any runtime it needs.

