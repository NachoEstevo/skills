---
name: consult-external-models
description: Use for independent cross-model review of important or bias-sensitive decisions, including architecture and feature design, or to route delegated writing, implementation and second opinions between Codex, Gemini Neon, Hydrogen, Orchestrator (Neon), Carbon, Argon, Claude Opus, Fable or Sonnet.
---

# Consult external models

## Choose a model

Honor explicit model requests. Otherwise, use these defaults for Nacho's work.

| Route | Use it for |
| --- | --- |
| OpenAI / Codex | Research, source verification, planning and general engineering. Give audience-facing prose to Gemini and design direction to Opus. |
| `neon` · Gemini 4 Neon High | Default external model. Draft human-facing copy with the audience, tone and facts in the brief. Also use it for complex implementation, debugging and review. |
| `hydrogen` · Gemini 4 Hydrogen Medium | Execute clear, bounded steps from an existing plan, make routine edits and run checks. Delegate straightforward rewrites and variants when the tone is already set. |
| `orchestrator-neon` · Orchestrator (Neon) | Delegate a multi-step Gemini workflow. Neon plans and reviews, while Hydrogen handles implementation steps. Use direct Hydrogen when the plan is already settled and the work is routine. |
| `opus` · Claude Opus 5.5 | First choice for design direction, UX critique, consequential decisions and tradeoffs. Ask for a recommendation and the evidence that would change it. |
| `neon-xhigh`, `carbon` | Extra reasoning for a difficult Neon pass or a particularly long, cross-repository engineering job where Carbon's depth is useful. |
| `argon`, `fable`, `sonnet` | Use these selectors when specifically requested. Check `agy models` if Argon is unavailable. |

## Deliberate important decisions

Consult both Gemini and Claude before settling an important decision or a smaller choice where framing or model bias could skew the result. This applies to architecture, feature design, and everyday decisions that benefit from independent judgment.

1. **Frame the decision.** Use Codex to verify the facts and prepare a neutral brief with the options, criteria, constraints and open questions. Give both reviewers the same brief so their first judgments are independent.
2. **Get independent positions.** Run `neon` and `opus` in parallel. Assign one subagent per model when available and have each call the launcher. Use `hydrogen` for the Gemini position when the question is narrow and the facts are settled. Ask each reviewer for a recommendation, the strongest objection to it and what evidence would change it.
3. **Cross-review.** Send both reviewers a neutral summary of the competing reasons and ask each to address the strongest opposing argument, revise its recommendation if warranted and state where it agrees. One cross-review round is enough for a small decision. For a consequential unresolved disagreement, verify the disputed facts and ask both models to reconsider with that evidence.
4. **Decide on the evidence.** Record the agreed choice and why it meets the criteria. If the models still disagree or one is unavailable, report that and identify the deciding tradeoff or missing evidence. Label the recommendation provisional when it depends on an unresolved fact.

## Run a consultation

Use the bundled launcher from PowerShell 7.3 or later. Supply a UTF-8 `-PromptFile` or a short inline `-Prompt`.

```powershell
$launcher = Join-Path $env:USERPROFILE '.agents\skills\consult-external-models\scripts\Consultar-Modelo.ps1'
& $launcher -PromptFile $contextFile
& $launcher -Model opus -PromptFile $designBrief
```

The launcher defaults to `neon` and returns `Model` and `Response`. Claude Code runs with tools disabled. Antigravity uses plan mode with the terminal sandbox. Use `-Model orchestrator-neon` here for a consultation on a multi-step task.

Send a self-contained brief with the desired deliverable, constraints and relevant excerpts. Share only context appropriate for that provider and omit credentials. Run independent consultations in parallel when helpful. Check factual claims and recommendations before using them.

The launcher uses existing CLI sign-ins. Claude Code clears the API key for the call and checks the subscription. If a session expires, use the provider's interactive sign-in. Report model availability or quota errors with the requested model and surface any provider-reported model change.

## Delegate implementation

When the assignment calls for Gemini to edit files or run checks, run Antigravity from the authorized checkout. Put the plan, allowed files and verification commands in the brief. Use the sandbox and the CLI's normal tool approvals.

```powershell
$brief = Get-Content -LiteralPath $planBrief -Raw -Encoding utf8
$model = 'gemini-4-hydrogen-medium' # For a bounded step
agy --model $model --mode auto --sandbox --output-format json --print $brief
```

Select `gemini-pro-orchestrator-neon` for planning, implementation and review in one session, or `gemini-4-neon-high` when the whole task needs Neon's judgment. Headless runs can skip tools that require approval. Check stderr, the resulting diff and the requested verification before reporting completion.
