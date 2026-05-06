# Example User Task

Upgrade TinyMCE or fix a production issue involving generated environment config.

# Expected Skill Usage

Codex should load `generated-files-safety` before editing because the task touches copied/vendored assets or environment-derived files.

# Relevant Files

- `worklenz-frontend/scripts/copy-tinymce.js`
- `worklenz-frontend/package.json`
- `worklenz-frontend/package-lock.json`
- `worklenz-frontend/public/env-config.js`
- `worklenz-frontend/public`
- `worklenz-backend/src/public/tinymce`

# Expected Agent Behavior

- Determine whether the target file is source, copied output, vendored asset, or placeholder.
- Avoid manual edits to `worklenz-frontend/public/tinymce`; update the dependency or copy script instead.
- Avoid adding real environment values to `env-config.js` or env examples/templates.
- Use npm to update package locks when dependencies change.
- Keep any vendored backend TinyMCE edits minimal and explicitly justified.

# What Reviewer Should Check

- Generated or copied files were not edited by hand unless explicitly required.
- Lockfile changes correspond to package manager operations in the correct package.
- No real secrets or environment values were introduced.
- Diff does not include broad minified/vendor churn.
- Relevant build or generation commands were run or the reason they were skipped is clear.

# Validation Commands

- `git diff --stat`
- `git diff --check`
- `cd worklenz-frontend && npm run build`
- `cd worklenz-backend && npm run build:dev`
