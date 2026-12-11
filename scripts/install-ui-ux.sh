#!/usr/bin/env bash
# Installs GH-hosted skills related to UI/UX design into ~/.claude/skills.
# Safe to re-run. Review before running with your own skills CLI version.
set -euo pipefail

SKILLS_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
mkdir -p "$SKILLS_DIR"

echo "==> Next.js official UI/perf skills (vercel/next.js)"
npx --yes skills add vercel/next.js --skill next-bundle-optimizer || true
npx --yes skills add vercel/next.js --skill next-cache-components-optimizer || true

echo "==> Anthropic's public skills examples (canvas-design, theme-factory, etc.)"
if [ ! -d "$SKILLS_DIR/_src/anthropic-skills" ]; then
  git clone --depth 1 https://github.com/anthropics/skills "$SKILLS_DIR/_src/anthropic-skills"
else
  git -C "$SKILLS_DIR/_src/anthropic-skills" pull --ff-only
fi

echo "==> React Bits (component registry, pulled live per-component, not cloned wholesale)"
echo "    Use the 'react-bits' skill directly in-session; it fetches the exact"
echo "    JS/TS x CSS/Tailwind variant your project needs from the live registry."

echo "Done. Restart your Claude session to pick up newly added skills."
