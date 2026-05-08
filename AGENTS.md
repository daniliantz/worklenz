<!-- rse-project:start -->
# Worklenz Agent Guide

## Project Overview

Worklenz is a self-hosted project management application split into two npm packages:

- `worklenz-backend`: Express, TypeScript, PostgreSQL, Passport session auth, Socket.IO, Pug/static serving, database SQL and migrations.
- `worklenz-frontend`: Vite, React, TypeScript, React Router, Redux Toolkit, RTK Query, Ant Design, Tailwind CSS, i18next.

Root-level Docker and management files (`docker-compose.yaml`, `manage.sh`, `quick-setup.sh`, `scripts/db-init-wrapper.sh`) support local/self-hosted deployment.

## Detected Stack

- Package manager: npm
- Backend: Node.js 20+, Express, TypeScript, Jest, PostgreSQL, Socket.IO, Passport, Pug
- Frontend: React 18, Vite, TypeScript, Vitest, React Testing Library, React Router, Redux Toolkit, Ant Design, Tailwind CSS, i18next
- Deployment/runtime: Docker Compose, nginx, PostgreSQL, Redis, MinIO/S3-compatible storage

## Common Commands

- Backend tests: `cd worklenz-backend && npm run test`
- Backend dev build: `cd worklenz-backend && npm run build:dev`
- Backend production build: `cd worklenz-backend && npm run build:prod`
- Backend full build: `cd worklenz-backend && npm run build`
- Backend development server/watch: `cd worklenz-backend && npm run dev:all`
- Frontend tests: `cd worklenz-frontend && npm run test:run`
- Frontend interactive tests: `cd worklenz-frontend && npm run test`
- Frontend build: `cd worklenz-frontend && npm run build`
- Frontend dev server: `cd worklenz-frontend && npm run dev`
- Frontend format: `cd worklenz-frontend && npm run format`

Run the narrowest relevant commands first, then run package builds when route, type, bundling, or shared API contracts changed.

## Repository Structure

- `worklenz-backend/src/app.ts`: Express app setup, middleware, CSRF exclusions, route mounting, static serving, error handler.
- `worklenz-backend/src/routes/apis`: authenticated `/api/v1` routers.
- `worklenz-backend/src/routes/auth`: `/secure` authentication routes.
- `worklenz-backend/src/controllers`: controller classes using `WorklenzControllerBase`, `HandleExceptions`, and `ServerResponse`.
- `worklenz-backend/src/middlewares/validators`: endpoint validators and permission validators.
- `worklenz-backend/src/socket.io`: Socket.IO event enum, registration, command handlers, utilities.
- `worklenz-backend/database`: database initialization SQL and ordered migration files.
- `worklenz-frontend/src/app/routes`: React Router route arrays and guards.
- `worklenz-frontend/src/layouts`: route shells for authenticated, main, settings, reporting, admin center, and auth views.
- `worklenz-frontend/src/pages`: route-level pages.
- `worklenz-frontend/src/components`: shared UI and product components.
- `worklenz-frontend/src/features`: Redux slices, feature UI, and feature-local behavior.
- `worklenz-frontend/src/api`: frontend API services, Axios client, and RTK Query APIs.
- `worklenz-frontend/public/locales` and `worklenz-backend/src/public/locales`: locale JSON assets used by Vite/dev and backend-served static builds.

## Development Conventions

- Backend API responses generally use `new ServerResponse(done, body, message)` from `worklenz-backend/src/models/server-response.ts`.
- Backend API routes under `/api/v1` are session-protected by `app.ts`; public/auth flows use `/secure`, `/public`, or explicit webhook routes.
- Backend route handlers should be wrapped with `safeControllerFunction(...)`; controller methods that may throw should use `@HandleExceptions()`.
- Backend validators return `ServerResponse` errors and often use HTTP 200 for business validation failures.
- Frontend API services should use `worklenz-frontend/src/api/api-client.ts` unless adding an RTK Query service that follows the existing CSRF setup.
- Frontend import aliases are configured in `worklenz-frontend/tsconfig.json` and `worklenz-frontend/vitest.config.ts`.
- Prefer Ant Design components and icons from `worklenz-frontend/src/shared/antd-imports.ts` to keep imports consistent.
- Route-level screens live in `worklenz-frontend/src/pages`; route arrays and menu constants wire navigation.
- Use `useDocumentTitle` from `worklenz-frontend/src/hooks/useDoumentTItle.ts` on user-facing pages.
- Use typed Redux hooks from `worklenz-frontend/src/hooks/useAppDispatch.ts` and `worklenz-frontend/src/hooks/useAppSelector.ts`.

## Testing And Validation Rules

- Backend endpoint, controller, socket, database, auth, or middleware changes: run `cd worklenz-backend && npm run test` and at least `cd worklenz-backend && npm run build:dev`; use `build:prod` for production/static-serving or compression-sensitive changes.
- Frontend route, page, component, API client, i18n, form, auth, store, or test changes: run `cd worklenz-frontend && npm run test:run` and `cd worklenz-frontend && npm run build`.
- Cross-stack API contract changes should run both backend and frontend validation commands.
- For UI route changes, start `cd worklenz-frontend && npm run dev` and verify the route in a browser when feasible.
- For database migrations, inspect `worklenz-backend/database/README.md` and `worklenz-backend/database/migrations/README.md`; validate SQL against a local database when possible.

## Repo Skills

Repo-specific Codex skills live in `.agents/skills`.

Use them before editing related workflows:

- `node-api-endpoints`: backend Express API routes, controllers, validators, response shapes.
- `database-migrations-workflow`: database SQL, migration ordering, PostgreSQL functions/triggers.
- `realtime-socket-events`: Socket.IO event enum sync, backend command registration, frontend listeners/emitters.
- `frontend-screen-routing`: React Router pages, layouts, guarded route arrays, sidebar/menu constants.
- `frontend-api-client-workflow`: Axios API services, RTK Query services, shared response types.
- `frontend-state-store-workflow`: Redux Toolkit slices, RTK Query registration, typed hooks.
- `antd-form-validation-workflow`: Ant Design forms, submit flows, localized field errors.
- `localization-workflow`: i18next namespaces and locale JSON in both frontend and backend public trees.
- `auth-access-workflow`: Passport/session auth, CSRF/session behavior, frontend guards and redirects.
- `repo-test-workflow`: Jest/Vitest placement, mocks, providers, validation commands.
- `antd-ui-component-conventions`: shared UI components, Ant Design imports, Tailwind/theme conventions.
- `generated-files-safety`: lockfiles, TinyMCE copied assets, Swagger output, compressed/build artifacts.

Each skill includes `references/evidence.md` and `references/review-example.md`; read those references when reviewing whether the skill applies or when a task is ambiguous.

## Safety Rules

- Do not commit generated skill or source changes unless explicitly asked.
- Do not include values from `.env` in code, docs, skills, or responses.
- Treat `package-lock.json` files as dependency-resolution artifacts; update them only through npm operations that intentionally change dependencies.
- Do not manually edit `worklenz-backend/src/public/tinymce/**` or frontend copied TinyMCE files; update dependencies or copy scripts instead.
- Do not hand-edit compressed `.gz` or `.br` build artifacts; regenerate with backend build scripts.
- Preserve existing user changes in the worktree. Do not run destructive git commands unless explicitly requested.
<!-- rse-project:end -->
