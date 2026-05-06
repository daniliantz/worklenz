---
name: vite-react-router-pages
description: "Use when adding or changing Worklenz frontend route pages, React Router route arrays, route guards, or menu-driven settings/admin/reporting routes in worklenz-frontend; do not use for backend APIs, isolated reusable components, or any Next.js Pages Router work because this repo is Vite plus React Router."
---

# Skill Purpose

Guide route-page work in the Worklenz frontend. This repository uses Vite and `react-router-dom` route objects, lazy page imports, route guards, and menu constants that drive both navigation and routes.

Read `references/evidence.md` for the source-backed rationale and `references/review-example.md` when reviewing a page-routing change.

# When To Use

- Adding or modifying a page under `worklenz-frontend/src/pages`.
- Adding or changing routes in `worklenz-frontend/src/app/routes`.
- Updating settings, admin center, or reporting navigation items that also create routes.
- Changing route guards, redirects, lazy loading, or route-level error handling.

# When Not To Use

- Backend API endpoint work; use `node-api-endpoints`.
- Isolated reusable component work that does not alter route behavior; use `frontend-component-conventions`.
- Generic React advice or Next.js Pages Router work. This repo does not use Next.js.

# Repository-Specific Context

- `worklenz-frontend/src/app/routes/index.tsx` creates the router with `createBrowserRouter`, wraps protected routes, and applies `AuthAndSetupGuard`, `AdminGuard`, and `LicenseExpiryGuard`.
- `worklenz-frontend/src/app/routes/main-routes.tsx` owns `/worklenz` children such as `home`, `projects`, `schedule`, `projects/:projectId`, `unauthorized`, and `gantt-demo`.
- `worklenz-frontend/src/app/routes/auth-routes.tsx` owns `/auth` routes.
- `worklenz-frontend/src/app/routes/settings-routes.tsx`, `admin-center-routes.tsx`, and `reporting-routes.tsx` map menu constants into child routes.
- Menu-driven route data lives in `worklenz-frontend/src/lib/settings/settings-constants.ts`, `worklenz-frontend/src/pages/admin-center/admin-center-constants.ts`, and `worklenz-frontend/src/lib/reporting/reporting-constants.ts`.
- Route components are lazy imported and rendered inside `Suspense` with `@/components/suspense-fallback/suspense-fallback`.

# Workflow

1. Identify the route family before editing: auth, main `/worklenz`, settings, admin center, reporting, setup, or not-found.
2. Inspect the closest existing route file and page component before choosing names, path segments, guards, or layout.
3. Add the page under the matching `worklenz-frontend/src/pages/<domain>` directory. Use a default export to match existing lazy imports.
4. For direct route arrays, add a `lazy(() => import(...))` in the route file and wrap the element in `Suspense` with `SuspenseFallback`.
5. For settings/admin/reporting routes, update the appropriate menu constant. Use the existing `React.createElement(PageComponent)` pattern because the route and sidebar both consume that data.
6. Preserve guard behavior. Admin-only settings use `adminOnly`; admin center uses `AdminCenterGuard`; reporting routes are wrapped by `AdminGuard`; most main routes are wrapped by setup/auth guards in `index.tsx`.
7. Use repo aliases such as `@/pages`, `@/layouts`, `@/components`, and `@/shared` rather than long relative imports when the target has an alias.
8. If the page fetches data, use or add a domain service in `worklenz-frontend/src/api` and feature state under `worklenz-frontend/src/features`; avoid direct `axios` in pages.
9. If nearby pages set title, translations, analytics, or pinning, follow those patterns, for example `useDocumentTitle`, `useTranslation`, `useMixpanelTracking`, and `PinRouteToNavbarButton`.
10. Add or update tests when the route family has established tests, especially auth pages under `worklenz-frontend/src/pages/auth/__tests__`.

# Files And Directories

- `worklenz-frontend/src/app/routes/index.tsx`
- `worklenz-frontend/src/app/routes/main-routes.tsx`
- `worklenz-frontend/src/app/routes/auth-routes.tsx`
- `worklenz-frontend/src/app/routes/settings-routes.tsx`
- `worklenz-frontend/src/app/routes/admin-center-routes.tsx`
- `worklenz-frontend/src/app/routes/reporting-routes.tsx`
- `worklenz-frontend/src/app/routes/account-setup-routes.tsx`
- `worklenz-frontend/src/app/routes/not-found-route.tsx`
- `worklenz-frontend/src/pages`
- `worklenz-frontend/src/lib/settings/settings-constants.ts`
- `worklenz-frontend/src/pages/admin-center/admin-center-constants.ts`
- `worklenz-frontend/src/lib/reporting/reporting-constants.ts`
- `worklenz-frontend/src/layouts`
- `worklenz-frontend/src/components/suspense-fallback/suspense-fallback.tsx`

# Validation

- For route/page changes with tests: `cd worklenz-frontend && npm run test:run -- <test-file-or-pattern>`
- For broader frontend validation: `cd worklenz-frontend && npm run test:run`
- For compile and bundling validation: `cd worklenz-frontend && npm run build`
- For formatting if many frontend files changed: `cd worklenz-frontend && npm run format`
- Always run `git diff --check` before finalizing.

# Common Mistakes

- Treating `src/pages` as Next.js Pages Router. It is not; routing is explicit in `src/app/routes`.
- Adding a settings, admin center, or reporting page only to a route file and forgetting the menu constant that drives navigation.
- Bypassing existing guards or placing admin-only behavior inside the page instead of the route/menu guard.
- Importing page components eagerly when the route family uses `lazy` and `SuspenseFallback`.
- Fetching data directly in a page with `axios` instead of using `src/api/api-client.ts` and a domain API service.
