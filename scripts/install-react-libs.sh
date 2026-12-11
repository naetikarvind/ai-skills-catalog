#!/usr/bin/env bash
# Installs/fetches GH-hosted React component library sources & skills.
# Run this INSIDE a target project directory for the npm installs to make sense.
set -euo pipefail

echo "==> npm packages (run inside your project, not this catalog repo)"
cat <<'EOF'
  npm i @radix-ui/react-dialog @radix-ui/react-dropdown-menu   # add primitives as needed
  npm i three @react-three/fiber @react-three/drei
  npm i framer-motion
  npx shadcn@latest init
EOF

SKILLS_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
mkdir -p "$SKILLS_DIR/_src"

echo "==> React Bits source (reference clone; prefer the live 'react-bits' skill for actual component pulls)"
if [ ! -d "$SKILLS_DIR/_src/react-bits" ]; then
  git clone --depth 1 https://github.com/davidhdev/react-bits "$SKILLS_DIR/_src/react-bits"
else
  git -C "$SKILLS_DIR/_src/react-bits" pull --ff-only
fi

echo "==> Next.js official skills (bundle optimizer, cache components)"
npx --yes skills add vercel/next.js --skill next-bundle-optimizer || true

echo "Done."
