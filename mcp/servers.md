# MCP Server Configs (this device)

Local MCP server registrations found in `~/.claude.json` under `mcpServers`
(this is where Claude Code / the Claude desktop app stores direct MCP
connections — separate from the plugin-marketplace system in
`~/.claude/plugins/`). No tokens or API keys were found inline in these
entries; one local path value (a personal output directory) was found and is
intentionally **not** reproduced here — see the note on `product-capture-mcp`.

## Portable (installed automatically by `install.sh`)

These need no local file paths or secrets, so the installer registers them
directly with the `claude` CLI.

| Server | Transport | Endpoint/command |
|---|---|---|
| `motionsites` | http | `https://studio.motionsites.ai/api/mcp` |
| `onepagelove` | http | `https://api.onepagelove.com/mcp` |
| `openart` | http | `https://mcp.openart.ai/mcp` |
| `kittl` | http | `https://mcp.kittl.com/mcp` |
| `playwright` | stdio | `npx -y @playwright/mcp@latest` |
| `repomix` | stdio | `npx -y repomix --mcp` |
| `browser-use` | stdio | `uvx browser-use --cli-mcp` |
| `markitdown` | stdio | `uvx markitdown-mcp` |
| `rea` | stdio | `npx -y rea-agents mcp` |

Each of these will prompt for its own sign-in/OAuth on first use where the
service requires an account — that's expected and happens outside this repo.
The last four are general dev-tooling servers (outside the original UI/UX/
React/backend scope); see
[`../catalog/dev-tooling-mcp.md`](../catalog/dev-tooling-mcp.md) for what
each does.

### Also registered in Claude Desktop and Antigravity

The four dev-tooling servers (`repomix`, `browser-use`, `markitdown`, `rea`)
are general-purpose enough to be useful outside Claude Code too. After the
`claude mcp add` calls above, `install.sh` also runs
[`mcp/install_desktop_servers.py`](install_desktop_servers.py), which merges
those same four into:

- Claude Desktop's own config (`claude_desktop_config.json` — macOS/Windows/
  Linux paths all handled)
- Antigravity's own config (`~/.gemini/antigravity/mcp_config.json`)

only if that app's config file already exists on the machine (so an app
that isn't installed never gets a new file created for it), and only adds
server names that aren't already present — it never touches or removes an
existing entry. The other five servers above (`motionsites`, `onepagelove`,
`openart`, `kittl`, `playwright`) are Claude-Code-specific and aren't part
of this merge. See `dev-tooling-mcp.md` for why a fifth candidate
(`tokensave`) was deliberately left out of all of this.

## Machine-specific (not auto-installed — shown here as a template only)

These two reference local, machine-specific paths and are not portable
as-is. The installer skips them; add them yourself if you use the same
tools, filling in your own paths:

```bash
# aas — local Node-based MCP, points at a cached runtime + cache root specific
# to the machine it was installed on. Reinstall its own package first, then:
claude mcp add aas -- node /path/to/aas-mcp.js --cache-root ~/.cache/aas

# product-capture-mcp — a local Python package (pip/pipx installed). Needs an
# AI provider name and an output directory of your own choosing:
claude mcp add product-capture-mcp \
  -e AI_PROVIDER=openrouter \
  -e CAPTURE_OUTPUT_DIR=/absolute/path/to/your/output/dir \
  -- product-capture-mcp
```

## Account-level / plugin-managed connectors (not covered by this installer)

A large additional set of connectors — Figma, Vercel, Cloudflare, Lovable,
Base44, Replit, Hostinger, Wix, Icons8, Manifold, Naksha, and others — show up
in a live Claude session as `plugin:<name>:*` tools. These are **not** local
MCP server entries: they're enabled per-account through Claude's own plugin/
connector store (`/plugin` or `/mcp` in the client) and most require their
own OAuth sign-in. There's nothing file-based to install for these — enable
them from the client's plugin picker instead. See
[`../catalog/mcp-connectors.md`](../catalog/mcp-connectors.md) for what each
one does.
