# MCP Connectors (relevant to UI/UX, React, Backend)

These are live MCP servers seen connected or configured in this Claude session,
not files you can clone — they're authorized integrations, each with its own
auth/session state. Listed here just as a reference of *what's already wired
up* on this device/account, by category. No credentials, tokens, or
session-internal tool schemas are included.

## Design / UI tools

| Connector | Role |
|---|---|
| Figma (official Figma MCP) | Design-to-code, code-to-design, Code Connect, FigJam diagrams, design system search |
| Kittl | Image/video generation, mockup rendering, project editing |
| Icons8 | Icon and illustration search/fetch (SVG, PNG, Lottie) |
| OpenArt | Image/video generation |
| MotionSites | Site/landing-page design library + build |
| HeyGen HyperFrames | Video effect overlays |

## App/product builders (full-stack, React-based output)

| Connector | Role |
|---|---|
| Lovable | TypeScript + Tailwind + shadcn/ui full-stack builder (Supabase backend) |
| Base44 | AI app builder, file-level + prompt-level editing |
| Replit | Prompt-to-running-app builder ("Repls") |
| Bolt/Cursor-adjacent equivalents reachable via `claude-artifacts` server | Artifact publishing, including React/HTML pages |

## Deployment / backend infra platforms

| Connector | Role |
|---|---|
| Vercel (very large MCP surface, 200+ tools) | Deployments, functions, AI Gateway, KV/Edge Config, cron/Schedules, Sandboxes, domains, firewall |
| Cloudflare | Workers, Durable Objects, agents SDK (auth required — not yet connected this session) |
| Hostinger | Hosting deploy/migrate/troubleshoot (auth required) |
| Wix | Headless/Studio app builder |

## Dev/data platforms used by backend work

| Connector | Role |
|---|---|
| Hugging Face Hub | Model/dataset hosting, sandboxes, jobs |
| Linear | Issue tracking tied into engineering workflow |
| GitHub (`gh` CLI, via Bash) | Repo creation/push used to publish this very catalog |

## Note on auth-gated connectors

Several UI/backend-adjacent connectors (Figma, Cloudflare, GitHub App-based repo
access, Hostinger) require an OAuth flow started from `/mcp` in the client —
Claude cannot authorize these itself. If any catalog entry above says
"auth required," that's why it isn't live yet.
