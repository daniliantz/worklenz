# Why This Skill Exists

Worklenz backend endpoint work is split across routers, controllers, validators, typed request/response interfaces, and a shared response envelope. Future endpoint changes need this repository-specific flow to avoid incomplete or unsafe API changes.

# Detected Patterns

- `worklenz-backend/src/app.ts` mounts `/api/v1` with auth and rate limiting.
- `worklenz-backend/src/routes/apis/index.ts` is the central API router registry.
- Resource routers use `express.Router()` and chain validators before `safeControllerFunction`.
- Controllers extend `WorklenzControllerBase` and use `@HandleExceptions()` to convert errors into `ServerResponse`.
- Responses use `ServerResponse` with a `done`, `body`, `message`, and optional `title` shape.
- Validators are plain Express middleware under `worklenz-backend/src/middlewares/validators`.

# Relevant Files

- `worklenz-backend/package.json`
- `worklenz-backend/src/app.ts`
- `worklenz-backend/src/routes/apis/index.ts`
- `worklenz-backend/src/routes/apis/clients-api-router.ts`
- `worklenz-backend/src/routes/apis/projects-api-router.ts`
- `worklenz-backend/src/routes/apis/tasks-api-router.ts`
- `worklenz-backend/src/controllers/clients-controller.ts`
- `worklenz-backend/src/controllers/worklenz-controller-base.ts`
- `worklenz-backend/src/decorators/handle-exceptions.ts`
- `worklenz-backend/src/middlewares/schema-validator.ts`
- `worklenz-backend/src/middlewares/validators/clients-body-validator.ts`
- `worklenz-backend/src/middlewares/validators/id-param-validator.ts`
- `worklenz-backend/src/models/server-response.ts`
- `worklenz-frontend/src/api/api-client.ts`
- `worklenz-frontend/src/api/clients/clients.api.service.ts`

# Commands

- `cd worklenz-backend && npm run compile:dev`
- `cd worklenz-backend && npm test`
- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-frontend && npm run build`
- `git diff --check`

# Confidence

0.88. The route-controller-validator patterns are explicit and repeated across multiple backend resources.

# Risks / Uncertainty

- Some existing routes bypass validators or `safeControllerFunction`; follow the local resource pattern unless adding new behavior where the safer standard pattern is appropriate.
- Backend tests are sparse, so validation may rely more on compile/build than endpoint-level tests unless a change adds focused tests.
- The backend README mentions JWT auth, while `app.ts` shows session/passport middleware for protected API routes. Prefer current source behavior over README summaries.
