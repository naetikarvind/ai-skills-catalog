#!/usr/bin/env bash
# Installs/fetches GH-hosted backend framework scaffolding & skills.
# Run the npm/pip lines inside your target project, not this catalog repo.
set -euo pipefail

echo "==> Node.js backend framework scaffolds (pick one)"
cat <<'EOF'
  npm i express                        # https://github.com/expressjs/express
  npx @nestjs/cli new my-app           # https://github.com/nestjs/nest
  npm i fastify                        # https://github.com/fastify/fastify
  npm create hono@latest               # https://github.com/honojs/hono
EOF

echo "==> Python backend"
cat <<'EOF'
  pip install fastapi uvicorn          # https://github.com/fastapi/fastapi
EOF

SKILLS_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
mkdir -p "$SKILLS_DIR/_src"

echo "==> Next.js official skills useful for backend/server work (next-dev-loop)"
npx --yes skills add vercel/next.js --skill next-dev-loop || true

echo "==> Anthropic's public skills examples (general agent/backend patterns)"
if [ ! -d "$SKILLS_DIR/_src/anthropic-skills" ]; then
  git clone --depth 1 https://github.com/anthropics/skills "$SKILLS_DIR/_src/anthropic-skills"
else
  git -C "$SKILLS_DIR/_src/anthropic-skills" pull --ff-only
fi

echo "Done."
