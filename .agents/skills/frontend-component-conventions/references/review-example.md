# Example User Task

Add a drawer and table action for managing client notes in settings.

# Expected Skill Usage

Codex should load `frontend-component-conventions` before editing because the task touches Worklenz settings UI, Ant Design components, Redux state, API services, and shared types.

# Relevant Files

- `worklenz-frontend/src/pages/settings/clients/clients-settings.tsx`
- `worklenz-frontend/src/features/settings/client/clientSlice.ts`
- `worklenz-frontend/src/api/clients/clients.api.service.ts`
- `worklenz-frontend/src/types/client.types.ts`
- `worklenz-frontend/src/app/store.ts`
- `worklenz-frontend/src/shared/antd-imports.ts`

# Expected Agent Behavior

- Inspect existing client settings UI and client slice before adding files.
- Use Ant Design exports from `@/shared/antd-imports`.
- Add API service methods through `clients.api.service.ts`, not direct `axios`.
- Add or update types in the client types file.
- Register any new reducer in `src/app/store.ts`.
- Use existing hooks for dispatch, selection, logging, translations, and document title behavior.

# What Reviewer Should Check

- New UI follows the settings page's Card/Table/Drawer conventions.
- API calls go through `apiClient` and return `IServerResponse<T>`.
- Redux thunks handle rejections consistently with nearby thunks.
- Reducer registration and selector keys match the actual store.
- User-facing strings are translated if the surrounding page uses i18n.

# Validation Commands

- `cd worklenz-frontend && npm run build`
- `cd worklenz-frontend && npm run test:run`
- `git diff --check`
