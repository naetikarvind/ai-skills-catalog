# Vendored Skills

Every skill below is copied here in full because its license permits
redistribution — either a bundled `LICENSE` file, an explicit `license:`
field in its own `SKILL.md` frontmatter, or (for most of them) a
`metadata.github-repo` pointer in the frontmatter to the upstream repo it
was installed from, whose own root `LICENSE` was checked directly.

## By source

**[emilkowalski/skills](https://github.com/emilkowalski/skills)** (MIT) — 21 skills:
`animate`, `animate-expo`, `animation-performance`, `animation-vocabulary`,
`apple-design`, `ask-emil`, `ask-sonner`, `break-ui`, `choreograph`,
`emil-design-eng`, `find-animation-opportunities`, `fix-layout-shift`,
`gestures`, `improve-animations`, `learn-taste`, `mobile-native`,
`pick-ui-library`, `prototype`, `remove-animations`, `review-animations`,
`write-swift`

**[sickn33/agentic-awesome-skills](https://github.com/sickn33/agentic-awesome-skills)** (MIT) — 41 skills:
`api-and-interface-design`, `api-design-principles`, `api-endpoint-builder`,
`api-patterns`, `api-rate-limit-handler`, `api-security-best-practices`,
`architecture-decision-records`, `architecture-patterns`,
`auth-implementation-patterns`, `backend-architect`,
`backend-dev-guidelines`, `c4-architecture-c4-architecture`,
`canvas-design`, `codebase-design`, `composition-patterns`,
`cqrs-implementation`, `dashboard-design`, `database-design`,
`ddd-context-mapping`, `ddd-strategic-design`, `ddd-tactical-patterns`,
`design-how-build-design-system`, `design-how-token-mapping`,
`design-thinking`, `domain-driven-design`, `event-sourcing-architect`,
`event-store-design`, `graphql-schema`, `high-end-visual-design`,
`microservices-patterns`, `mobile-design`, `openapi-spec-generation`,
`radix-ui-design-system`, `saga-orchestration`, `senior-architect`,
`software-architecture`, `stitch-ui-design`, `ui-a11y`,
`ui-from-screenshot`, `ui-review`, `ui-states`, `ui-ux-pro-max`,
`write-design-md`

**[pbakaus/impeccable](https://github.com/pbakaus/impeccable)** (Apache-2.0) — 1 skill: `impeccable`

**[microsoft/playwright-cli](https://github.com/microsoft/playwright-cli)** (Apache-2.0) — 1 skill: `playwright-cli`

**No upstream repo tracked, but the skill's own frontmatter carries
`license: MIT` directly** (`metadata.author: three-agent-skills`) — 2 skills:
`r3f-best-practices`, `three-best-practices`

**Originally authored for this repo** (not third-party, see
[`../catalog/dev-tooling-mcp.md`](../catalog/dev-tooling-mcp.md)) — 4 skills:
`awesome-lists`, `awesome-mcp-servers-finder`, `llm-lingua`, `llama-cpp-local`

**70 skills total carry a verified permissive license and are vendored
here in full.**

## Not vendored — no license or attribution found

These 3D/WebGL skills carry no `github-repo` frontmatter pointer, no
bundled `LICENSE`, and no `license:` field, so their redistribution terms
are unknown:

`aframe-webxr`, `animated-component-libraries`, `babylonjs-engine`,
`blender-web-pipeline`, `lightweight-3d-effects`, `pixijs-2d`,
`playcanvas-engine`, `react-three-fiber`, `spline-interactive`,
`substance-3d-texturing`, `threejs-webgl`, `web3d-integration-patterns`

They stay **catalog-described only** (what they do, how to invoke them) —
see [`../catalog/react-component-libraries.md`](../catalog/react-component-libraries.md).
If you hold the rights to any of these and want them added with a license
attached, that's a deliberate, separate addition, not a bulk-copy.

`react-bits` is a 13th case, excluded on purpose rather than for a licensing
reason: its own `SKILL.md` instructs fetching component source live from
reactbits.dev's registry on every use, specifically because that registry
updates independently of any static copy — vendoring it would make it
stale by design.

## Install

```bash
bash ../install.sh
```

copies this whole folder into `~/.claude/skills/` (or `$CLAUDE_SKILLS_DIR`
if set).
