# Review Example

## Example user task

Add an endpoint to archive a client and expose it to the frontend.

## Expected skill usage

Use `node-api-endpoints` before touching backend routers, controllers, validators, or response shapes.

## Relevant files

- `worklenz-backend/src/routes/apis/clients-api-router.ts`
- `worklenz-backend/src/controllers/clients-controller.ts`
- `worklenz-backend/src/middlewares/validators/id-param-validator.ts`
- `worklenz-frontend/src/api/clients/clients.api.service.ts`
- `worklenz-frontend/src/types/client.types.ts`

## Expected agent behavior

- Inspect current client route and controller conventions.
- Add a route with permission and id validators.
- Wrap the controller method with `safeControllerFunction`.
- Return `new ServerResponse(...)` from the controller.
- Update frontend service/types if the response contract is consumed by React.

## What reviewer should check

- New route is registered at the expected `/api/v1/clients/...` path.
- The controller scopes queries by `req.user?.team_id` when team data is involved.
- SQL uses parameters for request values.
- Response body matches frontend expectations.
- Validation and permission middleware ordering is intentional.

## Validation commands

- `cd worklenz-backend && npm run test`
- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
