# Task: Generate repo-specific Codex skills

You are running inside a local Git repository on branch `rse/skills-main-2026-05-06-080554`, created from `main`.

Your task is to create high-quality, repo-specific Codex skills and a root `AGENTS.md` for this exact repository.

Use these local analysis artifacts first:

- `.skill-extraction/analysis.json`
- `.skill-extraction/facts.json`
- `.skill-extraction/candidates.json`
- `.skill-extraction/rejected-candidates.json`
- `.skill-extraction/evidence.md`
- `.skill-extraction/report.md`

Then inspect the actual source files before writing final skills. Do not rely only on the JSON artifacts.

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
- Prefer fewer high-quality skills over many weak skills.
- Leave changes in the working tree; do not commit.

## Candidate skills to consider

### Add or modify Next.js Pages Router pages

- Suggested skill name: `next-pages-router-pages`
- Confidence: 0.87
- Summary: Capture this repository's Pages Router conventions for pages, data loading, and validation.
- Reasons:
  - Next.js Pages Router files were detected.
  - Page additions need repo-specific conventions around data loading, layout, metadata, and tests.
- Relevant files:
  - `worklenz-frontend/src/pages/404-page/404-page.tsx`
  - `worklenz-frontend/src/pages/GanttDemoPage.tsx`
  - `worklenz-frontend/src/pages/account-setup/account-setup.tsx`
  - `worklenz-frontend/src/pages/admin-center/admin-center-constants.ts`
  - `worklenz-frontend/src/pages/admin-center/billing/billing.tsx`
  - `worklenz-frontend/src/pages/admin-center/overview/overview.tsx`
  - `worklenz-frontend/src/pages/admin-center/projects/projects.tsx`
  - `worklenz-frontend/src/pages/admin-center/sidebar/sidebar.tsx`
  - `worklenz-frontend/src/pages/admin-center/teams/teams.tsx`
  - `worklenz-frontend/src/pages/admin-center/users/users.tsx`
  - `worklenz-[REDACTED_SECRET].tsx`
  - `worklenz-[REDACTED_SECRET].tsx`
- Review example:
  - User task: Add a new page following the repository's Pages Router conventions.
  - Expected usage: Codex should use the skill before adding pages, data loading functions, or page-level tests.
  - Validation commands: Inspect package.json and run the closest validation command.

### Add or modify Node API endpoints

- Suggested skill name: `node-api-endpoints`
- Confidence: 0.85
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
  - Validation commands: Inspect package.json and run the closest validation command.

### Add or update tests using repository conventions

- Suggested skill name: `repo-test-workflow`
- Confidence: 0.83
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
  - Validation commands: Inspect package.json and run the closest validation command.

### Add or modify React components using project conventions

- Suggested skill name: `react-component-conventions`
- Confidence: 0.78
- Summary: Capture component location, styling, TypeScript, and validation conventions that are specific to this repository.
- Reasons:
  - React and component/source directories were detected.
  - Component work benefits from repo-specific placement, styling, export, and validation conventions.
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
  - `src`
- Review example:
  - User task: Add a component using this repository's existing component and styling conventions.
  - Expected usage: Codex should use the skill before creating shared components or editing component styling/exports.
  - Validation commands: Inspect package.json and run the closest validation command.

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
  - Validation commands: Inspect package.json and run the closest validation command.

## Candidates already rejected by static analysis

- react-best-practices: Generic React advice is explicitly below the skill quality bar.
- clean-code: Generic clean-code guidance is not useful as a repo-specific skill.

## Skill quality bar

A skill is acceptable only if:

1. It is repo-specific.
2. It has a clear trigger in the frontmatter description.
3. It describes a repeatable workflow.
4. It references real files/directories.
5. It includes validation.
6. It includes evidence and a review example.
7. It would help Codex implement or review future changes in this repository.

Reject any candidate that does not meet this bar.

## AGENTS.md requirements

Create or update root `AGENTS.md`.

If `AGENTS.md` already exists, preserve existing content and add/update only this marked section:

`<!-- repo-skill-extractor:start -->`
`<!-- repo-skill-extractor:end -->`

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
