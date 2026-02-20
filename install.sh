#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────────────────
# SuperClaude → OpenCode Installer
# Copies agents, commands, and config to your OpenCode configuration
# ─────────────────────────────────────────────────────────────────────────

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OPENCODE_DIR="${OPENCODE_CONFIG_DIR:-$HOME/.config/opencode}"

echo "╔══════════════════════════════════════════════════╗"
echo "║  SuperClaude → OpenCode Framework Installer      ║"
echo "║  20 agents · 28 commands · ready to use          ║"
echo "╚══════════════════════════════════════════════════╝"
echo ""
echo "Target directory: $OPENCODE_DIR"
echo ""

# ─── Create directories ───────────────────────────────────────────────
mkdir -p "$OPENCODE_DIR/agents"
mkdir -p "$OPENCODE_DIR/commands"

# ─── Backup existing config ───────────────────────────────────────────
if [ -f "$OPENCODE_DIR/opencode.jsonc" ]; then
  BACKUP="$OPENCODE_DIR/opencode.jsonc.backup.$(date +%Y%m%d%H%M%S)"
  cp "$OPENCODE_DIR/opencode.jsonc" "$BACKUP"
  echo "✓ Backed up existing config to: $(basename "$BACKUP")"
fi

if [ -f "$OPENCODE_DIR/AGENTS.md" ]; then
  BACKUP="$OPENCODE_DIR/AGENTS.md.backup.$(date +%Y%m%d%H%M%S)"
  cp "$OPENCODE_DIR/AGENTS.md" "$BACKUP"
  echo "✓ Backed up existing AGENTS.md to: $(basename "$BACKUP")"
fi

# ─── Copy agents ──────────────────────────────────────────────────────
echo ""
echo "Installing agents..."
AGENT_COUNT=0
for agent_file in "$SCRIPT_DIR/agents/"*.md; do
  filename=$(basename "$agent_file")
  cp "$agent_file" "$OPENCODE_DIR/agents/$filename"
  AGENT_COUNT=$((AGENT_COUNT + 1))
  echo "  ✓ $filename"
done
echo "  → $AGENT_COUNT agents installed"

# ─── Copy commands ────────────────────────────────────────────────────
echo ""
echo "Installing commands..."
CMD_COUNT=0
for cmd_file in "$SCRIPT_DIR/commands/"*.md; do
  filename=$(basename "$cmd_file")
  cp "$cmd_file" "$OPENCODE_DIR/commands/$filename"
  CMD_COUNT=$((CMD_COUNT + 1))
  echo "  ✓ $filename"
done
echo "  → $CMD_COUNT commands installed"

# ─── Copy config and AGENTS.md ────────────────────────────────────────
echo ""
echo "Installing configuration..."
cp "$SCRIPT_DIR/opencode.jsonc" "$OPENCODE_DIR/opencode.jsonc"
echo "  ✓ opencode.jsonc"

cp "$SCRIPT_DIR/AGENTS.md" "$OPENCODE_DIR/AGENTS.md"
echo "  ✓ AGENTS.md"

# ─── Summary ──────────────────────────────────────────────────────────
echo ""
echo "═══════════════════════════════════════════════════"
echo " Installation complete!"
echo ""
echo " $AGENT_COUNT agents  → $OPENCODE_DIR/agents/"
echo " $CMD_COUNT commands → $OPENCODE_DIR/commands/"
echo " Config     → $OPENCODE_DIR/opencode.jsonc"
echo " Reference  → $OPENCODE_DIR/AGENTS.md"
echo ""
echo " Next steps:"
echo "   1. Review opencode.jsonc and adjust model/permissions"
echo "   2. Uncomment MCP servers you want to enable"
echo "   3. Run 'opencode agent list' to verify agents"
echo "   4. Try '/analyze src/' or '/research <topic>'"
echo "═══════════════════════════════════════════════════"
