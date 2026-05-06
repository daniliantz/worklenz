# Repo Skill Extraction Evidence

## Repository

- Name: worklenz
- Root: /Users/artem/Desktop/ai-coding/worklenz
- Analyzed files: 4385
- Package manager: npm

## Detected Stack

- React
- Vite
- Express
- TypeScript
- Tailwind CSS

## Languages

- JavaScript
- JSON
- TypeScript
- TypeScript React
- CSS
- Markdown
- SCSS

## Package Scripts

- None detected

## Important Directories

- src: main source tree (3726 detected files)
- public: static assets (520 detected files)
- docs: project documentation (12 detected files)

## Routes And APIs

- next-pages-router: Next.js Pages Router pages are present. (20 files)
- express: Express route or app setup was detected. (20 files)
- node-http-routes: Node HTTP routing files or dependencies were detected. (20 files)

## Tests

- vitest: 9 files; commands: none
- jest: 9 files; commands: none
- testing-library: 9 files; commands: none

## Candidate Evidence

### Add or modify Next.js Pages Router pages

- Confidence: 0.87
- Summary: Capture this repository's Pages Router conventions for pages, data loading, and validation.
- pattern: Next.js Pages Router pages are present.
- file (worklenz-frontend/src/pages/404-page/404-page.tsx): Pages Router example.
- file (worklenz-frontend/src/pages/GanttDemoPage.tsx): Pages Router example.
- file (worklenz-frontend/src/pages/account-setup/account-setup.tsx): Pages Router example.
- file (worklenz-frontend/src/pages/admin-center/admin-center-constants.ts): Pages Router example.
- file (worklenz-frontend/src/pages/admin-center/billing/billing.tsx): Pages Router example.
- file (worklenz-frontend/src/pages/admin-center/overview/overview.tsx): Pages Router example.
- file (worklenz-frontend/src/pages/admin-center/projects/projects.tsx): Pages Router example.
- file (worklenz-frontend/src/pages/admin-center/sidebar/sidebar.tsx): Pages Router example.

### Add or modify Node API endpoints

- Confidence: 0.85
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

### Add or update tests using repository conventions

- Confidence: 0.83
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

### Add or modify React components using project conventions

- Confidence: 0.78
- Summary: Capture component location, styling, TypeScript, and validation conventions that are specific to this repository.
- directory (src): main source tree (3726 detected files)
- config (worklenz-backend/.eslintrc.json): Relevant eslint config for component work.
- config (worklenz-backend/tsconfig.json): Relevant typescript config for component work.
- config (worklenz-frontend/.prettierrc): Relevant prettier config for component work.
- config (worklenz-frontend/tailwind.config.js): Relevant tailwind config for component work.
- config (worklenz-frontend/tsconfig.json): Relevant typescript config for component work.

### Work safely around generated and do-not-edit files

- Confidence: 0.72
- Summary: Capture repository-specific generated files, lockfiles, and safe edit boundaries.
- pattern: Generated file pattern: *openapi* / *swagger*
- pattern: Do-not-edit pattern: package-lock.json
- pattern: Do-not-edit pattern: *openapi* / *swagger*
