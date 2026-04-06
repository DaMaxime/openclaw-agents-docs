# Quickstart

## What This Repository Is

This repository is a public staff overlay for an existing OpenClaw install.

It gives you:

- a clean multi-agent architecture
- ready-to-copy agent prompt files
- a public config template
- a concrete Forge runtime using OpenClaude

It does not ship the OpenClaw runtime itself.

## Install

```bash
git clone https://github.com/DaMaxime/openclaw-agents-docs.git
cd openclaw-agents-docs
./scripts/install-public-staff.sh ~/.openclaw
```

The installer copies:

- `agents/`
- `workspace/`
- `workspace-sage/`
- `workspace-arsene/`
- `workspace-forge/`
- `workspace-librarian/`
- `workspace-juge/`
- `workspace-explorer/`
- `workspace-alfred/`

It also renders:

- `~/.openclaw/openclaw.public.template.json`

## After Install

1. Open `~/.openclaw/openclaw.public.template.json`
2. Merge the agent and tool sections into your real `openclaw.json`
3. Add your own model providers
4. Add your own channel bindings
5. Add `BRAVE_API_KEY` if you want Explorer MCP
6. Add `POSTGRES_URL` if you want the Forge postgres MCP

## First Test

After merging the template into your own OpenClaw config:

```bash
openclaw agent --agent forge -m "Summarize this repository"
```

That validates the cleanest concrete path in the pack:

`OpenClaw -> Arsene -> Forge -> OpenClaude`
