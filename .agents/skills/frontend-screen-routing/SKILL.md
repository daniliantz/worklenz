---
name: frontend-screen-routing
description: Use for adding or modifying Worklenz frontend pages, React Router route arrays, layouts, guarded routes, sidebar/menu constants, and document titles. Do not use for component-only edits that do not touch route-level screens or navigation.
---

## Skill purpose

Add route-level frontend screens using Worklenz routing, layout, guard, and menu conventions.

## When to use

- Adding a page under `worklenz-frontend/src/pages`.
- Updating `worklenz-frontend/src/app/routes`.
- Adding settings, reporting, admin center, auth, or main app navigation.
- Changing route guards, redirects, or layout composition.

## When not to use

- Reusable UI component changes with no route or menu changes; use `antd-ui-component-conventions`.
- API service or Redux-only changes.
- Backend Express routes; use `node-api-endpoints`.

## Repository-specific context

The app uses React Router route arrays in `worklenz-frontend/src/app/routes`. `index.tsx` creates the browser router, wraps route arrays with guards, and nests protected routes under `AuthenticatedLayout`. Main authenticated screens live under `/worklenz` through `main-routes.tsx` and `MainLayout`.

Settings, reporting, and admin center screens are generated from menu constants: `settingsItems`, `reportingsItems`, and `adminCenterItems`. Those constants are also used by sidebars, so adding an item can wire both navigation and routing.

## Workflow

1. Identify the screen family: main app, settings, reporting, admin center, auth, account setup, or public/root.
2. Place route-level page code under the matching area in `worklenz-frontend/src/pages`.
3. Use `lazy(...)` and `SuspenseFallback` in route arrays or menu constants, matching nearby route definitions.
4. Choose the existing layout: `MainLayout`, `SettingsLayout`, `ReportingLayout`, `AdminCenterLayout`, `AuthLayout`, or `AuthenticatedLayout`.
5. For settings/admin/reporting pages, update the corresponding constants file so sidebars and routes stay aligned.
6. Apply guards intentionally: `AuthAndSetupGuard`, `AuthGuard`, `AdminGuard`, `SettingsGuard`, or `AdminCenterGuard`.
7. Add `useDocumentTitle(...)` in route pages when existing pages in that area do.
8. Add localization keys if the page uses `useTranslation(...)`.

## Files and directories

- `worklenz-frontend/src/app/routes/index.tsx`
- `worklenz-frontend/src/app/routes/main-routes.tsx`
- `worklenz-frontend/src/app/routes/auth-routes.tsx`
- `worklenz-frontend/src/app/routes/settings-routes.tsx`
- `worklenz-frontend/src/app/routes/reporting-routes.tsx`
- `worklenz-frontend/src/app/routes/admin-center-routes.tsx`
- `worklenz-frontend/src/layouts`
- `worklenz-frontend/src/pages`
- `worklenz-frontend/src/lib/settings/settings-constants.ts`
- `worklenz-frontend/src/lib/reporting/reporting-constants.ts`
- `worklenz-frontend/src/pages/admin-center/admin-center-constants.ts`
- `worklenz-frontend/src/hooks/useDoumentTItle.ts`

## Validation

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
- Start `cd worklenz-frontend && npm run dev` and verify the route, guard, and sidebar/menu entry when feasible.

## Common mistakes

- Adding a settings/reporting/admin page but not updating the matching constants file.
- Adding a protected route outside the guarded `/worklenz` tree.
- Forgetting setup/license/admin guard behavior for authenticated routes.
- Using a route path that conflicts with sidebar active-key parsing.
- Omitting a document title on a route-level page.
