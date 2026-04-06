# Forge OpenClaude Runbook

## Invocation

Preferred path through OpenClaw:

```bash
openclaw agent --agent forge -m "<brief>"
```

What OpenClaw should inject:

- `OPENAI_API_KEY`
- `OPENAI_BASE_URL`
- `OPENAI_MODEL`

## OpenClaude Role

OpenClaw is the orchestrator.
OpenClaude is the concrete builder runtime used by Forge.

That split makes the architecture operational instead of hand-wavy.

## MCP

Forge expects:

- `mcp-forge.json`
- optional `POSTGRES_URL` for postgres MCP
- optional GitHub MCP support
