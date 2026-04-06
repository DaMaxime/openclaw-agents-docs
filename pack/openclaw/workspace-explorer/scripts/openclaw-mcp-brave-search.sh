#!/usr/bin/env bash
set -euo pipefail

if [ -z "${BRAVE_API_KEY:-}" ]; then
  echo "BRAVE_API_KEY is required for Explorer MCP" >&2
  exit 1
fi

export BRAVE_API_KEY
exec npx -y @modelcontextprotocol/server-brave-search
