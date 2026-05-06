---
name: repo-test-workflow
description: "Use before adding, moving, or updating Worklenz tests in the frontend Vitest setup or backend Jest setup; do not use for generic test advice when no repository test files, helpers, or commands are involved."
---

# Skill Purpose

Guide test placement, tooling, mocks, and validation commands for this repository's two-package test setup.

Read `references/evidence.md` for the source-backed rationale and `references/review-example.md` when reviewing test changes.

# When To Use

- Adding or updating React component/page tests in `worklenz-frontend`.
- Adding or updating backend Jest tests in `worklenz-backend`.
- Choosing test file location, test runner, mocks, wrappers, or validation commands.
- Reviewing whether a change has the right level of test coverage for Worklenz patterns.

# When Not To Use

- Implementing endpoint logic before tests; use `node-api-endpoints` as well.
- Implementing route pages before tests; use `vite-react-router-pages` as well.
- Generic testing theory unrelated to files in this repository.

# Repository-Specific Context

- Frontend tests use Vitest with jsdom in `worklenz-frontend/vitest.config.ts`.
- Frontend setup lives in `worklenz-frontend/src/test/setup.ts` and mocks browser APIs such as `matchMedia`, `IntersectionObserver`, `ResizeObserver`, storage, and some warnings.
- Existing frontend tests are colocated under `worklenz-frontend/src/pages/auth/__tests__` and use Testing Library, `userEvent`, `BrowserRouter` or `MemoryRouter`, Redux `Provider`, and `I18nextProvider`.
- Frontend tests commonly mock hooks and services with `vi.mock`, including `useAppDispatch`, `useAuth`, `useMixpanelTracking`, `useDocumentTitle`, alert service, and auth slices.
- Backend tests use Jest from `worklenz-backend/package.json`; current examples live under `worklenz-backend/src/tests`.
- Backend `tsconfig.json` excludes `**/*.spec.ts`, so backend tests are run through Jest, not the TypeScript compile command.

# Workflow

1. Decide the package first: frontend Vitest for React/UI behavior, backend Jest for backend utilities/controllers/services.
2. Inspect nearby tests for wrappers, mocks, assertions, and naming before adding a new file.
3. Frontend page tests should be colocated with that page family in `__tests__` and named `<Component>.test.tsx`.
4. Frontend tests for components that use routing, Redux, or i18n should provide the same wrappers seen in auth tests: router, store `Provider`, and `I18nextProvider` as needed.
5. Prefer `userEvent` for user interactions. Use Testing Library queries that match rendered user-facing text, placeholders, roles, or labels.
6. Mock Worklenz hooks and slices at module boundaries when the component dispatches thunks or reads auth/session state.
7. Backend tests should go under `worklenz-backend/src/tests` unless a more specific existing backend test location appears.
8. Be careful with backend Jest `automock: true`; explicitly unmock or mock dependencies when testing code that imports database, environment, or external services.
9. Keep test environment values synthetic. Do not copy real `.env` values into tests.
10. Run targeted tests first, then broader package commands when touching shared test setup, routing, API clients, or state.

# Files And Directories

- `worklenz-frontend/vitest.config.ts`
- `worklenz-frontend/jest.config.js`
- `worklenz-frontend/src/test/setup.ts`
- `worklenz-frontend/src/pages/auth/__tests__/LoginPage.test.tsx`
- `worklenz-frontend/src/pages/auth/__tests__/ForgotPasswordPage.test.tsx`
- `worklenz-frontend/src/pages/auth/__tests__/SignupPage.test.tsx`
- `worklenz-frontend/src/pages/auth/__tests__/VerifyResetEmailPage.test.tsx`
- `worklenz-backend/jest.config.js`
- `worklenz-backend/src/tests/constants.spec.ts`
- `worklenz-backend/src/tests/test.spec.ts`
- `worklenz-frontend/package.json`
- `worklenz-backend/package.json`

# Validation

- Frontend targeted test: `cd worklenz-frontend && npm run test:run -- <path-to-test>`
- Frontend full test run: `cd worklenz-frontend && npm run test:run`
- Frontend coverage: `cd worklenz-frontend && npm run test:coverage`
- Backend targeted test: `cd worklenz-backend && npm test -- <path-or-pattern>`
- Backend full test run: `cd worklenz-backend && npm test`
- If frontend test helpers/config changed: `cd worklenz-frontend && npm run build`
- Always run `git diff --check` before finalizing.

# Common Mistakes

- Running Jest commands for frontend tests even though active frontend tests use Vitest.
- Forgetting router, Redux, or i18n wrappers for pages that depend on them.
- Importing real services in frontend tests when existing tests mock auth, alerts, analytics, and navigation.
- Assuming backend compile validates spec files; backend `tsconfig.json` excludes `**/*.spec.ts`.
- Adding real environment values to test setup instead of synthetic placeholders.
