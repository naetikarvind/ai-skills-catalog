# Dev-Tooling MCP Servers

A set of general developer-productivity tools, outside this repo's original
UI/UX/React/backend scope, added on request. Each has its own `server.json`
MCP manifest and is registered portably (no local paths/secrets needed).

## Portable (installed automatically by `install.sh`)

| Server | Transport | Command | What it does |
|---|---|---|---|
| `repomix` | stdio | `npx -y repomix --mcp` | Packs a local or remote codebase into a single AI-friendly file (XML/Markdown/plain text) that an LLM can read or search in one shot. |
| `browser-use` | stdio | `uvx browser-use --cli-mcp` | Lets an agent drive a real browser — fill forms, navigate, extract data — via natural-language steps. Also offers a hosted cloud transport (`https://api.browser-use.com/v3/mcp`) that needs its own API key; the stdio form used here needs none. |
| `markitdown` | stdio | `uvx markitdown-mcp` | Microsoft's document-to-Markdown converter, exposed as one MCP tool (`convert_to_markdown`) that accepts `http:`, `https:`, `file:`, or `data:` URIs. |
| `rea` | stdio | `npx -y rea-agents mcp` | "Reverse Engineer Anything" — a CLI/MCP server for reverse-engineering binaries, protocols, or file formats from an agent. Less widely known than the other three; verify before relying on it in a sensitive environment. |

These four are what `install.sh` registers with the `claude` CLI, and what's
mirrored into Claude Desktop's and Antigravity's own `mcpServers` config.

## Not MCP servers — but installed as skills instead

These were part of the same original list but aren't something you "install"
as a server. Each is instead wrapped as an originally-authored Claude Code
skill (in `../skills/`, not vendored third-party code) that documents how to
use it:

- **[awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers)** —
  a curated Markdown list of *other* MCP servers. Nothing to run.
- **[awesome](https://github.com/sindresorhus/awesome)** — the root
  "awesome lists" meta-list. Also just Markdown.
- **[LLMLingua](https://github.com/microsoft/LLMLingua)** — a Python
  *library* (`pip install llmlingua`) for compressing prompts before sending
  them to an LLM. No MCP server shipped; use it inside your own code/pipeline.
- **[llama.cpp](https://github.com/ggml-org/llama.cpp)** — a C++ inference
  engine for running LLMs locally. Built from source; not a drop-in MCP
  server (though it can expose an OpenAI-compatible HTTP server once built,
  via `llama-server`, which is a separate integration step not covered here).

## Flagged, not registered: `tokensave`

The link given for this one (`github.com/aovestdipaperino/tokensave`) cloned
fine, but that repo's own `server.json` declares its canonical source as a
**different** repository: `github.com/tokensave-dev/tokensave-cli`. That
could be the same project mirrored under two orgs, or it could be an
unrelated/copycat repo — there's no way to confirm which from the repo
content alone. It was deliberately **not** registered as an MCP server in
any client pending that verification. If you want it anyway, check
`tokensave-dev/tokensave-cli` directly before installing.
