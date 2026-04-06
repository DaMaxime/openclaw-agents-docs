# OpenClaw Staff Pack

Public, clean, and concrete OpenClaw staff architecture.

This repo is not a dump of a private `.openclaw` folder.
It is a curated pack you can download, inspect, and adapt:

- agent doctrine
- routing architecture
- OpenClaw config template
- Forge + OpenClaude runtime notes
- installable public overlay for an existing OpenClaw setup

It intentionally excludes:

- product projects
- private notes
- personal memory
- runtime logs and state
- credentials, tokens, and local secrets

## Topology

```mermaid
flowchart TD
    Operator[Operator] --> Sage[Sage<br/>Chief of Staff]
    Sage --> Arsene[Arsene<br/>Executive PM]
    Sage --> Alfred[Alfred<br/>Support Ops]
    Arsene --> Forge[Forge<br/>Builder via OpenClaude]
    Arsene --> Librarian[Librarian<br/>Knowledge]
    Arsene --> Juge[Juge<br/>Quality Gate]
    Arsene --> Explorer[Explorer<br/>Signal Radar]
```

## Why This Is Concrete

- You can download the staff pack under [`pack/openclaw`](pack/openclaw)
- You get a public OpenClaw config template: [`openclaw.public.template.json`](pack/openclaw/openclaw.public.template.json)
- You get actual agent prompt files under [`pack/openclaw/agents`](pack/openclaw/agents)
- You get a simple installer: [`install-public-staff.sh`](scripts/install-public-staff.sh)
- You get specific Forge runtime docs showing how OpenClaw delegates build work to OpenClaude

## Quick Start

```bash
git clone https://github.com/DaMaxime/openclaw-agents-docs.git
cd openclaw-agents-docs
./scripts/install-public-staff.sh ~/.openclaw
```

Then:

1. Review `~/.openclaw/openclaw.public.template.json`
2. Merge the public staff config into your own `openclaw.json`
3. Add your provider keys and optional MCP env vars
4. Start from an existing OpenClaw runtime

## Pack Contents

- [Quickstart](docs/quickstart.md)
- [Forge + OpenClaude](docs/forge-openclaude.md)
- [Public Pack Overview](docs/public-pack.md)
- [Topology](docs/topology.md)
- [Agent Contracts](docs/agent-contracts.md)
- [Runtime Surfaces](docs/runtime-surfaces.md)

## Agents

- [Sage](docs/agents/sage.md)
- [Arsene](docs/agents/arsene.md)
- [Forge](docs/agents/forge.md)
- [Librarian](docs/agents/librarian.md)
- [Juge](docs/agents/juge.md)
- [Explorer](docs/agents/explorer.md)
- [Alfred](docs/agents/alfred.md)

## Core Rules

- one operator-facing interface
- one execution orchestrator
- specialists do not hand work to each other directly
- Forge is a leaf builder running through OpenClaude
- review is risk-based
- public doctrine stays clean, runtime state stays private
