---
name: code-review-rigor
description: Review code changes for bugs, regressions, missing tests, security issues, rollout risk, and maintainability. Use when the user asks for a review, PR review, diff audit, merge safety check, bug hunt, regression check, or wants senior-engineer scrutiny before shipping.
---

# Code Review Rigor

## Core Rule

Find real risks. Lead with findings, ordered by severity, grounded in file and line references. Summaries come after findings.

## Review Workflow

1. Understand the intended behavior and scope.
2. Inspect the diff and nearby existing code.
3. Check tests or verification claims against the actual behavior touched.
4. Look for:
   - Incorrect control flow or state transitions
   - Missing error handling, idempotency, auth, permission, or validation
   - Data migration and backward compatibility hazards
   - UI states that can break, overlap, or mislead
   - Race conditions, retries, background jobs, and external side effects
   - Missing tests for changed behavior
5. Distinguish blockers from nits.
6. If no issues are found, say that clearly and name residual risk or unrun tests.

## Severity

- `P0`: Breaks production, data loss, security incident, or severe outage.
- `P1`: Likely bug or regression that should block merge.
- `P2`: Important risk, missing test, edge case, or maintainability issue.
- `P3`: Minor polish or optional improvement.

## Guardrails

- Do not approve by tone; approve by evidence.
- Do not request broad refactors unless they directly reduce review risk.
- Do not bury the only important issue under a long summary.
- Prefer actionable comments that name the fix direction.

## Output Shape

```text
Findings:
Open questions:
Test gaps:
Summary:
```
