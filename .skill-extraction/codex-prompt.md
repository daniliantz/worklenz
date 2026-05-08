# Task: Generate repo-specific Codex skills

You are running inside a local Git repository on branch `rse/skills-main-2026-05-08-064028`, created from `main`.

Your task is to create high-quality, repo-specific Codex skills and a root `AGENTS.md` for this exact repository.

Use these local analysis artifacts first:

- `.skill-extraction/analysis.json`
- `.skill-extraction/facts.json`
- `.skill-extraction/candidates.json`
- `.skill-extraction/rejected-candidates.json`
- `.skill-extraction/evidence.md`
- `.skill-extraction/report.md`

Then inspect the actual source files before writing final skills. Do not rely only on the JSON artifacts.

The detected candidate list is a seed, not a cap. If source inspection reveals additional small, repo-specific workflows, create those skills too.

## Output to create

- `AGENTS.md`
- `.agents/skills/<skill-name>/SKILL.md`
- `.agents/skills/<skill-name>/references/evidence.md`
- `.agents/skills/<skill-name>/references/review-example.md`

## Hard rules

- Do not create generic skills.
- Do not create skills like "React best practices", "TypeScript basics", "Clean code", "Write tests", or "Use ESLint".
- Create only skills that encode project-specific workflows, conventions, architecture, validation steps, or recurring implementation patterns.
- Every skill must be useful for future coding tasks in this exact repository.
- Every skill must include concrete file and directory references that exist in this repo.
- Every skill must include validation steps.
- Every skill must include a review example.
- Every skill must explain when to use it and when not to use it.
- Do not include secrets, tokens, private keys, certificate values, or environment variable values.
- Do not dump large code blocks unless absolutely necessary.
- Prefer several small, task-oriented, high-quality skills over one broad layer skill when workflows have distinct triggers, files, traps, or validation steps.
- Do not collapse unrelated screen, API, store, form, auth, SEO, test, or tooling workflows into one mega-skill.
- Do not reject a narrow skill just because it is small; reject it only when it lacks repo-specific evidence or a realistic future task.
- Leave changes in the working tree; do not commit.

## Candidate skills to consider

### Add or modify Node API endpoints

- Suggested skill name: `node-api-endpoints`
- Confidence: 0.92
- Summary: Capture server route conventions, validation, service boundaries, and error handling.
- Reasons:
  - Node HTTP route patterns were detected.
  - Endpoint work usually needs repository-specific controller, service, validation, and test conventions.
- Relevant files:
  - `worklenz-backend/src/controllers/access-controls-controller.ts`
  - `worklenz-backend/src/controllers/account-deletion-controller.ts`
  - `worklenz-backend/src/controllers/activity-logs-controller.ts`
  - `worklenz-backend/src/controllers/admin-center-controller.ts`
  - `worklenz-backend/src/controllers/attachment-controller.ts`
  - `worklenz-backend/src/controllers/auth-controller.ts`
  - `worklenz-backend/src/controllers/aws-ses-controller.ts`
  - `worklenz-backend/src/controllers/billing-controller.ts`
  - `worklenz-backend/src/controllers/clients-controller.ts`
  - `worklenz-backend/src/controllers/custom-columns-controller.ts`
  - `worklenz-backend/src/controllers/gantt-controller.ts`
  - `worklenz-backend/src/controllers/home-page-controller.ts`
- Review example:
  - User task: Add a new API endpoint using the repository's existing server conventions.
  - Expected usage: Codex should use the skill before adding controllers, routes, services, validators, or endpoint tests.
  - Validation commands: cd worklenz-backend && npm run test, cd worklenz-backend && npm run build, cd worklenz-backend && npm run build:dev, cd worklenz-backend && npm run build:prod

### Add screens using the repository layout workflow

- Suggested skill name: `frontend-screen-layout-workflow`
- Confidence: 0.91
- Summary: Capture how this repository creates screen/page files, applies layouts or shells, composes shared UI, updates navigation, and validates UI route changes.
- Reasons:
  - Frontend route/page/screen or layout signals were detected.
  - New screen work is often a distinct project recipe involving route placement, layout composition, navigation data, metadata, and validation.
- Relevant files:
  - `worklenz-backend/src/app.ts`
  - `worklenz-backend/src/controllers/auth-controller.ts`
  - `worklenz-backend/src/controllers/index-controller.ts`
  - `worklenz-backend/src/decorators/handle-exceptions.ts`
  - `worklenz-backend/src/interfaces/worklenz-request.ts`
  - `worklenz-backend/src/interfaces/worklenz-response.ts`
  - `worklenz-backend/src/middlewares/image-to-webp.ts`
  - `worklenz-backend/src/middlewares/map-tasks-to-bulk-update.ts`
  - `worklenz-backend/src/middlewares/schema-validator.ts`
  - `worklenz-[REDACTED_SECRET]-validator.ts`
  - `worklenz-backend/src/middlewares/validators/body-name-validator.ts`
  - `worklenz-backend/src/middlewares/validators/bulk-tasks-phase-validators.ts`
  - `pages`
  - `routes`
  - `views`
  - `app`
  - `layouts`
  - `components`
  - `shared`
  - `ui`
- Review example:
  - User task: Add a new screen/page following the repository's existing layout and navigation conventions.
  - Expected usage: Codex should use the skill before creating screen/page files, choosing layout composition, touching navigation, or validating route-level UI work.
  - Validation commands: cd worklenz-backend && npm run test, cd worklenz-backend && npm run build, cd worklenz-backend && npm run build:dev, cd worklenz-backend && npm run build:prod

### Add or update tests using repository conventions

- Suggested skill name: `repo-test-workflow`
- Confidence: 0.9
- Summary: Capture this repository's test tools, file placement, naming, and validation commands.
- Reasons:
  - vitest test signals were detected.
  - Test changes are useful only when they follow project-specific placement, helpers, and commands.
- Relevant files:
  - `worklenz-backend/src/tests/.gitkeep`
  - `worklenz-backend/src/tests/constants.spec.ts`
  - `worklenz-backend/src/tests/test.spec.ts`
  - `worklenz-frontend/src/pages/auth/__tests__/AuthenticatingPage.test.tsx`
  - `worklenz-frontend/src/pages/auth/__tests__/ForgotPasswordPage.test.tsx`
  - `worklenz-frontend/src/pages/auth/__tests__/LoggingOutPage.test.tsx`
  - `worklenz-frontend/src/pages/auth/__tests__/LoginPage.test.tsx`
  - `worklenz-frontend/src/pages/auth/__tests__/SignupPage.test.tsx`
  - `worklenz-frontend/src/pages/auth/__tests__/VerifyResetEmailPage.test.tsx`
- Review example:
  - User task: Add or update tests for a change using this repository's test conventions.
  - Expected usage: Codex should use the skill before adding tests, choosing test location, or deciding validation commands.
  - Validation commands: cd worklenz-backend && npm run test, cd worklenz-backend && npm run build, cd worklenz-backend && npm run build:dev, cd worklenz-backend && npm run build:prod

### Add or modify React components using project conventions

- Suggested skill name: `react-component-conventions`
- Confidence: 0.88
- Summary: Capture component placement, styling, import, export, and validation conventions that are specific to this repository.
- Reasons:
  - React and component/source directories were detected.
  - Component work benefits from repo-specific placement, styling, import/export, and validation conventions.
- Relevant files:
  - `worklenz-backend/.eslintrc.json`
  - `worklenz-backend/jest.config.js`
  - `worklenz-backend/package.json`
  - `worklenz-backend/src/public/tinymce/package.json`
  - `worklenz-backend/tsconfig.json`
  - `worklenz-frontend/.prettierrc`
  - `worklenz-frontend/jest.config.js`
  - `worklenz-frontend/package.json`
  - `worklenz-frontend/postcss.config.js`
  - `worklenz-frontend/tailwind.config.js`
  - `worklenz-frontend/tsconfig.json`
  - `worklenz-frontend/vitest.config.ts`
  - `components`
  - `pages`
  - `shared`
- Review example:
  - User task: Add a component using this repository's existing component and styling conventions.
  - Expected usage: Codex should use the skill before creating reusable UI, editing page-local UI, or changing component styling/import/export patterns.
  - Validation commands: cd worklenz-backend && npm run test, cd worklenz-backend && npm run build, cd worklenz-backend && npm run build:dev, cd worklenz-backend && npm run build:prod

### Wire frontend API client calls

- Suggested skill name: `frontend-api-client-workflow`
- Confidence: 0.88
- Summary: Capture how this repository adds frontend API/service calls, shared response types, request helpers, hooks, and error-handling conventions.
- Reasons:
  - Frontend API/client/service directories were detected.
  - API-client work is repo-specific because projects differ in wrapper clients, typed response shapes, hooks, error handling, and where service calls are allowed.
- Relevant files:
  - `api`
  - `services`
  - `clients`
  - `client`
  - `types`
  - `shared`
  - `hooks`
  - `models`
  - `lib`
  - `worklenz-backend/package.json`
  - `worklenz-backend/src/public/tinymce/package.json`
  - `worklenz-backend/tsconfig.json`
  - `worklenz-frontend/package.json`
  - `worklenz-frontend/tsconfig.json`
- Review example:
  - User task: Add frontend data fetching for an existing screen or feature.
  - Expected usage: Codex should use the skill before adding service/client methods, typed responses, request hooks, or frontend error handling.
  - Validation commands: cd worklenz-backend && npm run test, cd worklenz-backend && npm run build, cd worklenz-backend && npm run build:dev, cd worklenz-backend && npm run build:prod

### Add localization using repository conventions

- Suggested skill name: `localization-workflow`
- Confidence: 0.87
- Summary: Capture how this repository stores translation messages, wires locale-aware routes/components, and validates localization changes.
- Reasons:
  - Localization directories were detected.
  - Localization work is repo-specific because message storage, key naming, locale routing, fallbacks, and component access patterns vary widely.
- Relevant files:
  - `locales`
  - `i18n`
  - `messages`
  - `worklenz-backend/src/app.ts`
  - `worklenz-backend/src/controllers/auth-controller.ts`
  - `worklenz-backend/src/controllers/index-controller.ts`
  - `worklenz-backend/src/decorators/handle-exceptions.ts`
  - `worklenz-backend/src/interfaces/worklenz-request.ts`
  - `worklenz-backend/src/interfaces/worklenz-response.ts`
  - `worklenz-backend/src/middlewares/image-to-webp.ts`
  - `worklenz-backend/src/middlewares/map-tasks-to-bulk-update.ts`
- Review example:
  - User task: Add translated UI text or a locale-aware page.
  - Expected usage: Codex should use the skill before editing translation dictionaries, locale routing, localized metadata, or components that read localized messages.
  - Validation commands: cd worklenz-backend && npm run test, cd worklenz-backend && npm run build, cd worklenz-backend && npm run build:dev, cd worklenz-backend && npm run build:prod

### Wire forms and validation

- Suggested skill name: `form-validation-workflow`
- Confidence: 0.85
- Summary: Capture how this repository structures forms, validation schemas, submit flows, API handoff, and field/error display conventions.
- Reasons:
  - Form, schema, or validation directories were detected.
  - Form work is project-specific when schemas, submit handlers, server/client validation, and error display are wired through local helpers.
- Relevant files:
  - `validators`
  - `components`
  - `features`
  - `types`
  - `api`
  - `hooks`
  - `services`
  - `worklenz-backend/package.json`
  - `worklenz-backend/src/public/tinymce/package.json`
  - `worklenz-backend/tsconfig.json`
  - `worklenz-frontend/package.json`
  - `worklenz-frontend/tsconfig.json`
- Review example:
  - User task: Add or change a form using the repository's validation and submit conventions.
  - Expected usage: Codex should use the skill before changing form components, validation schemas, submit handlers, field errors, or API handoff.
  - Validation commands: cd worklenz-backend && npm run test, cd worklenz-backend && npm run build, cd worklenz-backend && npm run build:dev, cd worklenz-backend && npm run build:prod

### Work on the repository CLI entrypoint

- Suggested skill name: `node-cli-workflow`
- Confidence: 0.84
- Summary: Capture how this repository exposes a Node CLI, connects package bin entries to source entrypoints, parses arguments, runs commands, and validates builds.
- Reasons:
  - A package bin or CLI-oriented directory was detected.
  - CLI work is repo-specific because bin mapping, argument parsing, command orchestration, subprocess execution, and build output conventions differ.
- Relevant files:
  - `commands`
  - `cli`
  - `scripts`
  - `bin`
  - `worklenz-backend/package.json`
  - `worklenz-backend/src/public/tinymce/package.json`
  - `worklenz-frontend/package.json`
  - `worklenz-backend/tsconfig.json`
  - `worklenz-frontend/tsconfig.json`
- Review example:
  - User task: Add or modify CLI behavior using this repository's existing command flow.
  - Expected usage: Codex should use the skill before changing CLI argument parsing, package bin mapping, command orchestration, subprocess execution, or build output assumptions.
  - Validation commands: cd worklenz-backend && npm run test, cd worklenz-backend && npm run build, cd worklenz-backend && npm run build:dev, cd worklenz-backend && npm run build:prod

### Add or extend frontend feature modules

- Suggested skill name: `frontend-feature-module-workflow`
- Confidence: 0.83
- Summary: Capture how this repository groups feature-level UI, hooks, API access, types, and state when adding or extending a product feature.
- Reasons:
  - Feature/module directories were detected in a frontend project.
  - Feature work often cuts across local UI, hooks, API calls, shared types, and state, but should still follow a repository-specific folder boundary.
- Relevant files:
  - `features`
  - `components`
  - `types`
  - `api`
  - `hooks`
  - `services`
  - `worklenz-backend/package.json`
  - `worklenz-backend/src/public/tinymce/package.json`
  - `worklenz-backend/tsconfig.json`
  - `worklenz-frontend/package.json`
  - `worklenz-frontend/tsconfig.json`
  - `worklenz-frontend/vitest.config.ts`
- Review example:
  - User task: Add a feature using the repository's existing feature/module structure.
  - Expected usage: Codex should use the skill before adding feature-scoped UI, hooks, API calls, state, shared types, or tests.
  - Validation commands: cd worklenz-backend && npm run test, cd worklenz-backend && npm run build, cd worklenz-backend && npm run build:dev, cd worklenz-backend && npm run build:prod

### Work with authentication and access control

- Suggested skill name: `auth-access-workflow`
- Confidence: 0.83
- Summary: Capture this repository's auth, middleware, guard, permission, route protection, and validation conventions.
- Reasons:
  - Authentication, middleware, guard, or permission signals were detected.
  - Auth and access-control work is high-risk and strongly repository-specific because route protection, user context, redirects, and error responses differ.
- Relevant files:
  - `auth`
  - `middlewares`
  - `controllers`
  - `routes`
  - `api`
  - `worklenz-backend/src/app.ts`
  - `worklenz-backend/src/controllers/auth-controller.ts`
  - `worklenz-backend/src/controllers/index-controller.ts`
  - `worklenz-backend/src/decorators/handle-exceptions.ts`
  - `worklenz-backend/src/interfaces/worklenz-request.ts`
  - `worklenz-backend/src/interfaces/worklenz-response.ts`
  - `worklenz-backend/src/middlewares/image-to-webp.ts`
  - `worklenz-backend/src/middlewares/map-tasks-to-bulk-update.ts`
- Review example:
  - User task: Add or modify access control for a protected route or API endpoint.
  - Expected usage: Codex should use the skill before changing auth middleware, guards, permissions, route protection, user context, redirects, or unauthorized responses.
  - Validation commands: cd worklenz-backend && npm run test, cd worklenz-backend && npm run build, cd worklenz-backend && npm run build:dev, cd worklenz-backend && npm run build:prod

### Update frontend store and state workflow

- Suggested skill name: `frontend-state-store-workflow`
- Confidence: 0.76
- Summary: Capture how this repository adds store/state/cache behavior, registers providers or slices, exposes selectors/hooks, and validates stateful UI changes.
- Reasons:
  - Frontend state/store or feature-plus-hook signals were detected.
  - State work is repo-specific because registration, selectors, providers, persistence, cache invalidation, and hook usage differ across repositories.
- Relevant files:
  - `features`
  - `hooks`
  - `types`
  - `worklenz-backend/package.json`
  - `worklenz-backend/src/public/tinymce/package.json`
  - `worklenz-backend/tsconfig.json`
  - `worklenz-frontend/package.json`
  - `worklenz-frontend/tsconfig.json`
- Review example:
  - User task: Add state for an existing frontend feature.
  - Expected usage: Codex should use the skill before adding store modules, slices, selectors, providers, state hooks, or cache updates.
  - Validation commands: cd worklenz-backend && npm run test, cd worklenz-backend && npm run build, cd worklenz-backend && npm run build:dev, cd worklenz-backend && npm run build:prod

### Update SEO metadata and sitemap workflow

- Suggested skill name: `seo-metadata-workflow`
- Confidence: 0.73
- Summary: Capture how this repository manages page metadata, sitemap/robots files, manifest data, content-derived SEO fields, and validation for public routes.
- Reasons:
  - SEO, metadata, sitemap, manifest, content, CMS, or Next.js route signals were detected.
  - SEO changes are repo-specific when metadata is derived from routes, content models, static files, or framework-specific conventions.
- Relevant files:
  - `content`
- Review example:
  - User task: Update metadata, sitemap, or route SEO behavior for a public page.
  - Expected usage: Codex should use the skill before changing page metadata, sitemap/robots/manifest files, content-derived SEO fields, or public route indexing behavior.
  - Validation commands: cd worklenz-backend && npm run test, cd worklenz-backend && npm run build, cd worklenz-backend && npm run build:dev, cd worklenz-backend && npm run build:prod

### Work safely around generated and do-not-edit files

- Suggested skill name: `generated-files-safety`
- Confidence: 0.72
- Summary: Capture repository-specific generated files, lockfiles, and safe edit boundaries.
- Reasons:
  - Generated or do-not-edit file patterns were detected.
  - Agents need explicit guidance to avoid editing generated outputs directly.
- Relevant files:
  - `package-lock.json`
  - `*openapi* / *swagger*`
- Review example:
  - User task: Update functionality that touches generated outputs or lockfiles.
  - Expected usage: Codex should use the skill before editing generated files, lockfiles, or files marked as do-not-edit.
  - Validation commands: cd worklenz-backend && npm run test, cd worklenz-backend && npm run build, cd worklenz-backend && npm run build:dev, cd worklenz-backend && npm run build:prod

## Candidates already rejected by static analysis

- react-best-practices: Generic React advice is explicitly below the skill quality bar.
- clean-code: Generic clean-code guidance is not useful as a repo-specific skill.

## Skill decomposition rules

Select skills by repeatable repository task, not by broad layer name.

Create separate skills when workflows have different:

- user task or trigger phrase;
- starting files/directories to inspect;
- files usually edited together;
- hidden assumptions or common mistakes;
- validation commands or reviewer checks.

For frontend repositories, explicitly look for separate project-specific recipes for:

- adding a new screen/page with the existing layout/navigation pattern;
- wiring API client/service calls;
- updating store/state/cache;
- adding forms and validation;
- updating auth/guards/middleware;
- updating SEO/metadata/sitemap;
- adding localization;
- extending tests.

For backend, CLI, monorepo, CMS, or tooling repositories, apply the same split-by-task rule to their real workflows.

Recommended target ranges are 4-8 skills for small repositories, 8-16 for medium repositories, and 12-24 for large repositories. These are targets, not quotas: keep quality high, but do not merge good skills just to keep the count low.

## Skill quality bar

A skill is acceptable only if:

1. It is repo-specific.
2. It has a clear trigger in the frontmatter description.
3. It describes a repeatable workflow.
4. It references real files/directories.
5. It includes validation.
6. It includes evidence and a review example.
7. It would help Codex implement or review future changes in this repository.
8. It has a distinct trigger and workflow from the other generated skills, or it clearly explains why overlap is necessary.

Reject any candidate that does not meet this bar.

## AGENTS.md requirements

Create or update root `AGENTS.md`.

If `AGENTS.md` already exists, preserve existing content and add/update only this marked section:

`<!-- rse-project:start -->`
`<!-- rse-project:end -->`

Include:

- project overview;
- detected stack;
- common commands;
- repository structure;
- development conventions;
- testing/validation rules;
- where repo skills live;
- how Codex should use the repo skills;
- safety rules.

## SKILL.md format

Each skill must be placed at:

`.agents/skills/<skill-name>/SKILL.md`

Each `SKILL.md` must start with YAML frontmatter:

```yaml
---
name: short-kebab-case-name
description: Clear trigger-focused description of when Codex should use this skill and when it should not.
---
```

Then include these sections:

- Skill purpose
- When to use
- When not to use
- Repository-specific context
- Workflow
- Files and directories
- Validation
- Common mistakes

The `description` must be specific enough for implicit skill activation. It should name the repository workflow, not just a broad framework.

## Review artifacts

For each skill, create:

`.agents/skills/<skill-name>/references/evidence.md`

with:

- Why this skill exists
- Detected patterns
- Relevant files
- Commands
- Confidence
- Risks / uncertainty

Also create:

`.agents/skills/<skill-name>/references/review-example.md`

with:

- Example user task
- Expected skill usage
- Relevant files
- Expected agent behavior
- What reviewer should check
- Validation commands

## Final response

After writing files, summarize:

- skills created;
- candidates rejected;
- AGENTS.md changes;
- validation commands that should be run;
- uncertainties.
