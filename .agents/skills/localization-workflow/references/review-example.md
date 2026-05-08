# Review Example

## Example user task

Add translated labels for a new Settings sidebar item.

## Expected skill usage

Use `localization-workflow` before editing locale JSON or adding `useTranslation` keys.

## Relevant files

- `worklenz-frontend/src/lib/settings/settings-constants.ts`
- `worklenz-frontend/src/pages/settings/sidebar/settings-sidebar.tsx`
- `worklenz-frontend/public/locales/en/settings/sidebar.json`
- `worklenz-backend/src/public/locales/en/settings/sidebar.json`

## Expected agent behavior

- Identify the namespace `settings/sidebar`.
- Add the key to frontend locale files.
- Check and update backend public locale files when present.
- Use the key name in settings constants and sidebar code.

## What reviewer should check

- Namespace path matches file path.
- Every supported locale has the key or an intentional fallback value.
- Frontend and backend public locale assets are not accidentally divergent for the new key.
- No visible hardcoded string was introduced where translation is expected.

## Validation commands

- `cd worklenz-frontend && npm run build`
- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-backend && npm run build:dev`
