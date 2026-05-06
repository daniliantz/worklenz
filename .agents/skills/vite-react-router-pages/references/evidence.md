# Why This Skill Exists

The extractor found `worklenz-frontend/src/pages` and labeled it as Next.js Pages Router, but source inspection shows the frontend is Vite with React Router. Future page work needs the actual Worklenz routing workflow, not generic Next.js guidance.

# Detected Patterns

- Router creation uses `createBrowserRouter` in `worklenz-frontend/src/app/routes/index.tsx`.
- Route arrays are split by domain in `worklenz-frontend/src/app/routes`.
- Pages are lazy imported with `React.lazy` and wrapped in `Suspense` using `SuspenseFallback`.
- Settings, admin center, and reporting routes are generated from menu constants, so navigation and routing share the same source.
- Protected routes use Worklenz-specific guards for authentication, setup completion, admin access, and license expiry.

# Relevant Files

- `worklenz-frontend/package.json`
- `worklenz-frontend/vite.config.mts`
- `worklenz-frontend/src/App.tsx`
- `worklenz-frontend/src/app/routes/index.tsx`
- `worklenz-frontend/src/app/routes/main-routes.tsx`
- `worklenz-frontend/src/app/routes/auth-routes.tsx`
- `worklenz-frontend/src/app/routes/settings-routes.tsx`
- `worklenz-frontend/src/app/routes/admin-center-routes.tsx`
- `worklenz-frontend/src/app/routes/reporting-routes.tsx`
- `worklenz-frontend/src/lib/settings/settings-constants.ts`
- `worklenz-frontend/src/pages/admin-center/admin-center-constants.ts`
- `worklenz-frontend/src/lib/reporting/reporting-constants.ts`
- `worklenz-frontend/src/pages/auth/LoginPage.tsx`
- `worklenz-frontend/src/pages/auth/__tests__/LoginPage.test.tsx`

# Commands

- `cd worklenz-frontend && npm run dev`
- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
- `git diff --check`

# Confidence

0.86. The source confirms the routing pattern. The only uncertainty is whether every future page family should get tests, because existing tests are concentrated in auth pages.

# Risks / Uncertainty

- The static artifact's "Next.js Pages Router" label is a false positive from the `src/pages` directory name.
- Some route files duplicate `Suspense` wrapping while `index.tsx` also wraps guarded routes; follow nearby route style rather than trying to normalize everything.
- Admin/reporting/settings route additions can silently miss sidebar navigation if the menu constants are not updated.
