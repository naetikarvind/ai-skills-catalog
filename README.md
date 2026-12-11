# AI Skills & Connectors Catalog — UI/UX, React, Backend

A curated catalog of Claude Code skills and MCP connectors relevant to:

- **UI/UX design** — visual design, design systems, accessibility, motion
- **React component libraries** — React Bits, Radix, React Three Fiber, shadcn/ui
- **Backend frameworks** — API design, DDD/CQRS, Java/Spring, serverless platforms

This is a reference + install-script repo, not a dump of private session
state. It does two things:

1. **Catalogs** what's already available as a Claude Code skill or MCP
   connector in these three domains (`catalog/*.md`), so you know what you
   already have without re-discovering it each session.
2. **Installs** the subset of these that are genuinely GitHub-hosted and
   cloneable/`npx skills add`-able (`scripts/*.sh`) — most plugin-bundled
   skills and MCP connectors aren't files to fetch; they're already live if
   the matching plugin/connector is enabled.

## Contents

- [`catalog/ui-ux-design.md`](catalog/ui-ux-design.md)
- [`catalog/react-component-libraries.md`](catalog/react-component-libraries.md)
- [`catalog/backend-frameworks.md`](catalog/backend-frameworks.md)
- [`catalog/mcp-connectors.md`](catalog/mcp-connectors.md)
- [`scripts/install-ui-ux.sh`](scripts/install-ui-ux.sh)
- [`scripts/install-react-libs.sh`](scripts/install-react-libs.sh)
- [`scripts/install-backend.sh`](scripts/install-backend.sh)

## Usage

```bash
# Review a script before running it — these clone repos and run npx/npm/pip.
cat scripts/install-ui-ux.sh
bash scripts/install-ui-ux.sh
```

```bash
bash scripts/install-react-libs.sh
bash scripts/install-backend.sh
```

## Why not just dump "everything installed"?

Most of what's active in a given Claude Code session (connector auth,
deferred MCP tool schemas, plugin internals) is session/runtime state, not a
portable file. It can't be meaningfully "put in a repo," and copying it out
would mostly mean exposing session/auth internals for no benefit. What *is*
portable and useful is cataloged here: skill names + what they do, plus
real GitHub sources for the pieces that are actually clone/install-able.

## Scope note

This catalog reflects what was visible in one Claude Code session on
2026-12-11. Plugin/skill availability varies by account and installed
marketplace — treat the catalog files as a snapshot to refresh periodically,
not a permanent inventory.
