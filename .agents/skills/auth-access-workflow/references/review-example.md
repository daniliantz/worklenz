# Review Example

## Example user task

Restrict a settings route to owners and admins and make unauthorized users land on the unauthorized page.

## Expected skill usage

Use `auth-access-workflow` before editing frontend guards, backend validators, or auth service behavior.

## Relevant files

- `worklenz-frontend/src/lib/settings/settings-constants.ts`
- `worklenz-frontend/src/app/routes/settings-routes.tsx`
- `worklenz-backend/src/middlewares/validators/team-owner-or-admin-validator.ts`
- `worklenz-backend/src/routes/apis/settings-api-router.ts`

## Expected agent behavior

- Add `adminOnly` navigation metadata if the sidebar should hide the route.
- Confirm `SettingsGuard` redirects non-admin users.
- Add or confirm backend owner/admin middleware for the related API endpoint.
- Validate frontend and backend builds.

## What reviewer should check

- Frontend hiding is not the only protection.
- Redirect path matches `/worklenz/unauthorized`.
- Backend returns a consistent `ServerResponse` or auth error.
- Existing non-admin routes are not accidentally blocked.

## Validation commands

- `cd worklenz-backend && npm run test`
- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
