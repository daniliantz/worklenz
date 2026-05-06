<!-- repo-skill-extractor:start -->
# Worklenz Agent Notes

## Project Overview

Worklenz is an open-source project management application with a React frontend and an Express/PostgreSQL backend. The repository is split into `worklenz-frontend` and `worklenz-backend`; there are no root npm workspaces or root package scripts.

## Detected Stack

- Frontend: React 18, TypeScript, Vite, React Router, Redux Toolkit, Ant Design, Tailwind CSS, Vitest, Testing Library.
- Backend: Node.js 20+, Express, TypeScript, PostgreSQL, Redis, Socket.IO, Jest.
- Ops and local setup: Docker Compose, nginx, MinIO/S3-compatible storage, shell scripts in `quick-setup.sh` and `manage.sh`.

## Common Commands

- Frontend install: `cd worklenz-frontend && npm install`
- Frontend dev server: `cd worklenz-frontend && npm run dev`
- Frontend build: `cd worklenz-frontend && npm run build`
- Frontend tests: `cd worklenz-frontend && npm run test:run`
- Frontend format: `cd worklenz-frontend && npm run format`
- Backend install: `cd worklenz-backend && npm install`
- Backend dev server with watch: `cd worklenz-backend && npm run dev:all`
- Backend development compile: `cd worklenz-backend && npm run compile:dev`
- Backend build: `cd worklenz-backend && npm run build`
- Backend tests: `cd worklenz-backend && npm test`
- Backend Swagger generation after a backend build: `cd worklenz-backend && npm run swagger`
- Docker quick setup: `./quick-setup.sh`
- Docker service management: `./manage.sh status`, `./manage.sh logs`, `./manage.sh stop`, `./manage.sh start`

## Repository Structure

- `worklenz-frontend/src/app/routes`: Vite/React Router route arrays and route guards.
- `worklenz-frontend/src/pages`: route-level page components.
- `worklenz-frontend/src/components`: reusable and domain UI components.
- `worklenz-frontend/src/features`: Redux Toolkit slices and feature state.
- `worklenz-frontend/src/api`: frontend API service wrappers around `src/api/api-client.ts`.
- `worklenz-frontend/src/types`: shared frontend TypeScript API and UI models.
- `worklenz-frontend/src/shared/antd-imports.ts`: centralized Ant Design component and icon imports.
- `worklenz-backend/src/app.ts`: Express app setup, auth, CSRF, static serving, and route mounting.
- `worklenz-backend/src/routes/apis`: versioned API routers mounted under `/api/v1`.
- `worklenz-backend/src/controllers`: static controller methods for API handlers.
- `worklenz-backend/src/middlewares/validators`: Express validators used before controller handlers.
- `worklenz-backend/src/models/server-response.ts`: common API response envelope.
- `worklenz-backend/database`: SQL setup files and migration notes.
- `.agents/skills`: repo-specific Codex skills for future changes.

## Development Conventions

- Frontend routing uses Vite with `createBrowserRouter` from `react-router-dom`, not Next.js.
- Route pages are lazy-loaded and usually wrapped with `SuspenseFallback`; protected routes flow through guards in `worklenz-frontend/src/app/routes/index.tsx`.
- Settings, admin center, and reporting pages are menu-driven through constants in `worklenz-frontend/src/lib/settings/settings-constants.ts`, `worklenz-frontend/src/pages/admin-center/admin-center-constants.ts`, and `worklenz-frontend/src/lib/reporting/reporting-constants.ts`.
- Frontend imports should prefer aliases configured in `worklenz-frontend/vite.config.mts` and `worklenz-frontend/vitest.config.ts`, such as `@`, `@components`, `@features`, `@api`, and `@shared`.
- Frontend Ant Design imports should come from `worklenz-frontend/src/shared/antd-imports.ts` when available.
- Frontend API calls should go through `worklenz-frontend/src/api/api-client.ts` and domain services under `worklenz-frontend/src/api`.
- Redux slices should be registered in `worklenz-frontend/src/app/store.ts` when adding new persisted feature state.
- Backend API work normally touches a router in `worklenz-backend/src/routes/apis`, a controller in `worklenz-backend/src/controllers`, optional validators in `worklenz-backend/src/middlewares/validators`, and sometimes a matching frontend API service.
- Backend controllers generally extend `WorklenzControllerBase`, use static async methods, return `ServerResponse`, and rely on `@HandleExceptions()` plus `safeControllerFunction(...)` in routers.

## Testing And Validation

- Use frontend Vitest for React/UI tests. Existing examples live in `worklenz-frontend/src/pages/auth/__tests__`.
- Use backend Jest for backend tests. Existing examples live in `worklenz-backend/src/tests`.
- For frontend-only changes, prefer `cd worklenz-frontend && npm run test:run` and `cd worklenz-frontend && npm run build`.
- For backend-only changes, prefer `cd worklenz-backend && npm run compile:dev` and `cd worklenz-backend && npm test`.
- For docs or skill-only changes, at minimum run `git diff --check`.
- Choose targeted tests first when the changed area has nearby tests; run broader build/test commands when touching shared route, API, state, or config behavior.

## Repo Skills

Repo-specific skills live in `.agents/skills`:

- `vite-react-router-pages`: use for Worklenz frontend route pages, route arrays, guards, and menu-driven route constants.
- `node-api-endpoints`: use for Worklenz backend Express API routers, controllers, validators, and API response patterns.
- `repo-test-workflow`: use before adding or changing frontend Vitest tests or backend Jest tests.
- `frontend-component-conventions`: use for Worklenz frontend components, feature slices, API services, Ant Design imports, aliases, and i18n-aware UI work.
- `generated-files-safety`: use before touching generated outputs, vendored public assets, lockfiles, Swagger output, or environment placeholder files.

When a task matches one of these workflows, read that skill's `SKILL.md` before editing. Load the skill's `references/evidence.md` or `references/review-example.md` when you need the rationale, concrete examples, or reviewer checklist.

## Safety Rules

- Do not include secrets, tokens, private keys, certificate values, or real environment values in generated files or summaries.
- Do not edit `.env` values unless explicitly requested; prefer `.env.example` or `.env.template` for documented variable names.
- Do not hand-edit generated build outputs in `build`, `dist`, `out`, `.next`, coverage directories, or copied frontend TinyMCE assets.
- Treat `worklenz-frontend/public/env-config.js` as a development placeholder; production values are generated outside source control.
- Change `package-lock.json` files only as a result of package manager operations in the matching package directory.
- Avoid broad rewrites of vendored or minified assets, especially `worklenz-backend/src/public/tinymce`.
- Preserve user work in the working tree; do not revert unrelated changes.
<!-- repo-skill-extractor:end -->
