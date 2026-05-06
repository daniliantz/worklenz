# Why This Skill Exists

Worklenz has separate frontend and backend test systems with different runners, setup files, locations, and mocking conventions. A repo-specific test workflow helps future agents choose the right package and test pattern.

# Detected Patterns

- Frontend `package.json` exposes `test`, `test:run`, `test:coverage`, and `test:ui` backed by Vitest.
- `worklenz-frontend/vitest.config.ts` uses jsdom, global test APIs, `src/test/setup.ts`, CSS support, verbose reporter, coverage reporters, and the same aliases used by Vite.
- Frontend auth page tests use Testing Library, `userEvent`, Redux store wrappers, React Router wrappers, i18n setup, and `vi.mock`.
- Backend `package.json` exposes `test` and `test:watch` backed by Jest.
- Backend tests currently live in `worklenz-backend/src/tests`.

# Relevant Files

- `worklenz-frontend/package.json`
- `worklenz-frontend/vitest.config.ts`
- `worklenz-frontend/src/test/setup.ts`
- `worklenz-frontend/src/pages/auth/__tests__/LoginPage.test.tsx`
- `worklenz-frontend/src/pages/auth/__tests__/ForgotPasswordPage.test.tsx`
- `worklenz-frontend/src/pages/auth/__tests__/AuthenticatingPage.test.tsx`
- `worklenz-backend/package.json`
- `worklenz-backend/jest.config.js`
- `worklenz-backend/tsconfig.json`
- `worklenz-backend/src/tests/constants.spec.ts`
- `worklenz-backend/src/tests/test.spec.ts`

# Commands

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run test:coverage`
- `cd worklenz-backend && npm test`
- `cd worklenz-backend && npm run compile:dev`
- `git diff --check`

# Confidence

0.84. The frontend test pattern is clear from multiple auth page tests. Backend test coverage exists but is sparse.

# Risks / Uncertainty

- `worklenz-frontend/jest.config.js` exists, but package scripts currently use Vitest; prefer Vitest unless a future task explicitly revives Jest.
- Backend Jest config has `automock: true`, which can surprise tests that import real modules.
- Existing backend tests are minimal, so new backend test style may need careful local inspection.
