# Evidence

## Why this skill exists

Static analysis found generated/do-not-edit patterns, and source inspection confirmed copied TinyMCE assets, Swagger generation, lockfiles, and build/compression scripts.

## Detected patterns

- Root and package `package-lock.json` files exist.
- `worklenz-backend/src/public/tinymce` contains third-party TinyMCE package files and its own lockfile.
- `worklenz-frontend/scripts/copy-tinymce.js` copies from `node_modules/tinymce` into frontend public assets when run.
- Backend `package.json` build scripts compile, copy, minify, and compress outputs.
- `worklenz-backend/cli/swagger` writes `build/swagger.json`.

## Relevant files

- `package-lock.json`
- `worklenz-backend/package-lock.json`
- `worklenz-frontend/package-lock.json`
- `worklenz-backend/src/public/tinymce/package.json`
- `worklenz-backend/src/public/tinymce/package-lock.json`
- `worklenz-frontend/scripts/copy-tinymce.js`
- `worklenz-backend/cli/swagger`
- `worklenz-backend/scripts/compress.js`

## Commands

- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-backend && npm run build:prod`
- `cd worklenz-frontend && npm run prebuild`
- `cd worklenz-frontend && npm run build`

## Confidence

Medium-high. Generated/copy patterns are clear, but not every public asset is generated.

## Risks / uncertainty

- Some public assets are legitimate source assets, while TinyMCE is copied third-party content. Inspect path and generation script before deciding.
- Build output directories may not be present in a clean checkout but can appear after commands.
