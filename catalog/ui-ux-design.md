# UI / UX Design Skills

Skills available in a Claude Code session (via the Skill tool) that cover visual
design, design systems, accessibility, and UX process. Names are `plugin:skill`
where the skill ships in a plugin, or bare where it's a standalone/top-level skill.

Most of these are **already active** if the matching plugin is installed —
nothing to fetch from GitHub. The "GH source" column is filled in only where a
skill is backed by a public, independently cloneable repo (as opposed to being
bundled inside a private plugin package you already have).

## Core visual design & critique

| Skill | What it's for |
|---|---|
| `high-end-visual-design` | Polished, production-grade visual design pass |
| `apple-design` | Apple HIG-flavored visual language |
| `canvas-design` | Freeform canvas/whiteboard-style visual layout |
| `dashboard-design` | Dashboard layout and information density |
| `mobile-design` | Mobile-first UI layout conventions |
| `impeccable` | High-bar general design polish pass |
| `break-ui` / `ui-review` | Adversarial UI review — find what's broken |
| `ui-states` | Loading/empty/error/success state coverage |
| `ui-a11y` / `design:accessibility-review` | Accessibility pass (WCAG-oriented) |
| `design:design-critique` | Structured design critique |
| `design:design-system` | Design system construction |
| `design:design-handoff` | Dev handoff docs for a finished design |
| `design:user-research`, `design:research-synthesis`, `design:ux-copy` | UX research & copy |
| `ui-design-review:review` / `:polish` / `:compare` | Review/polish/A-B compare an existing UI |
| `ui-consistency:*` (finding-patterns, planning, implementing, verifying, adjusting, design, values, conventions, decisions, accessibility) | Full process for keeping a UI visually consistent across a codebase |
| `vectorlab-ux-skills:*` (ux-audit, spacing, typography, colour-palette, anti-slop, viewports, page-patterns, surfaces, forms, keyboard, icon-buttons, defaults, verbs, errors, labels, loaders, empty-states, motion, transitions, reduced-motion) | Granular UX heuristics, one skill per concern |
| `design-drift:*` (check, diff, fetch, lock) | Detects/prevents a UI drifting from an approved design lock |
| `stitch-ui-design` | Stitch-style UI composition |
| `emil-design-eng` | Design-engineering crossover patterns |

## Design systems & tokens

| Skill | What it's for |
|---|---|
| `design-how-build-design-system` | Build a design system from scratch |
| `design-how-token-mapping` | Map design tokens across tools/formats |
| `naksha:design-system`, `naksha:design-token-extractor` (agent) | Design system + token extraction |
| `naksha:brand-kit`, `naksha:brand-strategy` | Brand system work |
| `icons8:design-tokens` | Icons8-flavored token set |
| `radix-ui-design-system` | Radix Primitives-based design system patterns |

## Motion & animation

| Skill | What it's for |
|---|---|
| `animate`, `animate-expo` | General animation implementation |
| `animation-performance`, `animation-vocabulary` | Animation perf + naming conventions |
| `find-animation-opportunities`, `improve-animations`, `remove-animations` | Animation audit/cleanup trio |
| `choreograph` | Sequencing multi-element motion |
| `gestures` | Touch/pointer gesture patterns |
| `naksha:motion-design`, `icons8:motion`, `liquid-glass-motion` | More motion-specific variants |

## Figma / design-tool integration

| Skill | What it's for |
|---|---|
| `figma:figma-use`, `figma:figma-create-new-file`, `figma:figma-generate-design`, `figma:figma-design-to-code`, `figma:figma-code-connect`, `figma:figma-generate-library`, `figma:figma-use-figjam`, `figma:figma-use-slides`, `figma:figma-generative-plugins`, `figma:figma-3d-transforms`, `figma:figma-shaders`, `figma:figma-swiftui`, `figma:figma-implement-motion`, `figma:figma-use-motion`, `figma:figma-spec` | Full Figma MCP-backed workflow (requires the Figma connector authorized) |
| `naksha:figma`, `naksha:figma-create`, `naksha:figma-prototype`, `naksha:figma-sync`, `naksha:figma-responsive`, `naksha:figma-component-library` | Alternate Figma-automation skill pack |
| `naksha:site-to-figma` | Reverse: existing site → Figma |

## Accessibility (dedicated)

| Skill | What it's for |
|---|---|
| `naksha:accessibility-audit`, `naksha:accessibility-auditor` (agent) | WCAG AA audit w/ Playwright screenshots |
| `agentic-council:advocate-a11y-audit` | Council-style a11y review |

## GH-installable UI/UX skill sources (not plugin-bundled)

These are skills you can pull from a public repo rather than a private plugin:

- **Anthropic's own skills repo** — `anthropic-skills:*` (canvas-design, theme-factory,
  docs, pptx, xlsx, etc.) ships from Anthropic's public skills examples.
  Source: https://github.com/anthropics/skills
- **react-bits** (see react-component-libraries.md) also doubles as a UI-pattern
  reference, not just component code.
- **Next.js official skills** (`next-dev-loop`, `next-bundle-optimizer`,
  `next-cache-components-adoption`, `next-cache-components-optimizer`) — install
  with `npx skills add vercel/next.js --skill <name>`. Source:
  https://github.com/vercel/next.js
