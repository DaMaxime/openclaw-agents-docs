# Topology

## Control Plane

The staff is intentionally asymmetric.

- `Sage` owns framing, prioritization, and final synthesis.
- `Arsene` owns execution planning and specialist routing.
- Specialists stay narrow and composable.

That split keeps strategy, execution, implementation, review, and research from collapsing into one overloaded agent.

## Routing Model

1. The operator speaks to `Sage`.
2. `Sage` decides whether the ask is simple or requires execution.
3. Non-trivial execution routes to `Arsene`.
4. `Arsene` briefs one or more specialists with explicit scope.
5. Specialists return results to `Arsene`.
6. `Arsene` closes the loop and `Sage` returns the synthesis.

## Specialist Roles

- `Forge`: code and implementation
- `Librarian`: memory, archive, synthesis
- `Juge`: review and risk gate
- `Explorer`: discovery and signal intake
- `Alfred`: support operations and inbox reduction

## Why This Shape

- It avoids strategist drift inside implementation sessions.
- It prevents direct specialist-to-specialist coupling.
- It creates a clean place for quality gates.
- It keeps documentation and memory separate from execution state.
