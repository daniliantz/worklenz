---
name: generated-files-safety
description: "Use before editing Worklenz generated outputs, copied TinyMCE assets, Swagger output, package-lock files, env placeholder files, or ignored build artifacts; do not use for normal source edits that do not touch these safety boundaries."
---

# Skill Purpose

Prevent accidental manual edits to generated, copied, vendored, lockfile, and environment-derived files in this repository.

Read `references/evidence.md` for the source-backed rationale and `references/review-example.md` when reviewing changes near generated or safety-sensitive files.

# When To Use

- Touching `package-lock.json` files.
- Touching `build`, `dist`, `out`, coverage output, or other ignored generated directories.
- Touching Swagger/OpenAPI generation or `worklenz-backend/cli/swagger`.
- Touching frontend TinyMCE copied assets or backend vendored TinyMCE assets.
- Touching `worklenz-frontend/public/env-config.js` or environment examples/templates.
- Reviewing a diff with large generated, minified, or vendored file churn.

# When Not To Use

- Normal edits to source files under `worklenz-frontend/src` or `worklenz-backend/src` that do not affect generated or vendor boundaries.
- Generic git hygiene unrelated to this repository's generated files.

# Repository-Specific Context

- The root `.gitignore` ignores build outputs, coverage, temp files, `.env*` except examples/templates, nginx SSL, and backups.
- `worklenz-backend/.gitignore` ignores the backend compiled output directory and `.env`.
- `worklenz-frontend/.gitignore` ignores the frontend build output, coverage, and copied TinyMCE output.
- `worklenz-frontend/scripts/copy-tinymce.js` copies `node_modules/tinymce` into ignored frontend public output; frontend `prebuild` runs that script.
- `worklenz-backend/cli/swagger` writes Swagger JSON under ignored backend build output from compiled route annotations after a backend build.
- `worklenz-frontend/public/env-config.js` is a development placeholder; production values are generated dynamically outside source control.
- The repository has `package-lock.json`, `worklenz-backend/package-lock.json`, `worklenz-frontend/package-lock.json`, and `worklenz-backend/src/public/tinymce/package-lock.json`.
- `worklenz-backend/src/public/tinymce` contains committed third-party TinyMCE files, including minified JS and its own package files.

# Workflow

1. Classify the file before editing: source, generated build output, copied asset, vendored third-party asset, lockfile, or environment placeholder.
2. For generated build files, edit the source and run the package command that creates the output. Do not hand-edit `build`, `dist`, or coverage files.
3. For backend Swagger output, update source annotations or the generator, run a backend build first, then run `cd worklenz-backend && npm run swagger` if Swagger output is intentionally needed.
4. For frontend TinyMCE copied output, update dependencies or `worklenz-frontend/scripts/copy-tinymce.js`, then let `npm run prebuild` or `npm run build` recreate `public/tinymce`.
5. For backend `src/public/tinymce`, treat files as vendored third-party assets. Avoid broad edits; only patch deliberately and minimally when the task explicitly requires vendor asset changes.
6. For lockfiles, use npm in the correct package directory. Do not hand-edit lockfile contents to make dependency changes.
7. For `env-config.js`, keep it as a placeholder with undefined values. Do not add real environment values.
8. For `.env.example` or `.env.template`, document variable names and safe placeholder text only. Do not copy values from `.env`.
9. Before finalizing, inspect the diff for generated churn and remove accidental generated output changes unless the task explicitly requires them.

# Files And Directories

- `.gitignore`
- `package-lock.json`
- `worklenz-backend/package-lock.json`
- `worklenz-frontend/package-lock.json`
- `worklenz-backend/src/public/tinymce/package-lock.json`
- `worklenz-frontend/scripts/copy-tinymce.js`
- `worklenz-frontend/public/env-config.js`
- `worklenz-frontend/public`
- `worklenz-backend/cli/swagger`
- `worklenz-backend/src/public/tinymce`
- `.env.example`
- `worklenz-backend/.env.template`

# Validation

- Check for whitespace and conflict markers: `git diff --check`
- Review generated churn: `git diff --stat`
- For frontend generated asset paths: `cd worklenz-frontend && npm run build`
- For backend build output: `cd worklenz-backend && npm run build:dev`
- For Swagger generation after backend build: `cd worklenz-backend && npm run swagger`
- For lockfile changes: run the relevant package's install or build/test command after the npm operation.

# Common Mistakes

- Editing `worklenz-frontend/public/tinymce` manually even though it is copied from `node_modules/tinymce`.
- Committing backend `build` output or generated `swagger.json` accidentally.
- Adding real values to `worklenz-frontend/public/env-config.js`, `.env.example`, or `.env.template`.
- Updating dependency versions in `package.json` without using npm to update the matching lockfile.
- Searching or rewriting huge minified TinyMCE files during normal source changes.
