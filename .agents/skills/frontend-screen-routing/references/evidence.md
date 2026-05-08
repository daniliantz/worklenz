# Evidence

## Why this skill exists

The frontend has a clear route-array architecture with guarded authenticated routes, layout shells, and menu constants that double as navigation data.

## Detected patterns

- `worklenz-frontend/src/app/routes/index.tsx` creates the browser router, wraps route arrays in guards, and nests authenticated children under `AuthenticatedLayout`.
- `main-routes.tsx` defines `/worklenz` children under `MainLayout`.
- `settings-routes.tsx`, `reporting-routes.tsx`, and `admin-center-routes.tsx` map menu constants into routes.
- `SettingsLayout.tsx` and sidebars use those same menu constants.
- Pages commonly call `useDocumentTitle` from `src/hooks/useDoumentTItle.ts`.

## Relevant files

- `worklenz-frontend/src/app/routes/index.tsx`
- `worklenz-frontend/src/app/routes/main-routes.tsx`
- `worklenz-frontend/src/app/routes/settings-routes.tsx`
- `worklenz-frontend/src/app/routes/reporting-routes.tsx`
- `worklenz-frontend/src/app/routes/admin-center-routes.tsx`
- `worklenz-frontend/src/lib/settings/settings-constants.ts`
- `worklenz-frontend/src/lib/reporting/reporting-constants.ts`
- `worklenz-frontend/src/pages/admin-center/admin-center-constants.ts`
- `worklenz-frontend/src/layouts`
- `worklenz-frontend/src/pages`

## Commands

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
- `cd worklenz-frontend && npm run dev`

## Confidence

High. Route arrays and menu constants are explicit and repeated.

## Risks / uncertainty

- Some routes contain local guard definitions that overlap with guards in `index.tsx`; preserve nearby behavior rather than centralizing during narrow changes.
- Sidebars localize labels through key names, so route additions often require locale updates.
