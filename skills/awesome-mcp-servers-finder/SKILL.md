---
name: awesome-mcp-servers-finder
description: Use when the user asks whether an MCP server exists for some service or capability ("is there an MCP server for X", "what MCP servers are out there for Y"). Checks punkpeye/awesome-mcp-servers, a curated list of MCP server implementations, instead of guessing from memory.
risk: low
source: custom
---

# Awesome MCP Servers Finder

`punkpeye/awesome-mcp-servers` (https://github.com/punkpeye/awesome-mcp-servers)
is a curated list of Model Context Protocol server implementations, grouped
by category (databases, cloud platforms, dev tools, browser automation,
search, etc.). It is itself just a Markdown document — not a server, nothing
to run.

## When to use

The user is looking for an existing MCP server for some service/capability
before building one from scratch, or wants a survey of what's available in
a category.

## How

1. Fetch `https://raw.githubusercontent.com/punkpeye/awesome-mcp-servers/main/README.md`.
2. Search it for the relevant category or service name.
3. Report matches with their repo links; note official vs. community/
   unofficial status where the list marks it.
4. If nothing matches, say so — don't invent a server that isn't listed.
   For a server not in this list, check the Anthropic/model provider's own
   registry too before concluding none exists.

## Notes

This list changes often; always fetch it fresh rather than relying on a
cached memory of its contents.
