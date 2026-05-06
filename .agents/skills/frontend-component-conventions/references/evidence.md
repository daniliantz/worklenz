# Why This Skill Exists

Frontend feature work in Worklenz is not just generic React. It depends on repository-specific aliases, centralized Ant Design imports, API services with CSRF/session behavior, Redux Toolkit store registration, typed response envelopes, and existing page conventions.

# Detected Patterns

- Vite and Vitest share aliases for `@`, `@components`, `@features`, `@api`, `@shared`, and other source directories.
- `src/shared/antd-imports.ts` centralizes Ant Design component and icon imports.
- `src/app/store.ts` registers many domain reducers and RTK Query API middlewares.
- Domain API services use `apiClient` and `API_BASE_URL`, then return `response.data`.
- Settings pages show established Ant Design table/card/drawer patterns plus translations, document titles, alert handling, analytics, and pin buttons.

# Relevant Files

- `worklenz-frontend/package.json`
- `worklenz-frontend/vite.config.mts`
- `worklenz-frontend/vitest.config.ts`
- `worklenz-frontend/tsconfig.json`
- `worklenz-frontend/.prettierrc`
- `worklenz-frontend/tailwind.config.js`
- `worklenz-frontend/src/shared/antd-imports.ts`
- `worklenz-frontend/src/app/store.ts`
- `worklenz-frontend/src/api/api-client.ts`
- `worklenz-frontend/src/api/clients/clients.api.service.ts`
- `worklenz-frontend/src/features/settings/client/clientSlice.ts`
- `worklenz-frontend/src/pages/settings/clients/clients-settings.tsx`
- `worklenz-frontend/src/components/Button.tsx`
- `worklenz-frontend/src/types/common.types.ts`

# Commands

- `cd worklenz-frontend && npm run build`
- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run format`
- `git diff --check`

# Confidence

0.82. The conventions are strongly visible across config, API, store, and settings UI files. Some component folders vary by age of code, so adjacent inspection remains important.

# Risks / Uncertainty

- The codebase mixes Ant Design, Tailwind classes, and custom components; follow the local domain pattern instead of enforcing one style globally.
- Some imports still come from direct packages in older code. Prefer central imports for new work when the central file exports the needed component or icon.
- Store reducer keys are not perfectly uniform, so new state registration should mirror the closest domain rather than invent a naming scheme.
