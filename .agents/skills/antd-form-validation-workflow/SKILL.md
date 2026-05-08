---
name: antd-form-validation-workflow
description: Use for Worklenz frontend Ant Design Form work, including Form.useForm, localized Form.Item rules, submit handlers, drawer/page forms, and API handoff. Do not use for backend-only validators or non-form UI.
---

## Skill purpose

Implement Worklenz forms with the existing Ant Design, translation, submit, and API/state handoff patterns.

## When to use

- Adding or editing `<Form>` and `Form.Item` in frontend pages, components, or feature drawers.
- Adding field validation messages.
- Wiring submit handlers to API services, Redux thunks, alerts, or local drawer state.
- Updating auth, settings, profile, project, or task forms.

## When not to use

- Backend request middleware only; use `node-api-endpoints`.
- A display-only component with no form state.
- Deep validation policy changes that span backend and database without frontend form edits.

## Repository-specific context

Worklenz forms use Ant Design components from `worklenz-frontend/src/shared/antd-imports.ts` or direct `antd/es` imports in older auth pages. Forms usually use `const [form] = Form.useForm()`, `layout="vertical"`, `onFinish`, localized labels and validation messages from `useTranslation(...)`, and `Button htmlType="submit"`.

Auth forms often normalize email values, dispatch thunks, update session state, and navigate. Settings drawers often close a Redux-controlled drawer, reset fields, and show translated success/error messages.

## Workflow

1. Inspect a nearby form in the same area before editing.
2. Import Ant Design form controls consistently with nearby code, preferring `@/shared/antd-imports` in newer components.
3. Use `Form.useForm()` when the form needs resets, initial values, or imperative validation.
4. Keep validation rules on `Form.Item` and localize labels/messages with the correct namespace.
5. In submit handlers, normalize values before API handoff when nearby forms do, such as lowercasing auth emails.
6. Use existing state/API path: dispatch thunk for slice-owned forms, call API service directly for page-owned forms, and refresh session where profile/auth code does.
7. Reset fields and close drawers only after successful submit unless nearby UX intentionally differs.
8. If backend validation is also required, add matching middleware through `node-api-endpoints`.

## Files and directories

- `worklenz-frontend/src/shared/antd-imports.ts`
- `worklenz-frontend/src/pages/auth/LoginPage.tsx`
- `worklenz-frontend/src/pages/auth/SignupPage.tsx`
- `worklenz-frontend/src/pages/settings/profile/profile-settings.tsx`
- `worklenz-frontend/src/pages/settings/change-password/change-password.tsx`
- `worklenz-frontend/src/features/settings/client/CreateClientDrawer.tsx`
- `worklenz-frontend/src/pages/settings/clients/client-drawer.tsx`
- `worklenz-frontend/src/api`
- `worklenz-frontend/src/features`
- `worklenz-frontend/public/locales`

## Validation

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
- Manually verify required fields, translated messages, loading state, success/error behavior, and drawer reset/close behavior for changed forms.

## Common mistakes

- Adding literal English validation text in a localized form.
- Using `onClick` submit logic instead of `onFinish` for normal Ant Design forms.
- Closing drawers before async submit succeeds.
- Forgetting to reset fields after create flows.
- Adding frontend-only validation and assuming backend inputs are protected.
