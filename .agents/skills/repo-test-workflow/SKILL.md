---
name: repo-test-workflow
description: Use for adding or updating Worklenz tests in the backend Jest suite or frontend Vitest/React Testing Library suite, including test placement, mocks, providers, and validation commands. Do not use for generic testing advice detached from this repo.
---

## Skill purpose

Place and run tests using Worklenz-specific Jest and Vitest conventions.

## When to use

- Adding or modifying backend tests under `worklenz-backend/src/tests`.
- Adding or modifying frontend tests, especially page/component tests.
- Mocking Worklenz hooks, Redux slices, i18n, session helpers, or browser APIs.
- Deciding which package test/build commands validate a change.

## When not to use

- Code changes with no tests requested and no meaningful test surface.
- Manual browser QA only.
- Generic "write tests" instruction without repository context.

## Repository-specific context

Backend tests use Jest through `worklenz-backend/package.json` and `worklenz-backend/jest.config.js`. Existing tests live in `worklenz-backend/src/tests`.

Frontend tests use Vitest with jsdom and React Testing Library. `worklenz-frontend/vitest.config.ts` configures aliases and `src/test/setup.ts`, which mocks browser APIs and storage. Existing page tests live under `worklenz-frontend/src/pages/auth/__tests__` and commonly mock Redux hooks, route navigation, i18n resources, session helpers, and logger modules.

## Workflow

1. Choose package-local placement: backend tests in `worklenz-backend/src/tests`, frontend tests near the page/component in `__tests__`.
2. For frontend components using Redux, render with a test store and `<Provider>`.
3. For routed components, wrap with `BrowserRouter` or the smallest router helper needed.
4. For localized components, provide `I18nextProvider` or mock translations consistently with nearby tests.
5. Mock Worklenz side effects such as session helpers, Mixpanel hooks, logger, API services, and navigation.
6. Use aliases from `vitest.config.ts` in frontend imports.
7. Run focused package tests first, then builds for changed package(s).

## Files and directories

- `worklenz-backend/jest.config.js`
- `worklenz-backend/src/tests/constants.spec.ts`
- `worklenz-backend/src/tests/test.spec.ts`
- `worklenz-frontend/vitest.config.ts`
- `worklenz-frontend/src/test/setup.ts`
- `worklenz-frontend/src/pages/auth/__tests__`
- `worklenz-frontend/src/pages/auth/LoginPage.tsx`
- `worklenz-frontend/src/app/store.ts`

## Validation

- Backend: `cd worklenz-backend && npm run test`
- Frontend non-watch: `cd worklenz-frontend && npm run test:run`
- Frontend watch while iterating: `cd worklenz-frontend && npm run test`
- Build validation: `cd worklenz-backend && npm run build:dev` and/or `cd worklenz-frontend && npm run build`

## Common mistakes

- Using Jest APIs in frontend tests instead of Vitest `vi`.
- Forgetting `Provider`, router, or i18n wrappers for page components.
- Mocking aliases inconsistently with `vitest.config.ts`.
- Putting frontend tests in backend `src/tests` or backend tests under frontend pages.
- Relying on real localStorage/sessionStorage despite setup-level mocks.
