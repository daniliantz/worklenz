Created `AGENTS.md` and five repo-specific skills under `.agents/skills`:

- `vite-react-router-pages`
- `node-api-endpoints`
- `repo-test-workflow`
- `frontend-component-conventions`
- `generated-files-safety`

Each skill has `SKILL.md`, `references/evidence.md`, and `references/review-example.md`.

`AGENTS.md` now includes the required marked section with project overview, stack, commands, structure, conventions, testing rules, skill usage, and safety rules.

Rejected or adjusted candidates:
- Rejected `next-pages-router-pages` as named: source inspection showed Vite + React Router, not Next.js. Replaced with `vite-react-router-pages`.
- Rejected `react-best-practices` and `clean-code` as generic.
- Kept the component and generated-file candidates only with repo-specific Worklenz conventions and concrete files.

Validation performed:
- Checked required files exist.
- Checked skill frontmatter and required sections.
- Checked evidence/review-example headings.
- Ran `git diff --check`.
- Checked generated Markdown for trailing whitespace.

Package test/build commands were not run because this was Markdown-only scaffolding. For future code changes, the skills point agents to commands such as `cd worklenz-frontend && npm run build`, `cd worklenz-frontend && npm run test:run`, `cd worklenz-backend && npm run compile:dev`, and `cd worklenz-backend && npm test`.

Uncertainties captured in the skills:
- Backend tests are sparse.
- Frontend route tests are mostly concentrated in auth pages.
- Swagger generation depends on compiled backend output.
- Some generated output paths are ignored and may not exist until generated.