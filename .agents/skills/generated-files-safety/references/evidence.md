# Why This Skill Exists

The extractor flagged generated-file safety. Source inspection found concrete Worklenz safety boundaries: ignored build directories, a Swagger generator, copied frontend TinyMCE assets, vendored backend TinyMCE assets, package locks, and environment placeholders.

# Detected Patterns

- Root `.gitignore` ignores build outputs, coverage, temp files, `.env*` except examples/templates, nginx SSL, and backups.
- `worklenz-frontend/.gitignore` ignores `public/tinymce`, which is created by `worklenz-frontend/scripts/copy-tinymce.js`.
- `worklenz-backend/cli/swagger` writes `build/swagger.json`.
- `worklenz-frontend/public/env-config.js` says production values are dynamically generated and development values intentionally fall back to build-time env vars.
- Multiple package locks exist and should be changed only through npm workflows.
- `worklenz-backend/src/public/tinymce` is a large committed third-party asset tree with minified files.

# Relevant Files

- `.gitignore`
- `worklenz-backend/.gitignore`
- `worklenz-frontend/.gitignore`
- `worklenz-frontend/scripts/copy-tinymce.js`
- `worklenz-frontend/public/env-config.js`
- `worklenz-backend/cli/swagger`
- `package-lock.json`
- `worklenz-backend/package-lock.json`
- `worklenz-frontend/package-lock.json`
- `worklenz-backend/src/public/tinymce/package-lock.json`
- `worklenz-backend/src/public/tinymce/tinymce.min.js`

# Commands

- `git diff --check`
- `git diff --stat`
- `cd worklenz-frontend && npm run build`
- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-backend && npm run swagger`

# Confidence

0.79. The repository has clear safety boundaries, though not every generated output is committed. The skill is still useful because accidental generated churn would be expensive and noisy.

# Risks / Uncertainty

- `worklenz-backend/cli/swagger` reads compiled `../build/routes/*.js`, so Swagger generation depends on a backend build and may not reflect unbuilt source changes.
- `worklenz-backend/src/public/tinymce` is committed, not ignored; it should be treated as vendor code rather than generated output.
- The root `package-lock.json` is nearly empty; changing it is usually suspicious unless a root npm operation was intentional.
