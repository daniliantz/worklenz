# Evidence

## Why this skill exists

The repository has two separate test stacks and package-local conventions. Backend uses Jest, while frontend uses Vitest, jsdom, Testing Library, aliases, and setup mocks.

## Detected patterns

- `worklenz-backend/package.json` runs `jest`.
- `worklenz-backend/jest.config.js` configures coverage and Jest behavior.
- Backend examples are in `worklenz-backend/src/tests`.
- `worklenz-frontend/vitest.config.ts` sets jsdom, setup file, aliases, and coverage.
- `worklenz-frontend/src/test/setup.ts` mocks storage, matchMedia, observers, selection, and env vars.
- Frontend auth page tests use `vi.mock`, `BrowserRouter`, Redux `Provider`, configured stores, and i18n resources.

## Relevant files

- `worklenz-backend/jest.config.js`
- `worklenz-backend/src/tests/constants.spec.ts`
- `worklenz-frontend/vitest.config.ts`
- `worklenz-frontend/src/test/setup.ts`
- `worklenz-frontend/src/pages/auth/__tests__/LoginPage.test.tsx`
- `worklenz-frontend/src/pages/auth/__tests__/AuthenticatingPage.test.tsx`

## Commands

- `cd worklenz-backend && npm run test`
- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run test`
- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-frontend && npm run build`

## Confidence

High. Test configs and examples are present for both packages.

## Risks / uncertainty

- Backend Jest config has `automock: true`, so backend tests may require explicit unmocking for integration-style tests.
- Existing frontend tests are concentrated in auth pages; for other areas, mirror nearby component dependencies rather than assuming a universal helper exists.
