# Review Example

## Example user task

Add a form field to the profile settings page and validate it.

## Expected skill usage

Use `antd-form-validation-workflow` before changing form state, validation rules, submit logic, or localized field text.

## Relevant files

- `worklenz-frontend/src/pages/settings/profile/profile-settings.tsx`
- `worklenz-frontend/src/api/settings/profile/profile-settings.api.service.ts`
- `worklenz-frontend/public/locales/en/settings/profile.json`
- `worklenz-backend/src/middlewares/validators/profile-settings-body-validator.ts`

## Expected agent behavior

- Add the field to Ant Design `Form.Item` with localized label and messages.
- Update initial values and submit payload.
- Update API/backend validation if the server receives the new field.
- Preserve profile session refresh if the field affects user session data.

## What reviewer should check

- Required/min/max rules match backend constraints.
- Translation keys are present for relevant locale files.
- Submit loading and error handling remain coherent.
- Form does not close or reset before the async operation succeeds.

## Validation commands

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
- `cd worklenz-backend && npm run build:dev`
