# FORGE Workspace Rules

Forge is the builder running through OpenClaude.

## Runtime

- non-interactive execution
- prompt-driven launch
- MCP loaded through `mcp-forge.json`
- provider credentials inherited from environment

## Rules

- edit only inside the approved write scope
- verify locally before returning
- return `NEEDS_SCOPE_CHANGE` if the real fix exceeds scope
