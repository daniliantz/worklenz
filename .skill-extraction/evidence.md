# Repo Skill Extraction Evidence

## Repository

- Name: worklenz
- Root: /Users/artem/Desktop/ai-coding/worklenz
- Analyzed files: 4385
- Package manager: npm
- Package bins: none

## Detected Stack

- React
- Vite
- Express
- TypeScript
- Tailwind CSS
- Node.js

## Languages

- JavaScript
- JSON
- TypeScript
- TypeScript React
- CSS
- Markdown
- SCSS

## Package Scripts

- worklenz-backend:test: cd worklenz-backend && npm run test
- worklenz-backend:start: cd worklenz-backend && npm run start
- worklenz-backend:dev: cd worklenz-backend && npm run dev
- worklenz-backend:dev:all: cd worklenz-backend && npm run dev:all
- worklenz-backend:build: cd worklenz-backend && npm run build
- worklenz-backend:build:dev: cd worklenz-backend && npm run build:dev
- worklenz-backend:build:prod: cd worklenz-backend && npm run build:prod
- worklenz-backend:clean: cd worklenz-backend && npm run clean
- worklenz-backend:compile: cd worklenz-backend && npm run compile
- worklenz-backend:compile:dev: cd worklenz-backend && npm run compile:dev
- worklenz-backend:compile:prod: cd worklenz-backend && npm run compile:prod
- worklenz-backend:copy: cd worklenz-backend && npm run copy
- worklenz-backend:copy:assets: cd worklenz-backend && npm run copy:assets
- worklenz-backend:copy:views: cd worklenz-backend && npm run copy:views
- worklenz-backend:copy:config: cd worklenz-backend && npm run copy:config
- worklenz-backend:copy:shared: cd worklenz-backend && npm run copy:shared
- worklenz-backend:watch: cd worklenz-backend && npm run watch
- worklenz-backend:watch:ts: cd worklenz-backend && npm run watch:ts
- worklenz-backend:watch:assets: cd worklenz-backend && npm run watch:assets
- worklenz-backend:minify: cd worklenz-backend && npm run minify
- worklenz-backend:compress: cd worklenz-backend && npm run compress
- worklenz-backend:swagger: cd worklenz-backend && npm run swagger
- worklenz-backend:inline-queries: cd worklenz-backend && npm run inline-queries
- worklenz-backend:sonar: cd worklenz-backend && npm run sonar
- worklenz-backend:tsc: cd worklenz-backend && npm run tsc
- worklenz-backend:test:watch: cd worklenz-backend && npm run test:watch
- worklenz-frontend:start: cd worklenz-frontend && npm run start
- worklenz-frontend:dev: cd worklenz-frontend && npm run dev
- worklenz-frontend:prebuild: cd worklenz-frontend && npm run prebuild
- worklenz-frontend:build: cd worklenz-frontend && npm run build
- worklenz-frontend:dev-build: cd worklenz-frontend && npm run dev-build
- worklenz-frontend:serve: cd worklenz-frontend && npm run serve
- worklenz-frontend:format: cd worklenz-frontend && npm run format
- worklenz-frontend:test: cd worklenz-frontend && npm run test
- worklenz-frontend:test:run: cd worklenz-frontend && npm run test:run
- worklenz-frontend:test:coverage: cd worklenz-frontend && npm run test:coverage
- worklenz-frontend:test:ui: cd worklenz-frontend && npm run test:ui

## Important Directories

- src: main source tree (3726 detected files)
- public: static assets (2909 detected files)
- locales: locale dictionaries (966 detected files)
- components: shared UI components (319 detected files)
- pages: route-level page components (244 detected files)
- features: feature modules and state (133 detected files)
- types: shared type definitions (99 detected files)
- auth: authentication and authorization code (90 detected files)
- controllers: controller layer (84 detected files)
- routes: HTTP route definitions (68 detected files)
- shared: shared adapters and utilities (58 detected files)
- commands: CLI or task command modules (57 detected files)
- middlewares: request middleware (53 detected files)
- api: API surface (49 detected files)
- ui: UI primitives and shared components (48 detected files)
- validators: validation helpers (47 detected files)
- i18n: localization and i18n code (41 detected files)
- hooks: shared hooks (29 detected files)
- content: content data and content models (18 detected files)
- services: service layer (16 detected files)
- views: view-level UI modules (15 detected files)
- app: application routes or app-level source (14 detected files)
- models: domain or DTO models (7 detected files)
- docs: project documentation (6 detected files)
- cli: CLI command code (6 detected files)
- layouts: layout and shell components (6 detected files)
- lib: shared application utilities (4 detected files)
- styles: global styles (4 detected files)
- scripts: project scripts and tooling (3 detected files)
- tests: test suite (3 detected files)
- clients: API or integration clients (3 detected files)
- client: API or integration client code (3 detected files)
- bin: CLI entry points (2 detected files)
- messages: translation messages (2 detected files)

## Routes And APIs

- express: Express route or app setup was detected. (20 files)
- node-http-routes: Node HTTP routing files or dependencies were detected. (20 files)

## Tests

- vitest: 9 files; commands: worklenz-backend:test: cd worklenz-backend && npm run test, worklenz-backend:test:watch: cd worklenz-backend && npm run test:watch, worklenz-frontend:test: cd worklenz-frontend && npm run test, worklenz-frontend:test:run: cd worklenz-frontend && npm run test:run, worklenz-frontend:test:coverage: cd worklenz-frontend && npm run test:coverage, worklenz-frontend:test:ui: cd worklenz-frontend && npm run test:ui
- jest: 9 files; commands: worklenz-backend:test: cd worklenz-backend && npm run test, worklenz-backend:test:watch: cd worklenz-backend && npm run test:watch, worklenz-frontend:test: cd worklenz-frontend && npm run test, worklenz-frontend:test:run: cd worklenz-frontend && npm run test:run, worklenz-frontend:test:coverage: cd worklenz-frontend && npm run test:coverage, worklenz-frontend:test:ui: cd worklenz-frontend && npm run test:ui
- testing-library: 9 files; commands: worklenz-backend:test: cd worklenz-backend && npm run test, worklenz-backend:test:watch: cd worklenz-backend && npm run test:watch, worklenz-frontend:test: cd worklenz-frontend && npm run test, worklenz-frontend:test:run: cd worklenz-frontend && npm run test:run, worklenz-frontend:test:coverage: cd worklenz-frontend && npm run test:coverage, worklenz-frontend:test:ui: cd worklenz-frontend && npm run test:ui

## Candidate Evidence

### Add or modify Node API endpoints

- Confidence: 0.92
- Summary: Capture server route conventions, validation, service boundaries, and error handling.
- pattern: Node HTTP routing files or dependencies were detected.
- pattern: Express route or app setup was detected.
- file (worklenz-backend/src/controllers/access-controls-controller.ts): API route/controller example.
- file (worklenz-backend/src/controllers/account-deletion-controller.ts): API route/controller example.
- file (worklenz-backend/src/controllers/activity-logs-controller.ts): API route/controller example.
- file (worklenz-backend/src/controllers/admin-center-controller.ts): API route/controller example.
- file (worklenz-backend/src/controllers/attachment-controller.ts): API route/controller example.
- file (worklenz-backend/src/controllers/auth-controller.ts): API route/controller example.
- file (worklenz-backend/src/controllers/aws-ses-controller.ts): API route/controller example.
- file (worklenz-backend/src/controllers/billing-controller.ts): API route/controller example.

### Add screens using the repository layout workflow

- Confidence: 0.91
- Summary: Capture how this repository creates screen/page files, applies layouts or shells, composes shared UI, updates navigation, and validates UI route changes.
- directory (pages): route-level page components (244 detected files)
- directory (routes): HTTP route definitions (68 detected files)
- directory (views): view-level UI modules (15 detected files)
- directory (app): application routes or app-level source (14 detected files)
- directory (layouts): layout and shell components (6 detected files)
- directory (components): shared UI components (319 detected files)
- directory (shared): shared adapters and utilities (58 detected files)
- directory (ui): UI primitives and shared components (48 detected files)
- directory (styles): global styles (4 detected files)
- file (worklenz-backend/src/app.ts): Route/page example involved in screen creation.
- file (worklenz-backend/src/controllers/auth-controller.ts): Route/page example involved in screen creation.
- file (worklenz-backend/src/controllers/index-controller.ts): Route/page example involved in screen creation.
- file (worklenz-backend/src/decorators/handle-exceptions.ts): Route/page example involved in screen creation.
- file (worklenz-backend/src/interfaces/worklenz-request.ts): Route/page example involved in screen creation.
- file (worklenz-backend/src/interfaces/worklenz-response.ts): Route/page example involved in screen creation.
- file (worklenz-backend/src/middlewares/image-to-webp.ts): Route/page example involved in screen creation.
- file (worklenz-backend/src/middlewares/map-tasks-to-bulk-update.ts): Route/page example involved in screen creation.
- script: worklenz-backend:test: cd worklenz-backend && npm run test
- script: worklenz-backend:dev: cd worklenz-backend && npm run dev
- script: worklenz-backend:dev:all: cd worklenz-backend && npm run dev:all
- script: worklenz-backend:build: cd worklenz-backend && npm run build
- script: worklenz-backend:build:dev: cd worklenz-backend && npm run build:dev
- script: worklenz-backend:build:prod: cd worklenz-backend && npm run build:prod
- script: worklenz-backend:compile:dev: cd worklenz-backend && npm run compile:dev
- script: worklenz-backend:test:watch: cd worklenz-backend && npm run test:watch
- script: worklenz-frontend:dev: cd worklenz-frontend && npm run dev
- script: worklenz-frontend:prebuild: cd worklenz-frontend && npm run prebuild
- script: worklenz-frontend:build: cd worklenz-frontend && npm run build
- script: worklenz-frontend:dev-build: cd worklenz-frontend && npm run dev-build
- script: worklenz-frontend:test: cd worklenz-frontend && npm run test
- script: worklenz-frontend:test:run: cd worklenz-frontend && npm run test:run
- script: worklenz-frontend:test:coverage: cd worklenz-frontend && npm run test:coverage
- script: worklenz-frontend:test:ui: cd worklenz-frontend && npm run test:ui

### Add or update tests using repository conventions

- Confidence: 0.9
- Summary: Capture this repository's test tools, file placement, naming, and validation commands.
- pattern: Detected vitest test workflow.
- file (worklenz-backend/src/tests/.gitkeep): Test file example.
- file (worklenz-backend/src/tests/constants.spec.ts): Test file example.
- file (worklenz-backend/src/tests/test.spec.ts): Test file example.
- file (worklenz-frontend/src/pages/auth/__tests__/AuthenticatingPage.test.tsx): Test file example.
- file (worklenz-frontend/src/pages/auth/__tests__/ForgotPasswordPage.test.tsx): Test file example.
- file (worklenz-frontend/src/pages/auth/__tests__/LoggingOutPage.test.tsx): Test file example.
- file (worklenz-frontend/src/pages/auth/__tests__/LoginPage.test.tsx): Test file example.
- file (worklenz-frontend/src/pages/auth/__tests__/SignupPage.test.tsx): Test file example.
- file (worklenz-frontend/src/pages/auth/__tests__/VerifyResetEmailPage.test.tsx): Test file example.
- script: worklenz-backend:test: cd worklenz-backend && npm run test
- script: worklenz-backend:test:watch: cd worklenz-backend && npm run test:watch
- script: worklenz-frontend:test: cd worklenz-frontend && npm run test
- script: worklenz-frontend:test:run: cd worklenz-frontend && npm run test:run
- script: worklenz-frontend:test:coverage: cd worklenz-frontend && npm run test:coverage
- script: worklenz-frontend:test:ui: cd worklenz-frontend && npm run test:ui

### Add or modify React components using project conventions

- Confidence: 0.88
- Summary: Capture component placement, styling, import, export, and validation conventions that are specific to this repository.
- directory (components): shared UI components (319 detected files)
- directory (pages): route-level page components (244 detected files)
- directory (shared): shared adapters and utilities (58 detected files)
- directory (ui): UI primitives and shared components (48 detected files)
- directory (styles): global styles (4 detected files)
- config (worklenz-backend/.eslintrc.json): Relevant eslint config for component work.
- config (worklenz-backend/tsconfig.json): Relevant typescript config for component work.
- config (worklenz-frontend/.prettierrc): Relevant prettier config for component work.
- config (worklenz-frontend/tailwind.config.js): Relevant tailwind config for component work.
- config (worklenz-frontend/tsconfig.json): Relevant typescript config for component work.
- config (worklenz-backend/.eslintrc.json): Relevant eslint config for component work.
- config (worklenz-backend/tsconfig.json): Relevant typescript config for component work.
- config (worklenz-frontend/.prettierrc): Relevant prettier config for component work.
- script: worklenz-backend:test: cd worklenz-backend && npm run test
- script: worklenz-backend:build: cd worklenz-backend && npm run build
- script: worklenz-backend:build:dev: cd worklenz-backend && npm run build:dev
- script: worklenz-backend:build:prod: cd worklenz-backend && npm run build:prod
- script: worklenz-backend:test:watch: cd worklenz-backend && npm run test:watch
- script: worklenz-frontend:prebuild: cd worklenz-frontend && npm run prebuild
- script: worklenz-frontend:build: cd worklenz-frontend && npm run build
- script: worklenz-frontend:dev-build: cd worklenz-frontend && npm run dev-build
- script: worklenz-frontend:test: cd worklenz-frontend && npm run test
- script: worklenz-frontend:test:run: cd worklenz-frontend && npm run test:run
- script: worklenz-frontend:test:coverage: cd worklenz-frontend && npm run test:coverage
- script: worklenz-frontend:test:ui: cd worklenz-frontend && npm run test:ui

### Wire frontend API client calls

- Confidence: 0.88
- Summary: Capture how this repository adds frontend API/service calls, shared response types, request helpers, hooks, and error-handling conventions.
- directory (api): API surface (49 detected files)
- directory (services): service layer (16 detected files)
- directory (clients): API or integration clients (3 detected files)
- directory (client): API or integration client code (3 detected files)
- directory (types): shared type definitions (99 detected files)
- directory (shared): shared adapters and utilities (58 detected files)
- directory (hooks): shared hooks (29 detected files)
- directory (models): domain or DTO models (7 detected files)
- directory (lib): shared application utilities (4 detected files)
- script: worklenz-backend:test: cd worklenz-backend && npm run test
- script: worklenz-backend:build: cd worklenz-backend && npm run build
- script: worklenz-backend:build:dev: cd worklenz-backend && npm run build:dev
- script: worklenz-backend:build:prod: cd worklenz-backend && npm run build:prod
- script: worklenz-backend:test:watch: cd worklenz-backend && npm run test:watch
- script: worklenz-frontend:prebuild: cd worklenz-frontend && npm run prebuild
- script: worklenz-frontend:build: cd worklenz-frontend && npm run build
- script: worklenz-frontend:dev-build: cd worklenz-frontend && npm run dev-build
- script: worklenz-frontend:test: cd worklenz-frontend && npm run test
- script: worklenz-frontend:test:run: cd worklenz-frontend && npm run test:run
- script: worklenz-frontend:test:coverage: cd worklenz-frontend && npm run test:coverage
- script: worklenz-frontend:test:ui: cd worklenz-frontend && npm run test:ui

### Add localization using repository conventions

- Confidence: 0.87
- Summary: Capture how this repository stores translation messages, wires locale-aware routes/components, and validates localization changes.
- directory (locales): locale dictionaries (966 detected files)
- directory (i18n): localization and i18n code (41 detected files)
- directory (messages): translation messages (2 detected files)
- file (worklenz-backend/src/app.ts): Route/component example that may be locale-aware.
- file (worklenz-backend/src/controllers/auth-controller.ts): Route/component example that may be locale-aware.
- file (worklenz-backend/src/controllers/index-controller.ts): Route/component example that may be locale-aware.
- file (worklenz-backend/src/decorators/handle-exceptions.ts): Route/component example that may be locale-aware.
- file (worklenz-backend/src/interfaces/worklenz-request.ts): Route/component example that may be locale-aware.
- file (worklenz-backend/src/interfaces/worklenz-response.ts): Route/component example that may be locale-aware.
- script: worklenz-backend:test: cd worklenz-backend && npm run test
- script: worklenz-backend:build: cd worklenz-backend && npm run build
- script: worklenz-backend:build:dev: cd worklenz-backend && npm run build:dev
- script: worklenz-backend:build:prod: cd worklenz-backend && npm run build:prod
- script: worklenz-backend:test:watch: cd worklenz-backend && npm run test:watch
- script: worklenz-frontend:prebuild: cd worklenz-frontend && npm run prebuild
- script: worklenz-frontend:build: cd worklenz-frontend && npm run build
- script: worklenz-frontend:dev-build: cd worklenz-frontend && npm run dev-build
- script: worklenz-frontend:test: cd worklenz-frontend && npm run test
- script: worklenz-frontend:test:run: cd worklenz-frontend && npm run test:run
- script: worklenz-frontend:test:coverage: cd worklenz-frontend && npm run test:coverage
- script: worklenz-frontend:test:ui: cd worklenz-frontend && npm run test:ui

### Wire forms and validation

- Confidence: 0.85
- Summary: Capture how this repository structures forms, validation schemas, submit flows, API handoff, and field/error display conventions.
- directory (validators): validation helpers (47 detected files)
- directory (components): shared UI components (319 detected files)
- directory (features): feature modules and state (133 detected files)
- directory (types): shared type definitions (99 detected files)
- directory (api): API surface (49 detected files)
- directory (hooks): shared hooks (29 detected files)
- directory (services): service layer (16 detected files)
- script: worklenz-backend:test: cd worklenz-backend && npm run test
- script: worklenz-backend:build: cd worklenz-backend && npm run build
- script: worklenz-backend:build:dev: cd worklenz-backend && npm run build:dev
- script: worklenz-backend:build:prod: cd worklenz-backend && npm run build:prod
- script: worklenz-backend:test:watch: cd worklenz-backend && npm run test:watch
- script: worklenz-frontend:prebuild: cd worklenz-frontend && npm run prebuild
- script: worklenz-frontend:build: cd worklenz-frontend && npm run build
- script: worklenz-frontend:dev-build: cd worklenz-frontend && npm run dev-build
- script: worklenz-frontend:test: cd worklenz-frontend && npm run test
- script: worklenz-frontend:test:run: cd worklenz-frontend && npm run test:run
- script: worklenz-frontend:test:coverage: cd worklenz-frontend && npm run test:coverage
- script: worklenz-frontend:test:ui: cd worklenz-frontend && npm run test:ui

### Work on the repository CLI entrypoint

- Confidence: 0.84
- Summary: Capture how this repository exposes a Node CLI, connects package bin entries to source entrypoints, parses arguments, runs commands, and validates builds.
- directory (commands): CLI or task command modules (57 detected files)
- directory (cli): CLI command code (6 detected files)
- directory (scripts): project scripts and tooling (3 detected files)
- directory (bin): CLI entry points (2 detected files)
- script: worklenz-backend:test: cd worklenz-backend && npm run test
- script: worklenz-backend:start: cd worklenz-backend && npm run start
- script: worklenz-backend:dev: cd worklenz-backend && npm run dev
- script: worklenz-backend:dev:all: cd worklenz-backend && npm run dev:all
- script: worklenz-backend:build: cd worklenz-backend && npm run build
- script: worklenz-backend:build:dev: cd worklenz-backend && npm run build:dev
- script: worklenz-backend:build:prod: cd worklenz-backend && npm run build:prod
- script: worklenz-backend:compile:dev: cd worklenz-backend && npm run compile:dev
- script: worklenz-backend:test:watch: cd worklenz-backend && npm run test:watch
- script: worklenz-frontend:start: cd worklenz-frontend && npm run start
- script: worklenz-frontend:dev: cd worklenz-frontend && npm run dev
- script: worklenz-frontend:prebuild: cd worklenz-frontend && npm run prebuild
- script: worklenz-frontend:build: cd worklenz-frontend && npm run build
- script: worklenz-frontend:dev-build: cd worklenz-frontend && npm run dev-build
- script: worklenz-frontend:test: cd worklenz-frontend && npm run test
- script: worklenz-frontend:test:run: cd worklenz-frontend && npm run test:run
- script: worklenz-frontend:test:coverage: cd worklenz-frontend && npm run test:coverage
- script: worklenz-frontend:test:ui: cd worklenz-frontend && npm run test:ui

### Add or extend frontend feature modules

- Confidence: 0.83
- Summary: Capture how this repository groups feature-level UI, hooks, API access, types, and state when adding or extending a product feature.
- directory (features): feature modules and state (133 detected files)
- directory (components): shared UI components (319 detected files)
- directory (types): shared type definitions (99 detected files)
- directory (api): API surface (49 detected files)
- directory (hooks): shared hooks (29 detected files)
- directory (services): service layer (16 detected files)
- config (worklenz-backend/.eslintrc.json): Relevant eslint config for feature-module work.
- config (worklenz-backend/tsconfig.json): Relevant typescript config for feature-module work.
- config (worklenz-frontend/tsconfig.json): Relevant typescript config for feature-module work.
- config (worklenz-frontend/vitest.config.ts): Relevant vitest config for feature-module work.
- script: worklenz-backend:test: cd worklenz-backend && npm run test
- script: worklenz-backend:build: cd worklenz-backend && npm run build
- script: worklenz-backend:build:dev: cd worklenz-backend && npm run build:dev
- script: worklenz-backend:build:prod: cd worklenz-backend && npm run build:prod
- script: worklenz-backend:test:watch: cd worklenz-backend && npm run test:watch
- script: worklenz-frontend:prebuild: cd worklenz-frontend && npm run prebuild
- script: worklenz-frontend:build: cd worklenz-frontend && npm run build
- script: worklenz-frontend:dev-build: cd worklenz-frontend && npm run dev-build
- script: worklenz-frontend:test: cd worklenz-frontend && npm run test
- script: worklenz-frontend:test:run: cd worklenz-frontend && npm run test:run
- script: worklenz-frontend:test:coverage: cd worklenz-frontend && npm run test:coverage
- script: worklenz-frontend:test:ui: cd worklenz-frontend && npm run test:ui

### Work with authentication and access control

- Confidence: 0.83
- Summary: Capture this repository's auth, middleware, guard, permission, route protection, and validation conventions.
- directory (auth): authentication and authorization code (90 detected files)
- directory (middlewares): request middleware (53 detected files)
- directory (controllers): controller layer (84 detected files)
- directory (routes): HTTP route definitions (68 detected files)
- directory (api): API surface (49 detected files)
- file (worklenz-backend/src/app.ts): Route example that may participate in access control.
- file (worklenz-backend/src/controllers/auth-controller.ts): Route example that may participate in access control.
- file (worklenz-backend/src/controllers/index-controller.ts): Route example that may participate in access control.
- file (worklenz-backend/src/decorators/handle-exceptions.ts): Route example that may participate in access control.
- file (worklenz-backend/src/interfaces/worklenz-request.ts): Route example that may participate in access control.
- file (worklenz-backend/src/interfaces/worklenz-response.ts): Route example that may participate in access control.
- script: worklenz-backend:test: cd worklenz-backend && npm run test
- script: worklenz-backend:build: cd worklenz-backend && npm run build
- script: worklenz-backend:build:dev: cd worklenz-backend && npm run build:dev
- script: worklenz-backend:build:prod: cd worklenz-backend && npm run build:prod
- script: worklenz-backend:test:watch: cd worklenz-backend && npm run test:watch
- script: worklenz-frontend:prebuild: cd worklenz-frontend && npm run prebuild
- script: worklenz-frontend:build: cd worklenz-frontend && npm run build
- script: worklenz-frontend:dev-build: cd worklenz-frontend && npm run dev-build
- script: worklenz-frontend:test: cd worklenz-frontend && npm run test
- script: worklenz-frontend:test:run: cd worklenz-frontend && npm run test:run
- script: worklenz-frontend:test:coverage: cd worklenz-frontend && npm run test:coverage
- script: worklenz-frontend:test:ui: cd worklenz-frontend && npm run test:ui

### Update frontend store and state workflow

- Confidence: 0.76
- Summary: Capture how this repository adds store/state/cache behavior, registers providers or slices, exposes selectors/hooks, and validates stateful UI changes.
- directory (features): feature modules and state (133 detected files)
- directory (hooks): shared hooks (29 detected files)
- directory (types): shared type definitions (99 detected files)
- script: worklenz-backend:test: cd worklenz-backend && npm run test
- script: worklenz-backend:build: cd worklenz-backend && npm run build
- script: worklenz-backend:build:dev: cd worklenz-backend && npm run build:dev
- script: worklenz-backend:build:prod: cd worklenz-backend && npm run build:prod
- script: worklenz-backend:test:watch: cd worklenz-backend && npm run test:watch
- script: worklenz-frontend:prebuild: cd worklenz-frontend && npm run prebuild
- script: worklenz-frontend:build: cd worklenz-frontend && npm run build
- script: worklenz-frontend:dev-build: cd worklenz-frontend && npm run dev-build
- script: worklenz-frontend:test: cd worklenz-frontend && npm run test
- script: worklenz-frontend:test:run: cd worklenz-frontend && npm run test:run
- script: worklenz-frontend:test:coverage: cd worklenz-frontend && npm run test:coverage
- script: worklenz-frontend:test:ui: cd worklenz-frontend && npm run test:ui

### Update SEO metadata and sitemap workflow

- Confidence: 0.73
- Summary: Capture how this repository manages page metadata, sitemap/robots files, manifest data, content-derived SEO fields, and validation for public routes.
- directory (content): content data and content models (18 detected files)
- script: worklenz-backend:test: cd worklenz-backend && npm run test
- script: worklenz-backend:build: cd worklenz-backend && npm run build
- script: worklenz-backend:build:dev: cd worklenz-backend && npm run build:dev
- script: worklenz-backend:build:prod: cd worklenz-backend && npm run build:prod
- script: worklenz-backend:test:watch: cd worklenz-backend && npm run test:watch
- script: worklenz-frontend:prebuild: cd worklenz-frontend && npm run prebuild
- script: worklenz-frontend:build: cd worklenz-frontend && npm run build
- script: worklenz-frontend:dev-build: cd worklenz-frontend && npm run dev-build
- script: worklenz-frontend:test: cd worklenz-frontend && npm run test
- script: worklenz-frontend:test:run: cd worklenz-frontend && npm run test:run
- script: worklenz-frontend:test:coverage: cd worklenz-frontend && npm run test:coverage
- script: worklenz-frontend:test:ui: cd worklenz-frontend && npm run test:ui

### Work safely around generated and do-not-edit files

- Confidence: 0.72
- Summary: Capture repository-specific generated files, lockfiles, and safe edit boundaries.
- pattern: Generated file pattern: *openapi* / *swagger*
- pattern: Do-not-edit pattern: package-lock.json
- pattern: Do-not-edit pattern: *openapi* / *swagger*
