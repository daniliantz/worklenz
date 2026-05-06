# Example User Task

Add an API endpoint to rename a client.

# Expected Skill Usage

Codex should load `node-api-endpoints` before editing because the task touches a Worklenz Express route, controller method, validators, and possibly the frontend API service.

# Relevant Files

- `worklenz-backend/src/routes/apis/clients-api-router.ts`
- `worklenz-backend/src/controllers/clients-controller.ts`
- `worklenz-backend/src/middlewares/validators/clients-body-validator.ts`
- `worklenz-backend/src/middlewares/validators/id-param-validator.ts`
- `worklenz-backend/src/models/server-response.ts`
- `worklenz-frontend/src/api/clients/clients.api.service.ts`
- `worklenz-frontend/src/types/client.types.ts`

# Expected Agent Behavior

- Inspect the existing client create/update/delete routes and controller methods.
- Reuse `teamOwnerOrAdminValidator`, `clientsBodyValidator`, and `idParamValidator` if the operation has the same permission and body requirements.
- Return `ServerResponse` from the controller method.
- Use parameterized SQL and preserve `team_id` scoping.
- Update the frontend client API service only if the UI needs a new service method.

# What Reviewer Should Check

- The route is registered in the correct resource router and mounted through `routes/apis/index.ts` if needed.
- Validators run before the controller wrapper.
- The controller is decorated with `@HandleExceptions()` if it can throw.
- Response shape matches `IServerResponse` expectations on the frontend.
- The SQL query cannot update rows outside the user's team.

# Validation Commands

- `cd worklenz-backend && npm run compile:dev`
- `cd worklenz-backend && npm test`
- `cd worklenz-frontend && npm run build`
- `git diff --check`
