# Review Example

## Example user task

Add frontend data fetching for a new clients archive endpoint.

## Expected skill usage

Use `frontend-api-client-workflow` before adding or changing frontend service methods, response types, or RTK Query services.

## Relevant files

- `worklenz-frontend/src/api/clients/clients.api.service.ts`
- `worklenz-frontend/src/types/client.types.ts`
- `worklenz-frontend/src/types/common.types.ts`
- `worklenz-backend/src/routes/apis/clients-api-router.ts`

## Expected agent behavior

- Match the backend route path and method.
- Use `apiClient` and `API_BASE_URL`.
- Return `response.data` typed as `IServerResponse<T>`.
- Update consuming Redux/page code only after confirming the body shape.

## What reviewer should check

- No hardcoded host or secret values.
- CSRF/session behavior is preserved.
- Response generic matches backend `ServerResponse.body`.
- Query parameters use the existing helper when appropriate.

## Validation commands

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
- `cd worklenz-backend && npm run build:dev`
