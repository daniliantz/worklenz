# Evidence

## Why this skill exists

Worklenz uses i18next with many namespace JSON files and duplicated locale assets in frontend and backend public directories. Localized copy changes require coordinated file placement.

## Detected patterns

- `worklenz-frontend/src/i18n.ts` loads namespaces from `/locales/{{lng}}/{{ns}}.json`.
- `LanguageSelector.tsx` and `localesSlice.ts` manage supported languages and localStorage key `i18nextLng`.
- Components call namespaces like `settings/sidebar`, `settings/profile`, and `auth/login`.
- Locale JSON exists in both `worklenz-frontend/public/locales` and `worklenz-backend/src/public/locales`.
- The two locale trees have differences, so changes need explicit checking rather than blind assumptions.

## Relevant files

- `worklenz-frontend/src/i18n.ts`
- `worklenz-frontend/src/features/i18n/LanguageSelector.tsx`
- `worklenz-frontend/src/features/i18n/localesSlice.ts`
- `worklenz-frontend/public/locales/en/settings/clients.json`
- `worklenz-backend/src/public/locales/en/settings/clients.json`
- `worklenz-frontend/src/pages/settings/sidebar/settings-sidebar.tsx`

## Commands

- `cd worklenz-frontend && npm run build`
- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-backend && npm run build:dev`

## Confidence

High. The i18next setup and locale trees are explicit.

## Risks / uncertainty

- `localesSlice.ts` includes `ZH_CN = 'zh_cn'`, while locale directories are named `zh`; verify behavior before changing Chinese locale support.
- Some backend locale files lag behind frontend files; update intentionally based on deployment needs.
