# Review Example

## Example user task

Add tests for a change to the login page.

## Expected skill usage

Use `repo-test-workflow` before deciding test location, mocks, providers, i18n setup, or validation commands.

## Relevant files

- `worklenz-frontend/src/pages/auth/LoginPage.tsx`
- `worklenz-frontend/src/pages/auth/__tests__/LoginPage.test.tsx`
- `worklenz-frontend/src/test/setup.ts`
- `worklenz-frontend/vitest.config.ts`

## Expected agent behavior

- Add or update the colocated auth page test.
- Use Vitest `vi` mocks for hooks and services.
- Render with router, Redux provider, and i18n where required.
- Assert user-visible behavior rather than implementation details when practical.

## What reviewer should check

- Test uses Vitest APIs, not Jest globals that are not available.
- Required providers are included.
- Translation text or keys are stable for the assertion.
- The test does not rely on real network, storage, or browser APIs.

## Validation commands

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
