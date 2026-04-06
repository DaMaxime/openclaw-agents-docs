# Forge + OpenClaude

## What Forge Actually Is

Forge is not a generic chat agent.

Forge is a leaf builder:

- receives a scoped brief
- reads the real code
- edits surgically
- verifies locally
- returns evidence

## Runtime Split

The architecture is deliberately split:

- `OpenClaw` orchestrates
- `Arsene` decides when build work should happen
- `Forge` is the builder identity
- `OpenClaude` is the concrete runtime used by Forge for implementation

## Why This Matters

This keeps the builder runtime concrete instead of vague.

Forge is not “some coder agent”.
Forge is a specific execution surface with:

- a launcher contract
- MCP support
- non-interactive prompts
- explicit verification rules

## Public Files

- [`pack/openclaw/workspace-forge/OPENCLAUDE.md`](../pack/openclaw/workspace-forge/OPENCLAUDE.md)
- [`pack/openclaw/workspace-forge/mcp-forge.json`](../pack/openclaw/workspace-forge/mcp-forge.json)
- [`pack/openclaw/workspace-forge/AGENTS.md`](../pack/openclaw/workspace-forge/AGENTS.md)

## Basic Flow

```text
Operator -> Sage -> Arsene -> Forge
Forge -> OpenClaude runtime -> local verification -> Arsene
```

## MCP Surface

The public Forge pack includes:

- `github` MCP
- `postgres` MCP via `POSTGRES_URL`

That keeps the builder useful without shipping secrets.
