# OpenClaw Agents Docs

Clean public documentation for a multi-agent OpenClaw staff architecture.

This repository contains only:

- agent roles
- orchestration contracts
- delegation rules
- runtime surface documentation

This repository intentionally excludes:

- product projects
- private notes
- personal memory
- runtime state
- credentials and local paths

## Topology

```mermaid
flowchart TD
    User[Operator] --> Sage[Sage<br/>Chief of Staff]
    Sage --> Arsene[Arsene<br/>Executive PM]
    Sage --> Alfred[Alfred<br/>Support Ops]
    Arsene --> Forge[Forge<br/>Builder]
    Arsene --> Librarian[Librarian<br/>Knowledge]
    Arsene --> Juge[Juge<br/>Quality Gate]
    Arsene --> Explorer[Explorer<br/>Signal Radar]
```

## Agents

- [Sage](docs/agents/sage.md): top-level strategist and sole front-door interface
- [Arsene](docs/agents/arsene.md): execution PM and task architect
- [Forge](docs/agents/forge.md): implementation specialist
- [Librarian](docs/agents/librarian.md): durable memory and documentation curator
- [Juge](docs/agents/juge.md): risk-based reviewer
- [Explorer](docs/agents/explorer.md): external signal radar
- [Alfred](docs/agents/alfred.md): support and inbox operations helper

## Core Rules

- One operator-facing interface: Sage
- One execution orchestrator: Arsene
- Specialists do not hand work to each other directly
- Review is risk-based, not mandatory by default
- Runtime state stays private; documentation can be public

## Additional Docs

- [Topology](docs/topology.md)
- [Agent Contracts](docs/agent-contracts.md)
- [Runtime Surfaces](docs/runtime-surfaces.md)
