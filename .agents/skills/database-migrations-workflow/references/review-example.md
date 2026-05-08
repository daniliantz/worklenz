# Review Example

## Example user task

Add a PostgreSQL function change so parent task progress recalculates differently.

## Expected skill usage

Use `database-migrations-workflow` before editing SQL functions, triggers, or migration files.

## Relevant files

- `worklenz-backend/database/sql/4_functions.sql`
- `worklenz-backend/database/sql/triggers.sql`
- `worklenz-backend/database/migrations`
- `worklenz-backend/src/socket.io/commands/on-update-task-progress.ts`
- `worklenz-backend/src/controllers/tasks-controller.ts`

## Expected agent behavior

- Inspect existing function and trigger definitions.
- Add a timestamped migration that runs after current migrations.
- Update base SQL if fresh installs also require the change.
- Check backend callers for expected return shape and transaction assumptions.

## What reviewer should check

- Migration filename ordering is correct.
- SQL is transaction-safe and idempotent where practical.
- Fresh install SQL and upgrade migration are consistent.
- No secret or local database values are embedded.
- Backend callers still match the function response.

## Validation commands

- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-backend && npm run test`
- Apply the migration against a local database and exercise the affected backend flow.
