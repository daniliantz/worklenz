---
name: frontend-api-client-workflow
description: Use for Worklenz frontend data calls in worklenz-frontend/src/api, including Axios apiClient services, RTK Query createApi services, shared response types, CSRF behavior, and backend contract matching. Do not use for backend endpoint implementation alone.
---

## Skill purpose

Wire frontend API calls so they use Worklenz response types, CSRF/session behavior, and service placement consistently.

## When to use

- Adding or editing files in `worklenz-frontend/src/api`.
- Consuming a new backend endpoint from React or Redux.
- Adding an RTK Query API service and registering its reducer/middleware.
- Updating `IServerResponse`-based response types.

## When not to use

- Backend-only endpoint implementation; use `node-api-endpoints`.
- Redux slice state changes with existing services; use `frontend-state-store-workflow`.
- Socket.IO realtime calls; use `realtime-socket-events`.

## Repository-specific context

Most services import `apiClient` from `worklenz-frontend/src/api/api-client.ts`, set `rootUrl` from `API_BASE_URL` or `AUTH_API_BASE_URL`, call Axios, and return `response.data`. The shared response shape is `IServerResponse<T>` in `worklenz-frontend/src/types/common.types.ts`.

Some newer data paths use RTK Query (`home-page.api.service.ts`, `projects.v1.api.service.ts`, `user-activity.api.service.ts`) with `fetchBaseQuery`, `config.apiUrl`, `API_BASE_URL`, `credentials: 'include'`, and CSRF headers from `getCsrfToken`/`refreshCsrfToken`.

## Workflow

1. Inspect an API service in the same domain before adding a new method.
2. Use `API_BASE_URL` for `/api/v1` endpoints and `AUTH_API_BASE_URL` for `/secure` auth endpoints.
3. Prefer `apiClient` for simple service methods; use RTK Query only when the feature already uses query hooks or cache tags.
4. Type the response as `IServerResponse<T>` or the auth-specific response type.
5. Use `toQueryString` from `worklenz-frontend/src/utils/toQueryString.ts` where nearby services do.
6. Return `response.data`, not the raw Axios response, unless an existing call site expects headers or blobs.
7. If adding RTK Query, register reducer and middleware in `worklenz-frontend/src/app/store.ts`.
8. Cross-check the backend route path and response body before updating UI state.

## Files and directories

- `worklenz-frontend/src/api/api-client.ts`
- `worklenz-frontend/src/api/clients/clients.api.service.ts`
- `worklenz-frontend/src/api/auth/auth.api.service.ts`
- `worklenz-frontend/src/api/projects/projects.api.service.ts`
- `worklenz-frontend/src/api/projects/projects.v1.api.service.ts`
- `worklenz-frontend/src/api/home-page/home-page.api.service.ts`
- `worklenz-frontend/src/types/common.types.ts`
- `worklenz-frontend/src/shared/constants.ts`
- `worklenz-frontend/src/config/env.ts`
- `worklenz-frontend/src/app/store.ts`

## Validation

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
- For backend contract changes, also run `cd worklenz-backend && npm run build:dev`.

## Common mistakes

- Bypassing `apiClient` and losing shared CSRF, credentials, timeout, and alert handling.
- Returning raw Axios responses when callers expect `IServerResponse`.
- Forgetting `credentials: 'include'` and CSRF headers in RTK Query services.
- Adding RTK Query service files without registering reducer and middleware in `store.ts`.
- Hardcoding `/api/v1` strings instead of using `API_BASE_URL`.
