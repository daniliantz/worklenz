---
name: auth-access-workflow
description: Use for Worklenz authentication, session, CSRF, Passport, permission validators, frontend guards, redirects, and auth API flows. Do not use for ordinary protected endpoint logic that does not alter auth or access behavior.
---

## Skill purpose

Change Worklenz auth and access-control behavior without breaking session-based authentication, CSRF handling, route guards, or role checks.

## When to use

- Editing backend auth routes or `AuthController`.
- Changing Passport strategies, serialization, sessions, or CSRF behavior.
- Adding permission validators such as owner/admin/project manager checks.
- Updating frontend route guards, `useAuthService`, login/logout/signup/reset flows, or unauthorized redirects.
- Changing license expiry or setup-completion gating.

## When not to use

- A normal `/api/v1` endpoint that only uses existing validators; use `node-api-endpoints`.
- UI form changes that do not alter auth behavior; use `antd-form-validation-workflow`.
- Socket auth behavior only if no app/session auth changes are involved; use `realtime-socket-events`.

## Repository-specific context

Backend `app.ts` mounts `/api/v1` with `isLoggedIn`, `/secure` for auth, `/public` for public routes, and excludes `/api`, `/secure`, `/public`, and `/webhook` paths from CSRF middleware. `session-middleware.ts` stores sessions in PostgreSQL and supports mobile session headers. Passport strategies are registered in `worklenz-backend/src/passport/index.ts`.

Frontend route guards live in `worklenz-frontend/src/app/routes/index.tsx`, `main-routes.tsx`, `settings-routes.tsx`, and `admin-center-routes.tsx`. Auth services and pages use `/secure` through `auth.api.service.ts`.

## Workflow

1. Identify whether the change is backend auth, frontend guard, permission validator, or auth API service.
2. For backend auth routes, inspect `worklenz-backend/src/routes/auth` and `AuthController` before editing.
3. Preserve `ServerResponse`/`AuthResponse` response shapes used by frontend auth slices and pages.
4. For session changes, inspect `session-middleware.ts`, Passport serialize/deserialize, and socket auth in `src/bin/www.ts`.
5. For protected routes, check both backend validators and frontend guards; do not rely on frontend-only access control.
6. For frontend redirects, preserve `state={{ from: location }}` patterns and unauthorized route behavior.
7. For CSRF-sensitive changes, ensure the frontend `api-client.ts` refresh path and backend `/csrf-token` endpoint still match.

## Files and directories

- `worklenz-backend/src/app.ts`
- `worklenz-backend/src/routes/auth/index.ts`
- `worklenz-backend/src/controllers/auth-controller.ts`
- `worklenz-backend/src/passport`
- `worklenz-backend/src/middlewares/session-middleware.ts`
- `worklenz-backend/src/middlewares/validators/team-owner-or-admin-validator.ts`
- `worklenz-backend/src/middlewares/validators/project-manager-validator.ts`
- `worklenz-frontend/src/app/routes/index.tsx`
- `worklenz-frontend/src/app/routes/main-routes.tsx`
- `worklenz-frontend/src/app/routes/settings-routes.tsx`
- `worklenz-frontend/src/api/auth/auth.api.service.ts`
- `worklenz-frontend/src/features/auth/authSlice.ts`
- `worklenz-frontend/src/hooks/useAuth.ts`
- `worklenz-frontend/src/hooks/useAuthStatus.ts`

## Validation

- `cd worklenz-backend && npm run test`
- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
- Manually verify login, logout, protected route redirect, and unauthorized route behavior when feasible.

## Common mistakes

- Treating frontend guards as sufficient authorization.
- Changing `/secure` responses without updating `authSlice` or auth page expectations.
- Breaking mobile session header support in `session-middleware.ts`.
- Forgetting CSRF token refresh behavior in `api-client.ts`.
- Adding admin-only frontend navigation without backend permission validation.
