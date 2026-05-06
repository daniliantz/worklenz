# Example User Task

Add tests for a new auth page that lets users verify an invitation.

# Expected Skill Usage

Codex should load `repo-test-workflow` before writing tests because the task requires the frontend Vitest wrappers and mocking conventions.

# Relevant Files

- `worklenz-frontend/src/pages/auth/__tests__/LoginPage.test.tsx`
- `worklenz-frontend/src/pages/auth/__tests__/VerifyResetEmailPage.test.tsx`
- `worklenz-frontend/src/test/setup.ts`
- `worklenz-frontend/vitest.config.ts`
- `worklenz-frontend/package.json`

# Expected Agent Behavior

- Inspect nearby auth tests first.
- Create a colocated `__tests__/<Page>.test.tsx` file.
- Wrap the page with router, Redux provider, and i18n provider only as needed by the component.
- Mock navigation, dispatch, auth hooks, analytics hooks, and alert services consistently with nearby tests.
- Use `userEvent` and Testing Library assertions against rendered behavior.

# What Reviewer Should Check

- The test uses Vitest APIs (`vi`, `describe`, `it`, `expect`) rather than Jest globals when mocking.
- Required providers are present and minimal.
- Test i18n resources cover strings used by the component.
- Mocks do not hide the behavior under test.
- The validation command targets the changed test file or the full frontend test suite.

# Validation Commands

- `cd worklenz-frontend && npm run test:run -- src/pages/auth/__tests__/<Page>.test.tsx`
- `cd worklenz-frontend && npm run test:run`
- `git diff --check`
