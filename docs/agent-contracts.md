# Agent Contracts

## Shared Design Principles

- Every agent has a narrow primary responsibility.
- Ownership is explicit.
- Escalation rules are explicit.
- Side effects are constrained by role.
- Runtime privileges are not shared blindly.

## Delegation Rules

- `Sage` may route execution to `Arsene`.
- `Arsene` may route work to specialists.
- Specialists return to `Arsene`, not to each other.
- `Juge` reviews risk, not style.
- `Librarian` curates durable knowledge, not active tasks.
- `Explorer` informs strategy, it does not execute.

## Review Policy

- Low-risk work can ship without a formal review gate.
- Medium-risk work may request review.
- High-risk work should require `Juge`.

## Scope Policy

- Builders operate inside an approved write scope.
- Knowledge agents operate inside documentation and memory scope.
- Signal agents operate inside intake and scoring scope.
- If the real fix exceeds scope, the agent returns for re-briefing.

## Public Documentation Policy

Only stable agent doctrine belongs in public documentation.

The following stay private:

- runtime state
- session history
- delivery queue details
- secrets and credentials
- project-specific delivery notes
