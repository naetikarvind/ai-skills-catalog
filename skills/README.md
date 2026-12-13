# Vendored Skills

The four skills below are copied here in full (not just described) because
each one carries its own bundled `LICENSE`/`LICENSE.txt` that explicitly
permits redistribution (MIT or Apache-2.0), with the original notice kept
intact:

| Skill | License | Source |
|---|---|---|
| `canvas-design` | Apache-2.0 | Anthropic's public skills examples — https://github.com/anthropics/skills |
| `theme-factory` | Apache-2.0 | Anthropic's public skills examples — https://github.com/anthropics/skills |
| `design-how-build-design-system` | MIT | bundled with the skill, author Arlan Marat |
| `design-how-token-mapping` | MIT | bundled with the skill, author Arlan Marat |

## Why not every skill on the device?

This device had ~80 other skills active (`react-bits`, `radix-ui-design-system`,
`backend-architect`, `api-design-principles`, and most of the rest cataloged
in `../catalog/`). None of them ship a license file or any author/source
attribution, so their redistribution terms are unknown. Copying unlicensed
third-party content into a new public repo isn't something this repo does —
so those stay as **catalog descriptions only** (what they do, how to invoke
them), not vendored file copies. If you hold the rights to any of them and
want them added here with a license attached, that's a deliberate, separate
addition — not something to bulk-copy by default.

`react-bits` specifically is designed to *never* be vendored statically: its
own `SKILL.md` instructs fetching component source live from
reactbits.dev's registry on every use, specifically because the registry
updates independently of any static copy.

## Originally-authored skills (dev tooling)

The four below are **not vendored third-party content** — they're skills
written from scratch for this repo that teach how to use a tool, so the
licensing question above doesn't apply to them the same way (no third-party
code is copied; each just documents install/usage of the named project):

| Skill | Wraps |
|---|---|
| `awesome-lists` | sindresorhus/awesome — finds a curated resource list for a topic |
| `awesome-mcp-servers-finder` | punkpeye/awesome-mcp-servers — finds an existing MCP server for a service |
| `llm-lingua` | microsoft/LLMLingua — prompt compression via the `llmlingua` pip package |
| `llama-cpp-local` | ggml-org/llama.cpp — build/run local LLM inference + an OpenAI-compatible server |

None of these four are MCP servers themselves (see
[`../catalog/dev-tooling-mcp.md`](../catalog/dev-tooling-mcp.md) for why);
packaging them as skills was the way to make them usable from a Claude
session at all.

## Install

```bash
bash ../install.sh
```

copies this whole folder into `~/.claude/skills/` (or `$CLAUDE_SKILLS_DIR` if
set).
