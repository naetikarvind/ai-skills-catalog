# Vendored Tool Source

Full upstream source for nine dev-tooling projects, copied in whole (no
`.git` history) because each one's own license permits redistribution:

| Directory | Project | License | Source | Commit |
|---|---|---|---|---|
| `llmlingua/` | LLMLingua | MIT | https://github.com/microsoft/LLMLingua | `2c6af3f` |
| `repomix/` | Repomix | MIT | https://github.com/yamadashy/repomix | `4eaffc1` |
| `markitdown/` | MarkItDown | MIT | https://github.com/microsoft/markitdown | `06dd724` |
| `browser-use/` | Browser Use | MIT | https://github.com/browser-use/browser-use | `b9e1469` |
| `awesome-mcp-servers/` | Awesome MCP Servers | MIT | https://github.com/punkpeye/awesome-mcp-servers | `d0271aa` |
| `llama-cpp/` | llama.cpp | MIT | https://github.com/ggml-org/llama.cpp | `bbad387` |
| `rea/` | REA (Reverse Engineer Anything) | MIT | https://github.com/morluto/rea | `d308d52` |
| `tokensave/` | TokenSave | MIT | https://github.com/aovestdipaperino/tokensave | `0182fa7` |
| `awesome/` | Awesome | CC0-1.0 | https://github.com/sindresorhus/awesome | `bc98e51` |

Each original `LICENSE` file is kept in its own subdirectory, unmodified.

## What this is for — and isn't

This is a **reference snapshot**, not an install mechanism. `install.sh`
does **not** copy this directory anywhere — it still registers the four
dev-tooling MCP servers (`repomix`, `browser-use`, `markitdown`, `rea`) via
`npx`/`uvx`, which fetch the current published package from npm/PyPI at
run time, not this snapshot. That keeps installs small and current.

This directory exists so the actual source is available in this repo for
offline reading, auditing, or building from (e.g. compiling `llama-cpp/`
locally), pinned to the commit shown above, next to the catalog entries and
skills that reference these projects. If you want the latest upstream
code rather than this pinned snapshot, clone the project directly instead.

## Note on the `tokensave` mismatch

`tokensave/server.json` (inside that subdirectory) names a different
canonical repo (`tokensave-dev/tokensave-cli`) than the one vendored here
(`aovestdipaperino/tokensave`) — see
[`../catalog/dev-tooling-mcp.md`](../catalog/dev-tooling-mcp.md) for why
this one isn't registered as an MCP server anywhere despite being vendored
here for reference.
