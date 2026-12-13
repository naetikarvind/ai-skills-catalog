#!/usr/bin/env bash
# Single-command installer for this repo's skills + portable MCP servers.
#
#   bash -c "$(curl -fsSL https://raw.githubusercontent.com/naetikarvind/ai-skills-catalog/master/install.sh)"
#
# or, from a local clone:
#
#   bash install.sh
#
set -euo pipefail

REPO_URL="https://github.com/naetikarvind/ai-skills-catalog.git"
SKILLS_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)"
if [ -d "$SCRIPT_DIR/skills" ]; then
  SRC="$SCRIPT_DIR"
else
  TMP_DIR="$(mktemp -d)"
  trap 'rm -rf "$TMP_DIR"' EXIT
  echo "==> Cloning ai-skills-catalog"
  git clone --depth 1 "$REPO_URL" "$TMP_DIR/repo"
  SRC="$TMP_DIR/repo"
fi

echo "==> Installing skills into $SKILLS_DIR"
mkdir -p "$SKILLS_DIR"
rsync -a "$SRC/skills/" "$SKILLS_DIR/"

if ! command -v claude >/dev/null 2>&1; then
  echo "==> 'claude' CLI not found on PATH — skipping MCP server registration."
  echo "    Skills were still installed. Run this script again once the CLI is available"
  echo "    to also register the MCP servers listed in mcp/servers.md."
  exit 0
fi

echo "==> Registering portable MCP servers (motionsites, onepagelove, openart, kittl, playwright)"
claude mcp add --transport http motionsites https://studio.motionsites.ai/api/mcp -s user || true
claude mcp add --transport http onepagelove https://api.onepagelove.com/mcp -s user || true
claude mcp add --transport http openart https://mcp.openart.ai/mcp -s user || true
claude mcp add --transport http kittl https://mcp.kittl.com/mcp -s user || true
claude mcp add playwright -s user -- npx -y @playwright/mcp@latest || true

echo "==> Registering dev-tooling MCP servers (repomix, browser-use, markitdown, rea)"
claude mcp add repomix -s user -- npx -y repomix --mcp || true
claude mcp add browser-use -s user -- uvx browser-use --cli-mcp || true
claude mcp add markitdown -s user -- uvx markitdown-mcp || true
claude mcp add rea -s user -- npx -y rea-agents mcp || true

if command -v python3 >/dev/null 2>&1; then
  echo "==> Registering the same 4 dev-tooling servers in Claude Desktop / Antigravity (if installed)"
  python3 "$SRC/mcp/install_desktop_servers.py" || true
else
  echo "==> python3 not found — skipping Claude Desktop/Antigravity config merge."
  echo "    Claude Code is still registered. See mcp/install_desktop_servers.py to add"
  echo "    repomix/browser-use/markitdown/rea to those apps' own config files by hand."
fi

echo
echo "==> Done."
echo "    - Skills installed to: $SKILLS_DIR"
echo "    - Two machine-specific MCP servers (aas, product-capture-mcp) were NOT"
echo "      auto-registered — see mcp/servers.md to add them with your own paths."
echo "    - Account-level plugin connectors (Figma, Vercel, Lovable, etc.) are not"
echo "      file-based and must be enabled from the client's /plugin or /mcp picker."
echo "    - Restart your Claude session to pick up the new skills and servers."
