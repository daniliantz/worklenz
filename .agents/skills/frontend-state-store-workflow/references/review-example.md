# Review Example

## Example user task

Add Redux state for opening and closing a new settings drawer and loading its data.

## Expected skill usage

Use `frontend-state-store-workflow` before creating the slice, thunk, selectors, or store registration.

## Relevant files

- `worklenz-frontend/src/features/settings/client/clientSlice.ts`
- `worklenz-frontend/src/features/settings/job/jobSlice.ts`
- `worklenz-frontend/src/app/store.ts`
- `worklenz-frontend/src/hooks/useAppDispatch.ts`
- `worklenz-frontend/src/hooks/useAppSelector.ts`

## Expected agent behavior

- Model the state after nearby settings slices.
- Call a typed API service from thunks.
- Register the reducer under a stable key in `store.ts`.
- Use typed hooks in components.

## What reviewer should check

- Selectors reference the registered reducer key.
- Pending/fulfilled/rejected states update loading/error state consistently.
- Thunk rejection path is handled.
- No unrelated reducers were renamed or moved.

## Validation commands

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
