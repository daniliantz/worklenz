---
name: frontend-component-conventions
description: "Use when adding or modifying Worklenz frontend components, feature slices, API services, shared types, Ant Design imports, or i18n-aware UI in worklenz-frontend; do not use for backend endpoint implementation or route-table changes without component work."
---

# Skill Purpose

Guide frontend implementation work that spans Worklenz components, domain pages, Redux state, API services, aliases, Ant Design imports, and validation.

Read `references/evidence.md` for the source-backed rationale and `references/review-example.md` when reviewing component or feature UI changes.

# When To Use

- Creating or editing reusable components under `worklenz-frontend/src/components`.
- Editing page-local UI under `worklenz-frontend/src/pages`.
- Adding or changing Redux Toolkit slices under `worklenz-frontend/src/features`.
- Adding or changing frontend API services under `worklenz-frontend/src/api`.
- Updating shared frontend types under `worklenz-frontend/src/types`.
- Working with Ant Design UI, translations, document titles, analytics hooks, or project aliases.

# When Not To Use

- Backend route/controller/validator work; use `node-api-endpoints`.
- Route-only additions or guard changes; use `vite-react-router-pages`.
- Test-only changes; use `repo-test-workflow`.
- Generic React best practices not tied to this repository's files.

# Repository-Specific Context

- Vite aliases are defined in `worklenz-frontend/vite.config.mts` and mirrored for tests in `worklenz-frontend/vitest.config.ts`.
- Ant Design components and icons are centralized in `worklenz-frontend/src/shared/antd-imports.ts`.
- Redux Toolkit store registration is centralized in `worklenz-frontend/src/app/store.ts`.
- Feature slices live in `worklenz-frontend/src/features`; hooks `useAppDispatch` and `useAppSelector` live in `worklenz-frontend/src/hooks`.
- API services wrap `worklenz-frontend/src/api/api-client.ts`, which handles base URL, credentials, CSRF token refresh, response notifications, and auth redirects.
- API response typing uses `IServerResponse<T>` from `worklenz-frontend/src/types/common.types.ts`.
- Many settings/admin pages use Ant Design `Card`, `Table`, `Flex`, `Tooltip`, `Popconfirm`, project colors, `useTranslation`, `useDocumentTitle`, and `PinRouteToNavbarButton`.

# Workflow

1. Locate the domain first. Prefer existing folders under `src/pages/<domain>`, `src/components/<domain>`, `src/features/<domain>`, `src/api/<domain>`, and `src/types/<domain>`.
2. Inspect adjacent components and slices before choosing component props, state shape, file naming, and export style.
3. Use path aliases such as `@`, `@components`, `@features`, `@api`, `@shared`, `@hooks`, and `@types` where nearby code uses them.
4. Import Ant Design components and icons from `@/shared/antd-imports` when the export exists there.
5. Put broadly reusable UI in `src/components`; keep route-specific UI close to the page or domain folder.
6. For server data, add or reuse a service in `src/api/<domain>/<domain>.api.service.ts` and return `response.data` typed as `IServerResponse<T>`.
7. For global feature state, create or update a slice in `src/features/<domain>` and register its reducer in `src/app/store.ts`.
8. Use `createAsyncThunk` patterns from nearby slices when calling API services, and log failures through `@/utils/errorLogger` when nearby code does.
9. Use `useAppDispatch` and `useAppSelector` instead of raw Redux hooks in components.
10. Preserve existing UX conventions for the domain: `useTranslation` namespaces, `useDocumentTitle`, analytics hooks, pin buttons, Ant Design cards/tables/drawers, and project colors from `src/styles/colors`.
11. Add or update tests using `repo-test-workflow` when component behavior, validation, routing, or state interactions are user-visible.

# Files And Directories

- `worklenz-frontend/vite.config.mts`
- `worklenz-frontend/vitest.config.ts`
- `worklenz-frontend/tsconfig.json`
- `worklenz-frontend/.prettierrc`
- `worklenz-frontend/tailwind.config.js`
- `worklenz-frontend/src/shared/antd-imports.ts`
- `worklenz-frontend/src/app/store.ts`
- `worklenz-frontend/src/hooks/useAppDispatch.ts`
- `worklenz-frontend/src/hooks/useAppSelector.ts`
- `worklenz-frontend/src/api/api-client.ts`
- `worklenz-frontend/src/api/clients/clients.api.service.ts`
- `worklenz-frontend/src/features/settings/client/clientSlice.ts`
- `worklenz-frontend/src/pages/settings/clients/clients-settings.tsx`
- `worklenz-frontend/src/types/common.types.ts`
- `worklenz-frontend/src/components`
- `worklenz-frontend/src/pages`
- `worklenz-frontend/src/features`

# Validation

- Type and bundle validation: `cd worklenz-frontend && npm run build`
- Targeted tests when changed code has tests: `cd worklenz-frontend && npm run test:run -- <test-file-or-pattern>`
- Full frontend tests: `cd worklenz-frontend && npm run test:run`
- Formatting for broad frontend edits: `cd worklenz-frontend && npm run format`
- Always run `git diff --check` before finalizing.

# Common Mistakes

- Importing directly from `antd` or `@ant-design/icons` when `@/shared/antd-imports.ts` already exports the needed item.
- Adding a slice but not registering its reducer in `src/app/store.ts`.
- Calling `axios` directly from a component instead of using `src/api/api-client.ts` through a domain service.
- Creating new state or service folders that do not match existing domain naming.
- Hard-coding user-facing strings in a page family that already uses `useTranslation`.
- Forgetting that `worklenz-frontend/src/hooks/useDoumentTItle.ts` is misspelled in the actual repo path.
