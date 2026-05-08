# Evidence

## Why this skill exists

Forms are common in auth, settings, profile, home tasks, project custom fields, and drawers. Worklenz uses Ant Design Form with localized field labels and validation rules.

## Detected patterns

- `LoginPage.tsx` uses `Form.useForm<LoginFormValues>()`, localized validation rules, `onFinish`, thunk dispatch, session update, and navigation.
- `profile-settings.tsx` uses `Form.useForm()`, initial values, localized rules, API service calls, and session refresh.
- `CreateClientDrawer.tsx` uses a Redux-controlled drawer, localized rules, field reset, and translated messages.
- Many settings pages use `layout="vertical"` and `Form.Item` rules.

## Relevant files

- `worklenz-frontend/src/shared/antd-imports.ts`
- `worklenz-frontend/src/pages/auth/LoginPage.tsx`
- `worklenz-frontend/src/pages/auth/SignupPage.tsx`
- `worklenz-frontend/src/pages/settings/profile/profile-settings.tsx`
- `worklenz-frontend/src/features/settings/client/CreateClientDrawer.tsx`
- `worklenz-frontend/src/pages/settings/change-password/change-password.tsx`

## Commands

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`

## Confidence

High. The Ant Design form pattern appears across route pages and feature drawers.

## Risks / uncertainty

- Some older code imports from `antd/es` directly while newer code uses `@/shared/antd-imports`; match local style for small changes.
- Success/error display is split between `message`, `alertService`, and API-client response interceptors; inspect the target area before adding notifications.
