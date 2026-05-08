---
name: node-api-endpoints
description: Use for Worklenz backend Express API work under worklenz-backend/src/routes/apis and src/controllers, including controllers, validators, ServerResponse bodies, and /api/v1 route registration. Do not use for frontend API clients, Socket.IO events, auth-only /secure routes, or database-only migrations.
---

## Skill purpose

Add or modify authenticated Worklenz REST endpoints without breaking the backend route, controller, validator, and response conventions.

## When to use

- Adding a route under `worklenz-backend/src/routes/apis`.
- Editing a controller in `worklenz-backend/src/controllers`.
- Adding request validation in `worklenz-backend/src/middlewares/validators`.
- Changing `ServerResponse` body/message semantics used by the frontend.

## When not to use

- Frontend service methods only; use `frontend-api-client-workflow`.
- Socket.IO handlers in `worklenz-backend/src/socket.io`; use `realtime-socket-events`.
- Login/signup/session routes under `worklenz-backend/src/routes/auth`; use `auth-access-workflow`.
- Pure SQL migration work; use `database-migrations-workflow`.

## Repository-specific context

`worklenz-backend/src/app.ts` mounts authenticated API routes at `/api/v1` with `apiLimiter`, `isLoggedIn`, and `apiRouter`. `worklenz-backend/src/routes/apis/index.ts` imports feature routers and mounts them with `api.use(...)`. Feature routers, for example `clients-api-router.ts`, wrap controller methods with `safeControllerFunction` and compose validators before the handler.

Controllers usually extend `WorklenzControllerBase`, accept `IWorkLenzRequest` and `IWorkLenzResponse`, call `db.query(...)`, and return `new ServerResponse(...)`. Many controller methods use `@HandleExceptions()` from `worklenz-backend/src/decorators/handle-exceptions.ts`.

## Workflow

1. Inspect the closest existing route, controller, and frontend API service for the same domain.
2. Add or update the feature router under `worklenz-backend/src/routes/apis`.
3. Register new feature routers in `worklenz-backend/src/routes/apis/index.ts`.
4. Implement controller methods in `worklenz-backend/src/controllers`, preferably extending `WorklenzControllerBase` and using `@HandleExceptions()` for database work.
5. Use `IWorkLenzRequest`, `IWorkLenzResponse`, `db` from `src/config/db.ts`, and `ServerResponse`.
6. Add validators in `worklenz-backend/src/middlewares/validators` when accepting params or body data; keep permission validators before body validators when access must be checked first.
7. Keep business validation responses consistent with nearby code: many validators return HTTP 200 with `done: false`, while missing params may return 400.
8. If the endpoint changes frontend behavior, update `worklenz-frontend/src/api` and shared response types in the same task.

## Files and directories

- `worklenz-backend/src/app.ts`
- `worklenz-backend/src/routes/apis/index.ts`
- `worklenz-backend/src/routes/apis/clients-api-router.ts`
- `worklenz-backend/src/controllers/clients-controller.ts`
- `worklenz-backend/src/controllers/worklenz-controller-base.ts`
- `worklenz-backend/src/decorators/handle-exceptions.ts`
- `worklenz-backend/src/shared/safe-controller-function.ts`
- `worklenz-backend/src/models/server-response.ts`
- `worklenz-backend/src/interfaces/worklenz-request.ts`
- `worklenz-backend/src/interfaces/worklenz-response.ts`
- `worklenz-backend/src/middlewares/validators`

## Validation

- `cd worklenz-backend && npm run test`
- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-backend && npm run build:prod` for production-sensitive changes
- For cross-stack endpoint contracts, also run `cd worklenz-frontend && npm run test:run` and `cd worklenz-frontend && npm run build`.

## Common mistakes

- Adding a controller method but not registering its router in `routes/apis/index.ts`.
- Returning raw rows instead of `new ServerResponse(...)`.
- Forgetting `safeControllerFunction(...)` around async route handlers.
- Using unvalidated `req.user` or `req.params` values in SQL.
- Adding an endpoint under `/api/v1` and expecting it to be public; `app.ts` protects all `/api/v1` routes with `isLoggedIn`.
