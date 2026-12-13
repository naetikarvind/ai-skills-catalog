#!/usr/bin/env python3
"""Merge the 4 portable dev-tooling MCP servers into Claude Desktop's and
Antigravity's own mcpServers config, if those apps are installed.

Called by install.sh. Only touches a config file that already exists (an
app that isn't installed gets no new file created for it), and only adds
server names that aren't already present — nothing existing is overwritten
or removed.
"""
import json
import os
import platform

SERVERS = {
    "repomix": {"command": "npx", "args": ["-y", "repomix", "--mcp"]},
    "browser-use": {"command": "uvx", "args": ["browser-use", "--cli-mcp"]},
    "markitdown": {"command": "uvx", "args": ["markitdown-mcp"]},
    "rea": {"command": "npx", "args": ["-y", "rea-agents", "mcp"]},
}


def merge(path):
    if not os.path.isfile(path):
        print(f"    - {path}: not found, skipped")
        return
    with open(path) as f:
        data = json.load(f)
    servers = data.setdefault("mcpServers", {})
    added = [name for name in SERVERS if name not in servers]
    for name in added:
        servers[name] = SERVERS[name]
    if added:
        with open(path, "w") as f:
            json.dump(data, f, indent=2)
        print(f"    - {path}: added {', '.join(added)}")
    else:
        print(f"    - {path}: all 4 already present, left alone")


def candidate_paths():
    home = os.path.expanduser("~")
    system = platform.system()

    if system == "Darwin":
        yield os.path.join(home, "Library", "Application Support", "Claude", "claude_desktop_config.json")
    elif system == "Windows":
        appdata = os.environ.get("APPDATA")
        if appdata:
            yield os.path.join(appdata, "Claude", "claude_desktop_config.json")
    else:
        yield os.path.join(home, ".config", "Claude", "claude_desktop_config.json")

    # Antigravity's own MCP config (same mcpServers shape), same path on all
    # platforms observed so far.
    yield os.path.join(home, ".gemini", "antigravity", "mcp_config.json")


if __name__ == "__main__":
    for path in candidate_paths():
        merge(path)
