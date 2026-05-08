# Review Example

## Example user task

Add a reusable project status badge component.

## Expected skill usage

Use `antd-ui-component-conventions` before choosing placement, imports, styling, exports, or validation.

## Relevant files

- `worklenz-frontend/src/components/common/project-status-icon/project-status-icon.tsx`
- `worklenz-frontend/src/components/index.ts`
- `worklenz-frontend/src/shared/antd-imports.ts`
- `worklenz-frontend/src/styles/colors.ts`
- `worklenz-frontend/src/shared/constants.ts`

## Expected agent behavior

- Put the component under `src/components/common` if it is shared.
- Use Ant Design imports/icons through `@/shared/antd-imports`.
- Use existing status constants and colors where possible.
- Export from `src/components/index.ts` only if multiple domains need it.

## What reviewer should check

- Component placement matches actual reuse.
- Imports use configured aliases and shared Ant Design module.
- Styles work in light/dark contexts if used in themed layouts.
- No unrelated component refactor was included.

## Validation commands

- `cd worklenz-frontend && npm run test:run`
- `cd worklenz-frontend && npm run build`
