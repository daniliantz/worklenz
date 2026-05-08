---
name: localization-workflow
description: Use for Worklenz i18next translation work, including useTranslation namespaces, public/locales JSON files, language selection, and keeping frontend and backend public locale assets aligned. Do not use for non-localized copy changes.
---

## Skill purpose

Add or update localized UI text while respecting Worklenz namespace paths, language directories, runtime loading, and duplicated public locale assets.

## When to use

- Adding `useTranslation(...)` keys.
- Editing JSON under `worklenz-frontend/public/locales`.
- Editing mirrored locale files under `worklenz-backend/src/public/locales`.
- Adding a language option or changing language persistence.
- Reviewing missing keys or namespace paths.

## When not to use

- Backend error messages that are not localized and do not touch locale JSON.
- Pure layout changes with existing translation keys.
- SEO metadata only.

## Repository-specific context

`worklenz-frontend/src/i18n.ts` uses `i18next-http-backend` with `loadPath: '/locales/{{lng}}/{{ns}}.json'`, `fallbackLng: 'en'`, and localStorage detection. Components call `useTranslation` with namespace paths such as `settings/sidebar`, `auth/login`, or `settings/profile`.

Locale JSON exists in both `worklenz-frontend/public/locales` and `worklenz-backend/src/public/locales`. They are not perfectly identical, but deployed backend static serving can use backend public assets, so feature locale changes usually need both trees checked.

## Workflow

1. Identify the namespace from the component's `useTranslation(...)` call.
2. Add keys to the matching namespace file under `worklenz-frontend/public/locales/en` first.
3. Add corresponding keys to other language directories when the same namespace file exists; use English fallback text if translation is not available rather than leaving the key absent.
4. Check `worklenz-backend/src/public/locales` for the same namespace and update it when backend-served static assets need the text.
5. For a new namespace, create the JSON file in each supported locale directory that the feature will load.
6. If adding a language, update `Language` enum and selector labels in `features/i18n`.
7. Avoid renaming keys without updating every component and both public locale trees.

## Files and directories

- `worklenz-frontend/src/i18n.ts`
- `worklenz-frontend/src/features/i18n/LanguageSelector.tsx`
- `worklenz-frontend/src/features/i18n/localesSlice.ts`
- `worklenz-frontend/public/locales`
- `worklenz-backend/src/public/locales`
- `worklenz-frontend/src/pages/settings/sidebar/settings-sidebar.tsx`
- `worklenz-frontend/src/pages/auth/LoginPage.tsx`
- `worklenz-frontend/src/pages/settings/profile/profile-settings.tsx`

## Validation

- `cd worklenz-frontend && npm run build`
- `cd worklenz-frontend && npm run test:run`
- Manually load the changed screen and switch languages when feasible.
- For backend-served locale changes, run `cd worklenz-backend && npm run build:dev` to verify public assets copy.

## Common mistakes

- Updating only `en` and leaving a missing key in other locale directories.
- Updating frontend public locales but not backend public locales for deployed static serving.
- Using a namespace path that does not match the JSON file path.
- Adding a language enum like `zh_cn` when the directory is named differently; inspect existing directories first.
- Hardcoding visible copy in a component that already uses `useTranslation`.
