# React Component Libraries & 3D/Animation Stacks

## Skills (already active in session if the plugin/skill is installed)

| Skill | What it's for |
|---|---|
| `react-bits` | Fetches a specific React Bits UI/motion component (`SplitText`, `TiltedCard`, `Magnet`, `SpotlightCard`, etc.) in the exact variant your project uses — JS/TS × CSS/Tailwind — from the live registry. Always check `package.json`/`tsconfig.json` first so the right variant is pulled. |
| `animated-component-libraries` | Survey/compare animated React component libraries before picking one |
| `radix-ui-design-system` | Headless Radix Primitives + styling conventions |
| `composition-patterns` | React composition patterns (slots, render props, compound components) |
| `r3f-best-practices`, `react-three-fiber` | React Three Fiber (`@react-three/fiber`/`drei`) 3D scenes |
| `three-best-practices`, `threejs-webgl` | Plain Three.js / WebGL fundamentals |
| `aframe-webxr`, `web3d-integration-patterns` | WebXR/AR integration around a React 3D stack |
| `lightweight-3d-effects` | Cheaper 3D effects when a full R3F scene is overkill |
| `pixijs-2d` | 2D canvas/WebGL via PixiJS (for 2D games/effects alongside React) |
| `playcanvas-engine`, `babylonjs-engine` | Alternative 3D engines, for comparison/porting |
| `spline-interactive` | Spline-authored interactive 3D embedded in a React app |
| `substance-3d-texturing` | Texture/material authoring for 3D assets |
| `tabler-ui` (zizi-skills) | Tabler component set |
| `liquid-glass`, `liquid-glass-motion` | "Liquid glass" visual effect component pattern |
| `mobile-native` | Bridging React UI conventions to native mobile |
| `ui-from-screenshot` | Turn a screenshot into React component code |

## The `react-3d-reactbits` architecture rule (your global rule, already in effect)

Your `~/.claude/rules/react-3d-reactbits.md` already governs how these are combined:
isolate the React Three Fiber `<Canvas>` layer from React Bits DOM/UI components,
never stack two WebGL-heavy backgrounds in one viewport, keep Draco-compressed
`.glb` assets under `public/models/` loaded via `useGLTF` + `Suspense` +
`ErrorBoundary`, and check `package.json`/`tsconfig.json` before fetching a
`react-bits` variant so the right JS/TS × CSS/Tailwind combo is pulled on the
first try.

## GH-installable sources

| Library | Install | Source |
|---|---|---|
| React Bits | `npx skills add react-bits/react-bits --skill react-bits` (or use the bundled `react-bits` skill directly) | https://github.com/davidhdev/react-bits |
| Radix Primitives | `npm i @radix-ui/react-*` (no skill install needed, it's a plain npm package) | https://github.com/radix-ui/primitives |
| React Three Fiber / Drei | `npm i three @react-three/fiber @react-three/drei` | https://github.com/pmndrs/react-three-fiber |
| Framer Motion | `npm i framer-motion` | https://github.com/motiondivision/motion |
| shadcn/ui | `npx shadcn@latest init` | https://github.com/shadcn-ui/ui |
| Next.js official skills | `npx skills add vercel/next.js --skill next-bundle-optimizer` (etc.) | https://github.com/vercel/next.js |
