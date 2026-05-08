# Evidence

## Why this skill exists

Worklenz uses Ant Design heavily, with a central shared import module, a mix of shared and feature-local components, Tailwind configuration, and project aliases.

## Detected patterns

- `src/shared/antd-imports.ts` re-exports Ant Design components, icons, common configs, message helpers, and types.
- `src/components/index.ts` exports reusable UI components.
- `src/components/common` contains shared domain widgets.
- `src/features` contains feature-specific components and slices.
- `tailwind.config.js` enables Tailwind over `src` and `public/index.html`, with `darkMode: 'class'`.
- `styles/colors.ts` defines shared color constants and CSS variable application.

## Relevant files

- `worklenz-frontend/src/shared/antd-imports.ts`
- `worklenz-frontend/src/components/index.ts`
- `worklenz-frontend/src/components/Button.tsx`
- `worklenz-frontend/src/components/common/tooltip-wrapper/tooltip-wrapper.tsx`
- `worklenz-frontend/src/features/navbar/navbar.tsx`
- `worklenz-frontend/src/styles/colors.ts`
- `worklenz-frontend/tailwind.config.js`
- `worklenz-frontend/tsconfig.json`

## Commands

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
- `cd worklenz-frontend && npm run dev`

## Confidence

High. Component placement and Ant Design conventions are visible across the frontend.

## Risks / uncertainty

- Some legacy files import directly from `antd/es`; use local consistency for small edits and prefer shared imports for new components.
- The shared `Button.tsx` is a custom Tailwind button, while most app UI uses Ant Design buttons; choose based on nearby code.
