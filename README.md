# AI Skills & Connectors Catalog — UI/UX, React, Backend, Dev Tooling

A catalog **and installer** for Claude Code skills and MCP connectors
relevant to UI/UX design, React component libraries, backend frameworks, and
a handful of general dev-tooling MCP servers.

## Install — single command

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/naetikarvind/ai-skills-catalog/master/install.sh)"
```

or, from a local clone:

```bash
git clone https://github.com/naetikarvind/ai-skills-catalog.git
cd ai-skills-catalog
bash install.sh
```

This single command installs every skill in `skills/` into
`~/.claude/skills/` **and** registers every portable MCP server below
(general-purpose ones plus the four dev-tooling ones) with the `claude`
CLI, in one run. Restart your Claude session afterward to pick them up.

## What's actually in this repo

- **`skills/`** — 70 skills vendored **in full**: most carry a
  `metadata.github-repo` frontmatter pointer to a public, permissively
  licensed source repo (`emilkowalski/skills`, `sickn33/agentic-awesome-skills`,
  `pbakaus/impeccable`, `microsoft/playwright-cli` — all MIT or Apache-2.0,
  checked at each repo's own root `LICENSE`), two carry an explicit
  `license: MIT` field directly in their own frontmatter, and 4 were
  originally authored for this repo. A further 13 skills on the source
  device (mostly 3D/WebGL ones, e.g. `threejs-webgl`, `react-three-fiber`)
  carry no license or attribution anywhere and stay catalog-only. See
  [`skills/README.md`](skills/README.md) for the full breakdown by source.
- **`vendored-tools/`** — full upstream source (pinned to a commit, no
  `.git` history) for the nine dev-tooling projects behind the catalog
  entries and skills above, kept as a reference snapshot rather than
  something `install.sh` copies anywhere. See
  [`vendored-tools/README.md`](vendored-tools/README.md) for the license
  and commit of each.
- **`mcp/`** — the local MCP server registrations found on the source
  device (`~/.claude.json` → `mcpServers`), with no tokens/paths included.
  [`mcp/servers.md`](mcp/servers.md) lists what's portable (auto-installed),
  what's machine-specific (template only), and what's actually an
  account-level plugin connector rather than a local server.
- **`catalog/`** — descriptions (not file copies) of every other
  skill/connector relevant to UI/UX, React, and backend work that this
  device had enabled, for reference:
  - [`catalog/ui-ux-design.md`](catalog/ui-ux-design.md)
  - [`catalog/react-component-libraries.md`](catalog/react-component-libraries.md)
  - [`catalog/backend-frameworks.md`](catalog/backend-frameworks.md)
  - [`catalog/mcp-connectors.md`](catalog/mcp-connectors.md)
  - [`catalog/dev-tooling-mcp.md`](catalog/dev-tooling-mcp.md) — repomix,
    browser-use, markitdown, rea, and a few related repos that turned out
    to be reference lists or plain libraries rather than installable servers

## Why not vendor everything?

Most of a Claude session's active connectors are live MCP connections or
account-level plugins with no portable "file" at all. Of the skills, a
small remainder carry no bundled license, no `license:` frontmatter field,
and no traceable source repo — their redistribution terms are unknown.
Bulk-copying unlicensed third-party content into a public repo isn't
something this repo does by default — only skills with a verified
permissive license (directly on the skill, or on the repo it's tracked
back to) are vendored as real files; everything else is documented, not
copied. See [`skills/README.md`](skills/README.md) for the specifics.

## Scope note

This catalog reflects what was visible on one device/account on
2026-12-12. Skill/connector availability varies by account and installed
marketplace — treat it as a snapshot to refresh periodically.
