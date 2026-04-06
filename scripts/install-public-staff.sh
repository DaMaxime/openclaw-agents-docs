#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PACK_ROOT="$REPO_ROOT/pack/openclaw"
TARGET_OPENCLAW_HOME="${1:-$HOME/.openclaw}"
BACKUP_DIR="$TARGET_OPENCLAW_HOME/.backup-public-staff-$(date +%Y%m%d%H%M%S)"

mkdir -p "$TARGET_OPENCLAW_HOME"

backup_if_exists() {
  local path="$1"
  if [ -e "$path" ]; then
    mkdir -p "$BACKUP_DIR"
    mv "$path" "$BACKUP_DIR/"
  fi
}

copy_dir() {
  local source_dir="$1"
  local target_dir="$2"
  backup_if_exists "$target_dir"
  mkdir -p "$(dirname "$target_dir")"
  cp -R "$source_dir" "$target_dir"
}

copy_dir "$PACK_ROOT/agents" "$TARGET_OPENCLAW_HOME/agents"
copy_dir "$PACK_ROOT/workspace" "$TARGET_OPENCLAW_HOME/workspace"
copy_dir "$PACK_ROOT/workspace-sage" "$TARGET_OPENCLAW_HOME/workspace-sage"
copy_dir "$PACK_ROOT/workspace-arsene" "$TARGET_OPENCLAW_HOME/workspace-arsene"
copy_dir "$PACK_ROOT/workspace-forge" "$TARGET_OPENCLAW_HOME/workspace-forge"
copy_dir "$PACK_ROOT/workspace-librarian" "$TARGET_OPENCLAW_HOME/workspace-librarian"
copy_dir "$PACK_ROOT/workspace-juge" "$TARGET_OPENCLAW_HOME/workspace-juge"
copy_dir "$PACK_ROOT/workspace-explorer" "$TARGET_OPENCLAW_HOME/workspace-explorer"
copy_dir "$PACK_ROOT/workspace-alfred" "$TARGET_OPENCLAW_HOME/workspace-alfred"

sed "s#__OPENCLAW_HOME__#$TARGET_OPENCLAW_HOME#g" \
  "$PACK_ROOT/openclaw.public.template.json" \
  > "$TARGET_OPENCLAW_HOME/openclaw.public.template.json"

sed "s#__OPENCLAW_HOME__#$TARGET_OPENCLAW_HOME#g" \
  "$PACK_ROOT/workspace-explorer/mcp-explorer.json" \
  > "$TARGET_OPENCLAW_HOME/workspace-explorer/mcp-explorer.json"

chmod +x "$TARGET_OPENCLAW_HOME/workspace-explorer/scripts/openclaw-mcp-brave-search.sh"

echo "Public staff pack installed in $TARGET_OPENCLAW_HOME"
echo "Next:"
echo "1. Review $TARGET_OPENCLAW_HOME/openclaw.public.template.json"
echo "2. Merge it into your live openclaw.json"
echo "3. Add your own provider credentials and channel bindings"
