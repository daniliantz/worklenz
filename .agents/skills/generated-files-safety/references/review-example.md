# Review Example

## Example user task

Upgrade TinyMCE or fix a TinyMCE asset loading problem.

## Expected skill usage

Use `generated-files-safety` before editing copied TinyMCE files or lockfiles.

## Relevant files

- `worklenz-frontend/package.json`
- `worklenz-frontend/package-lock.json`
- `worklenz-frontend/scripts/copy-tinymce.js`
- `worklenz-backend/src/public/tinymce`

## Expected agent behavior

- Identify whether the asset is copied from `node_modules`.
- Prefer dependency/script changes over direct edits to copied TinyMCE files.
- Regenerate copied assets with the relevant npm script.
- Run frontend build and focused runtime verification.

## What reviewer should check

- Lockfile changes correspond to intentional npm changes.
- No manual patch was made inside third-party copied TinyMCE plugin/skin files.
- Generated files are reproducible from source commands.
- No secrets from `.env` were copied into public assets.

## Validation commands

- `cd worklenz-frontend && npm run prebuild`
- `cd worklenz-frontend && npm run build`
- `cd worklenz-frontend && npm run test:run`
