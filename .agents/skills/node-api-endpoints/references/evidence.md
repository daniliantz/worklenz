# Evidence

## Why this skill exists

The backend has a large, consistent Express API surface. Endpoint work repeats the same route-controller-validator-response pattern and has cross-stack consequences for frontend services.

## Detected patterns

- `worklenz-backend/src/app.ts` mounts `apiRouter` at `/api/v1` with `apiLimiter` and `isLoggedIn`.
- `worklenz-backend/src/routes/apis/index.ts` centralizes API router registration.
- `worklenz-backend/src/routes/apis/clients-api-router.ts` composes validators and wraps controller methods in `safeControllerFunction`.
- `worklenz-backend/src/controllers/clients-controller.ts` extends `WorklenzControllerBase`, uses `@HandleExceptions()`, queries `db`, and responds with `ServerResponse`.
- Validators such as `clients-body-validator.ts` and `id-param-validator.ts` use `IWorkLenzRequest`, `IWorkLenzResponse`, and `ServerResponse`.

## Relevant files

- `worklenz-backend/src/app.ts`
- `worklenz-backend/src/routes/apis/index.ts`
- `worklenz-backend/src/routes/apis/clients-api-router.ts`
- `worklenz-backend/src/controllers/clients-controller.ts`
- `worklenz-backend/src/controllers/worklenz-controller-base.ts`
- `worklenz-backend/src/decorators/handle-exceptions.ts`
- `worklenz-backend/src/middlewares/validators`
- `worklenz-backend/src/models/server-response.ts`

## Commands

- `cd worklenz-backend && npm run test`
- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-backend && npm run build:prod`
- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`

## Confidence

High. The route/controller/validator pattern appears across many backend API files.

## Risks / uncertainty

- Some older controller methods do not consistently use parameterized search clauses; prefer safer existing helper options when available.
- Business validation often returns HTTP 200 with `done: false`; do not "normalize" this globally during a small endpoint task.
