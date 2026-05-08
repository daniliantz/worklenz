# Evidence

## Why this skill exists

Frontend API work in Worklenz is centralized around a custom Axios client, shared response types, API base constants, and a small set of RTK Query services.

## Detected patterns

- `api-client.ts` owns base URL resolution, credentials, CSRF token refresh, response alerts, 401 redirect, and development logging.
- `clients.api.service.ts` and `projects.api.service.ts` use domain `rootUrl` constants and return `response.data`.
- `auth.api.service.ts` uses `AUTH_API_BASE_URL`.
- `projects.v1.api.service.ts` and `home-page.api.service.ts` use RTK Query with CSRF headers and `credentials: 'include'`.
- `app/store.ts` registers RTK Query reducers and middleware.

## Relevant files

- `worklenz-frontend/src/api/api-client.ts`
- `worklenz-frontend/src/api/clients/clients.api.service.ts`
- `worklenz-frontend/src/api/auth/auth.api.service.ts`
- `worklenz-frontend/src/api/projects/projects.v1.api.service.ts`
- `worklenz-frontend/src/api/home-page/home-page.api.service.ts`
- `worklenz-frontend/src/types/common.types.ts`
- `worklenz-frontend/src/shared/constants.ts`
- `worklenz-frontend/src/app/store.ts`

## Commands

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
- `cd worklenz-backend && npm run build:dev`

## Confidence

High. Service placement and response patterns are repeated across many files.

## Risks / uncertainty

- Both Axios services and RTK Query services coexist; pick the pattern already used by the feature rather than migrating opportunistically.
- A few export/download endpoints intentionally use full URLs or browser navigation; do not force them through generic JSON handling.
