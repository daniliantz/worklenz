# Review Example

## Example user task

Add a new admin center page for system configuration.

## Expected skill usage

Use `frontend-screen-routing` before creating the page, route, layout wiring, or sidebar entry.

## Relevant files

- `worklenz-frontend/src/pages/admin-center/admin-center-constants.ts`
- `worklenz-frontend/src/app/routes/admin-center-routes.tsx`
- `worklenz-frontend/src/layouts/AdminCenterLayout.tsx`
- `worklenz-frontend/src/pages/admin-center/sidebar`
- `worklenz-frontend/public/locales/en/admin-center/sidebar.json`

## Expected agent behavior

- Add the page under `src/pages/admin-center`.
- Add a lazy import and item in `adminCenterItems`.
- Confirm `admin-center-routes.tsx` maps the new item into a guarded child route.
- Add any required sidebar locale keys.
- Run frontend build and tests.

## What reviewer should check

- New route path matches the sidebar endpoint.
- Admin guard behavior remains in place.
- Route is lazy-loaded with `SuspenseFallback`.
- Page title and localized nav labels are present.
- Mobile/sidebar behavior still works.

## Validation commands

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
- `cd worklenz-frontend && npm run dev`
