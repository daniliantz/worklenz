---
name: antd-ui-component-conventions
description: Use for Worklenz frontend reusable UI or product component changes that should follow src/components, src/shared/antd-imports.ts, Ant Design, Tailwind, theme, and alias conventions. Do not use for route wiring, API services, or generic React advice.
---

## Skill purpose

Build or edit Worklenz UI components in the local Ant Design, Tailwind, alias, and component placement style.

## When to use

- Adding reusable components under `worklenz-frontend/src/components`.
- Adding feature-specific components under `worklenz-frontend/src/features` or page folders.
- Updating imports of Ant Design components/icons.
- Styling components with Tailwind, Ant Design `ConfigProvider`, or local CSS.

## When not to use

- Route/page registration; use `frontend-screen-routing`.
- Form validation and submit flow; use `antd-form-validation-workflow`.
- Redux state changes; use `frontend-state-store-workflow`.
- Generic React cleanup with no repo-specific convention involved.

## Repository-specific context

Worklenz centralizes Ant Design component and icon imports in `worklenz-frontend/src/shared/antd-imports.ts`. Reusable UI components live in `worklenz-frontend/src/components`, with exports in `src/components/index.ts`. Many feature components live under `src/features/<domain>` and route-local UI under `src/pages/<area>`.

Tailwind is configured in `worklenz-frontend/tailwind.config.js` with `darkMode: 'class'`. Shared colors live in `worklenz-frontend/src/styles/colors.ts`. Path aliases are configured in `worklenz-frontend/tsconfig.json` and `vitest.config.ts`.

## Workflow

1. Decide placement: shared reusable component in `src/components`, feature-owned UI in `src/features/<domain>`, route-local UI in `src/pages/<area>`.
2. Prefer imports from `@/shared/antd-imports` for Ant Design components and icons in new code.
3. Use existing aliases like `@`, `@components`, `@features`, `@api`, and `@services`.
4. Export from `src/components/index.ts` only when the component is truly shared across domains.
5. Match local styling: Ant Design components, Tailwind utilities, `colors.ts`, and small local CSS files where nearby components use them.
6. For theme-aware components, inspect `themeReducer` usage and `ConfigProvider` patterns in layouts.
7. Add localized text when editing components in a localized area.

## Files and directories

- `worklenz-frontend/src/shared/antd-imports.ts`
- `worklenz-frontend/src/components`
- `worklenz-frontend/src/components/index.ts`
- `worklenz-frontend/src/components/common`
- `worklenz-frontend/src/features`
- `worklenz-frontend/src/pages`
- `worklenz-frontend/src/styles/colors.ts`
- `worklenz-frontend/tailwind.config.js`
- `worklenz-frontend/.prettierrc`
- `worklenz-frontend/tsconfig.json`
- `worklenz-frontend/vitest.config.ts`

## Validation

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
- For substantial UI changes, run `cd worklenz-frontend && npm run dev` and inspect desktop/mobile behavior.
- Run `cd worklenz-frontend && npm run format` only when broad formatting is intended.

## Common mistakes

- Importing many Ant Design components directly when new code can use `@/shared/antd-imports`.
- Putting feature-only UI in shared `src/components`.
- Exporting one-off components from `src/components/index.ts`.
- Ignoring dark mode or `themeReducer` in areas that already support it.
- Adding visible English copy in a localized component.
