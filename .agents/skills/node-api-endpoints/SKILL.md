---
name: node-api-endpoints
description: "Use when adding or modifying Worklenz backend Express API routers, controller methods, validators, or matching frontend API service calls; do not use for frontend-only route pages, isolated React components, or generic Node examples."
---

# Skill Purpose

Guide Worklenz API endpoint changes through the repository's router, controller, validator, response, and validation conventions.

Read `references/evidence.md` for the source-backed rationale and `references/review-example.md` when reviewing endpoint changes.

# When To Use

- Adding an endpoint under `worklenz-backend/src/routes/apis`.
- Adding or modifying controller methods under `worklenz-backend/src/controllers`.
- Adding request validators under `worklenz-backend/src/middlewares/validators`.
- Changing backend response shapes or frontend API service calls that consume `/api/v1`.
- Adding a new backend resource router mounted in `worklenz-backend/src/routes/apis/index.ts`.

# When Not To Use

- Frontend-only page routing; use `vite-react-router-pages`.
- Frontend-only component/state work; use `frontend-component-conventions`.
- Tests only; use `repo-test-workflow` first, then this skill if endpoint behavior is involved.

# Repository-Specific Context

- `worklenz-backend/src/app.ts` mounts authenticated API routes at `/api/v1` with `apiRouter`; `/api` paths are excluded from CSRF middleware.
- `worklenz-backend/src/routes/apis/index.ts` mounts resource routers such as `/projects`, `/clients`, `/tasks`, `/settings`, `/admin-center`, and `/billing`.
- Resource routers use `express.Router()`, request validators, permission validators, and `safeControllerFunction(Controller.method)`.
- Controllers usually extend `WorklenzControllerBase`, expose `public static async` methods, use `@HandleExceptions()`, and return `IWorkLenzResponse`.
- API responses use `new ServerResponse(done, body, message)` from `worklenz-backend/src/models/server-response.ts`.
- Worklenz request data often depends on `req.user?.team_id`, `req.params.id`, and project/team permission validators.

# Workflow

1. Trace the existing route-to-controller flow for the closest resource before writing code.
2. If the resource already has a router, add the route there. If it is a new resource, create `worklenz-backend/src/routes/apis/<resource>-api-router.ts` and mount it in `src/routes/apis/index.ts`.
3. Place business logic in a controller under `worklenz-backend/src/controllers`. Prefer a static method on an existing controller when the resource already exists.
4. For controller methods that can throw, extend `WorklenzControllerBase` and use `@HandleExceptions()` to preserve the repository's error response behavior.
5. Wrap controller handlers in routers with `safeControllerFunction(...)`; do not pass async controller methods directly unless a nearby router deliberately does so.
6. Add validators under `worklenz-backend/src/middlewares/validators` when request body, params, or permissions need checks. Reuse existing validators such as `idParamValidator`, `teamOwnerOrAdminValidator`, `projectManagerValidator`, and `projectMemberValidator`.
7. Return the standard envelope: `res.status(200).send(new ServerResponse(true, data))` for successful application responses, and existing validator/error patterns for failures.
8. Use parameterized SQL with `db.query(q, values)`. Be extra careful with dynamic sort/search clauses; prefer existing helpers such as `toPaginationOptions` and pass a parameter offset when adding user-provided search.
9. Scope team-owned data with `req.user?.team_id` or established project membership checks.
10. If the frontend consumes the endpoint, add or update the matching service in `worklenz-frontend/src/api/<domain>` and shared types in `worklenz-frontend/src/types`.

# Files And Directories

- `worklenz-backend/src/app.ts`
- `worklenz-backend/src/routes/apis/index.ts`
- `worklenz-backend/src/routes/apis/clients-api-router.ts`
- `worklenz-backend/src/routes/apis/projects-api-router.ts`
- `worklenz-backend/src/routes/apis/tasks-api-router.ts`
- `worklenz-backend/src/controllers/clients-controller.ts`
- `worklenz-backend/src/controllers/projects-controller.ts`
- `worklenz-backend/src/controllers/tasks-controller.ts`
- `worklenz-backend/src/controllers/tasks-controller-v2.ts`
- `worklenz-backend/src/controllers/worklenz-controller-base.ts`
- `worklenz-backend/src/decorators/handle-exceptions.ts`
- `worklenz-backend/src/middlewares/validators`
- `worklenz-backend/src/shared/safe-controller-function.ts`
- `worklenz-backend/src/models/server-response.ts`
- `worklenz-frontend/src/api/api-client.ts`
- `worklenz-frontend/src/api`
- `worklenz-frontend/src/types/common.types.ts`

# Validation

- Type-check backend changes: `cd worklenz-backend && npm run compile:dev`
- Run backend tests: `cd worklenz-backend && npm test`
- Build backend when route/controller changes affect runtime output: `cd worklenz-backend && npm run build:dev`
- If Swagger output is intentionally updated after a build: `cd worklenz-backend && npm run swagger`
- If frontend services/types changed too: `cd worklenz-frontend && npm run build`
- Always run `git diff --check` before finalizing.

# Common Mistakes

- Adding a controller method but forgetting to mount the router in `src/routes/apis/index.ts`.
- Returning raw objects instead of `ServerResponse`.
- Skipping permission or body validators that nearby routes use.
- Passing untrusted search or sort values directly into SQL without following existing helper patterns.
- Adding frontend API calls with raw `axios` instead of `worklenz-frontend/src/api/api-client.ts`.
- Assuming `safeControllerFunction` catches errors by itself; the existing controller error behavior relies on `@HandleExceptions()`.
