# Example User Task

Add a new admin center page for audit logs.

# Expected Skill Usage

Codex should load `vite-react-router-pages` before editing because the task changes a Worklenz menu-driven route and page under the Vite React Router setup.

# Relevant Files

- `worklenz-frontend/src/pages/admin-center/admin-center-constants.ts`
- `worklenz-frontend/src/app/routes/admin-center-routes.tsx`
- `worklenz-frontend/src/layouts/AdminCenterLayout.tsx`
- `worklenz-frontend/src/pages/admin-center/sidebar/sidebar.tsx`
- `worklenz-frontend/src/pages/admin-center`

# Expected Agent Behavior

- Inspect existing admin center pages such as `overview/overview.tsx` or `users/users.tsx`.
- Add the page under `worklenz-frontend/src/pages/admin-center/<name>/<name>.tsx`.
- Add a lazy import and menu item in `admin-center-constants.ts` using `React.createElement`.
- Preserve `AdminCenterGuard` behavior by relying on `admin-center-routes.tsx`.
- Add API service, feature state, or tests only if the page behavior requires them.

# What Reviewer Should Check

- The route appears through the admin center menu constant, not only in a route array.
- The path segment, key, and name match nearby admin center entries.
- The page is lazy loaded and uses existing layout and fallback behavior.
- Any data access goes through `src/api/api-client.ts` and a domain service.
- Validation commands were run or clearly reported as not run.

# Validation Commands

- `cd worklenz-frontend && npm run build`
- `cd worklenz-frontend && npm run test:run`
- `git diff --check`
