---
name: generated-files-safety
description: Use before editing Worklenz generated, copied, bundled, compressed, dependency-lock, or do-not-edit assets such as package-lock.json, TinyMCE public assets, Swagger output, build directories, and compressed static files. Do not use for normal source files.
---

## Skill purpose

Avoid hand-editing generated or copied artifacts in Worklenz and route changes to the real source or generation command.

## When to use

- A task touches `package-lock.json`.
- A task mentions Swagger/OpenAPI output.
- A task touches TinyMCE copied assets.
- A task touches backend `build` output, compressed `.gz`/`.br` files, or generated public assets.
- A diff unexpectedly includes generated files.

## When not to use

- Normal source edits in `src/controllers`, `src/pages`, `src/features`, or `src/api`.
- Intentional dependency install/update commands where lockfile changes are expected.
- Locale JSON edits; use `localization-workflow`.

## Repository-specific context

The root, backend, and TinyMCE directories include lockfiles. Backend build scripts compile TypeScript into a generated build directory, copy `src/public`, `src/views`, `.env`, and shared files, then optionally minify and compress. `worklenz-backend/scripts/compress.js` creates compressed artifacts. `worklenz-backend/cli/swagger` writes Swagger output under the generated build directory.

Frontend `npm run prebuild` runs `worklenz-frontend/scripts/copy-tinymce.js`, which can create copied TinyMCE assets under the frontend public directory.

## Workflow

1. Identify whether the file is source or generated/copied output.
2. For lockfiles, change dependencies via npm commands or leave the lockfile untouched.
3. For TinyMCE assets, update package dependencies or copy scripts; do not patch copied plugin/skin files directly.
4. For Swagger output, update route annotations or the `cli/swagger` generator, then regenerate after build.
5. For backend compressed/build artifacts, edit TypeScript/source/public inputs and rerun build scripts.
6. If generated files appear in a diff unexpectedly, verify the command that produced them and remove accidental churn only if it is your own change.

## Files and directories

- `package-lock.json`
- `worklenz-backend/package-lock.json`
- `worklenz-backend/src/public/tinymce`
- `worklenz-backend/src/public/tinymce/package-lock.json`
- `worklenz-backend/cli/swagger`
- `worklenz-backend/scripts/compress.js`
- `worklenz-frontend/scripts/copy-tinymce.js`
- `worklenz-frontend/package-lock.json`

## Validation

- For backend generated outputs: `cd worklenz-backend && npm run build:dev` or `cd worklenz-backend && npm run build:prod`.
- For frontend copied TinyMCE assets: `cd worklenz-frontend && npm run prebuild` and `cd worklenz-frontend && npm run build`.
- For dependency changes: run the relevant package tests and builds after npm updates.

## Common mistakes

- Hand-editing frontend copied TinyMCE output or `worklenz-backend/src/public/tinymce`.
- Editing compressed `.gz`/`.br` assets instead of regenerating them.
- Updating `package.json` without the matching lockfile when dependencies intentionally change.
- Committing generated Swagger output without the source change that produces it.
- Copying secret values from `.env` into generated docs or assets.
