# Evidence

## Why this skill exists

Auth and access control cut across backend sessions, Passport, CSRF, permission validators, frontend route guards, auth services, and UI redirects. These changes are high-risk and repository-specific.

## Detected patterns

- `worklenz-backend/src/app.ts` applies session middleware, Passport, selective CSRF protection, protected `/api/v1`, `/secure`, and `/public`.
- `session-middleware.ts` stores sessions in PostgreSQL and supports `x-session-id` headers for mobile apps.
- `passport/index.ts` registers local and Google strategies.
- `AuthController` returns `AuthResponse` and `ServerResponse` for auth flows.
- Frontend guards in `app/routes/index.tsx` enforce authentication, setup completion, admin access, and license-expiry UI.
- `settings-routes.tsx` and `admin-center-routes.tsx` add owner/admin restrictions.

## Relevant files

- `worklenz-backend/src/app.ts`
- `worklenz-backend/src/controllers/auth-controller.ts`
- `worklenz-backend/src/middlewares/session-middleware.ts`
- `worklenz-backend/src/passport/index.ts`
- `worklenz-frontend/src/app/routes/index.tsx`
- `worklenz-frontend/src/app/routes/settings-routes.tsx`
- `worklenz-frontend/src/api/auth/auth.api.service.ts`
- `worklenz-frontend/src/features/auth/authSlice.ts`

## Commands

- `cd worklenz-backend && npm run test`
- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`

## Confidence

High. Auth code is clearly separated and reused by routes and frontend guards.

## Risks / uncertainty

- Some CSRF exclusions are broad (`/api`, `/secure`, `/public`); avoid tightening or widening them casually.
- Session cookie behavior is tuned for local and mobile support; changes require real browser/mobile validation.
