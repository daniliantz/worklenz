# Evidence

## Why this skill exists

Worklenz frontend state is centralized in Redux Toolkit with many feature slices and a few RTK Query APIs. Changes usually require coordinated slice placement, store registration, typed hooks, and API service usage.

## Detected patterns

- `worklenz-frontend/src/app/store.ts` imports and groups many feature reducers.
- Store middleware concatenates registered RTK Query API middleware.
- `useAppDispatch.ts` and `useAppSelector.ts` expose typed hooks.
- `features/settings/client/clientSlice.ts` shows `createAsyncThunk`, service calls, logging, and extra reducers.
- `features/i18n/localesSlice.ts` shows localStorage side effects and i18n integration.

## Relevant files

- `worklenz-frontend/src/app/store.ts`
- `worklenz-frontend/src/hooks/useAppDispatch.ts`
- `worklenz-frontend/src/hooks/useAppSelector.ts`
- `worklenz-frontend/src/features/settings/client/clientSlice.ts`
- `worklenz-frontend/src/features/i18n/localesSlice.ts`
- `worklenz-frontend/src/api/projects/projects.v1.api.service.ts`

## Commands

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`

## Confidence

High. Redux Toolkit structure is explicit and heavily used.

## Risks / uncertainty

- Some older slices have inconsistent naming (`projects.slice.ts` and `projectsSlice.ts` both exist); follow the target feature's local pattern.
- Serializable checks are disabled globally, but new state should still avoid unnecessary non-serializable values.
