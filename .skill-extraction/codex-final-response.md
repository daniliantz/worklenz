Created [AGENTS.md](/Users/artem/Desktop/ai-coding/worklenz/AGENTS.md) and 12 repo-specific skills under `.agents/skills`, each with `SKILL.md`, `references/evidence.md`, and `references/review-example.md`.

**Skills Created**
- `node-api-endpoints`
- `database-migrations-workflow`
- `realtime-socket-events`
- `frontend-screen-routing`
- `frontend-api-client-workflow`
- `frontend-state-store-workflow`
- `antd-form-validation-workflow`
- `localization-workflow`
- `auth-access-workflow`
- `repo-test-workflow`
- `antd-ui-component-conventions`
- `generated-files-safety`

**Rejected Candidates**
- `node-cli-workflow`: no package bin or distinct product CLI workflow; detected `commands` were mostly Socket.IO handlers.
- `frontend-feature-module-workflow`: too broad and overlapped with routing, API client, store, form, and component skills.
- `seo-metadata-workflow`: source shows Vite SPA document titles/manifest, not a distinct sitemap/SEO workflow.
- `react-best-practices` and `clean-code`: generic, already rejected by static analysis.

**AGENTS.md Changes**
Added the required marked project section with overview, stack, commands, structure, conventions, validation rules, skill list, and safety rules. No secrets or env values were included.

**Validation**
I ran structural checks confirming:
- all 12 skills exist;
- all required `SKILL.md` sections exist;
- evidence/review artifacts exist;
- explicit repo file references resolve;
- no obvious secret placeholder/value patterns were included.

Package validation still worth running:
- `cd worklenz-backend && npm run test`
- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`

**Uncertainties**
- Locale trees in `worklenz-frontend/public/locales` and `worklenz-backend/src/public/locales` are already divergent, so the localization skill calls this out.
- `localesSlice.ts` uses `zh_cn`, while locale directories use `zh`; I documented that as a review risk rather than changing source.