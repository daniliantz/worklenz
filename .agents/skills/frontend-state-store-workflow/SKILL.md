---
name: frontend-state-store-workflow
description: Use for Worklenz Redux Toolkit state, slices, typed hooks, RTK Query registration, and feature state in worklenz-frontend/src/features and src/app/store.ts. Do not use for component-only UI edits or service-only API changes.
---

## Skill purpose

Add or update frontend state in the Worklenz Redux store without breaking reducer registration, typed hooks, or RTK Query middleware.

## When to use

- Adding a slice under `worklenz-frontend/src/features`.
- Updating `worklenz-frontend/src/app/store.ts`.
- Adding `createAsyncThunk` flows that call `src/api` services.
- Registering an RTK Query service reducer and middleware.
- Changing typed selector or dispatch usage.

## When not to use

- Page routing only; use `frontend-screen-routing`.
- API service methods only; use `frontend-api-client-workflow`.
- Local component state that does not need Redux.

## Repository-specific context

`worklenz-frontend/src/app/store.ts` imports reducers grouped by domain and registers them under established keys like `clientReducer`, `themeReducer`, `taskManagement`, and RTK Query reducer paths. Store middleware disables serializable checks and concatenates RTK Query middleware for `homePageApiService`, `projectsApi`, and `userActivityApiService`.

Components generally import typed hooks from `worklenz-frontend/src/hooks/useAppDispatch.ts` and `worklenz-frontend/src/hooks/useAppSelector.ts`.

## Workflow

1. Inspect an existing slice in the same feature area before adding state.
2. Place the slice in the matching domain under `worklenz-frontend/src/features`.
3. Use `createSlice`; use `createAsyncThunk` for service-backed async flows when the feature uses thunk slices.
4. Log caught service errors with `logger` where nearby slices do.
5. Export actions and default reducer from the slice.
6. Register the reducer in `worklenz-frontend/src/app/store.ts` under a key consistent with nearby selectors.
7. If adding RTK Query, register both `[api.reducerPath]: api.reducer` and `api.middleware`.
8. Use `useAppDispatch` and `useAppSelector`; avoid untyped `useDispatch`/`useSelector` in app code.

## Files and directories

- `worklenz-frontend/src/app/store.ts`
- `worklenz-frontend/src/hooks/useAppDispatch.ts`
- `worklenz-frontend/src/hooks/useAppSelector.ts`
- `worklenz-frontend/src/features/settings/client/clientSlice.ts`
- `worklenz-frontend/src/features/i18n/localesSlice.ts`
- `worklenz-frontend/src/features/navbar/notificationSlice.ts`
- `worklenz-frontend/src/api/home-page/home-page.api.service.ts`
- `worklenz-frontend/src/api/projects/projects.v1.api.service.ts`
- `worklenz-frontend/src/types`

## Validation

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
- Run focused tests or manually verify the stateful UI flow when the slice drives visible behavior.

## Common mistakes

- Creating a slice but not registering it in `store.ts`.
- Registering an RTK Query reducer without middleware.
- Changing a reducer key without updating selectors.
- Importing hooks from `react-redux` directly in feature components.
- Storing non-serializable values without understanding the existing disabled serializable check.
