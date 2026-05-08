---
name: database-migrations-workflow
description: Use for Worklenz PostgreSQL schema, seed, function, trigger, and migration changes under worklenz-backend/database. Do not use for ordinary controller-only SQL queries unless the database schema or stored functions also change.
---

## Skill purpose

Change Worklenz database assets in the correct initialization and migration locations while preserving release ordering.

## When to use

- Adding or editing SQL in `worklenz-backend/database/sql`.
- Adding a migration in `worklenz-backend/database/migrations`.
- Changing PostgreSQL functions, triggers, indexes, or seed data used by backend controllers or socket handlers.
- Reviewing database changes that affect Docker initialization.

## When not to use

- A controller-only query change that does not alter schema or database functions.
- Frontend state or API-service work.
- Runtime PostgreSQL connection config only; inspect `worklenz-backend/src/config/db.ts` but use a more focused backend skill.

## Repository-specific context

`worklenz-backend/database/README.md` defines initialization order: extensions, tables, indexes, functions, triggers, views, DML, database user. `docker-compose.yaml` mounts `./worklenz-backend/database:/database:ro` into the PostgreSQL container and uses `scripts/db-init-wrapper.sh` for initialization.

Migration files in `worklenz-backend/database/migrations` are intended to run in filename order and be removed after release to all databases. Existing migrations use timestamp prefixes and often wrap changes in `BEGIN; ... COMMIT;`.

## Workflow

1. Determine whether the change belongs in base initialization SQL, a migration, or both.
2. For new migrations, use a sortable timestamp filename in `worklenz-backend/database/migrations`.
3. Keep schema/function changes idempotent where practical with `CREATE OR REPLACE`, `DROP ... IF EXISTS`, or guarded DDL.
4. Wrap multi-statement migrations in a transaction unless the SQL command cannot run inside one.
5. If changing a stored function called by backend code, inspect call sites in `worklenz-backend/src/controllers`, `src/socket.io/commands`, and services.
6. If changing base SQL files, preserve the execution order documented in `worklenz-backend/database/README.md`.
7. Update migration documentation only when the migration process itself changes.

## Files and directories

- `worklenz-backend/database/README.md`
- `worklenz-backend/database/migrations/README.md`
- `worklenz-backend/database/migrations`
- `worklenz-backend/database/sql/0_extensions.sql`
- `worklenz-backend/database/sql/1_tables.sql`
- `worklenz-backend/database/sql/indexes.sql`
- `worklenz-backend/database/sql/4_functions.sql`
- `worklenz-backend/database/sql/triggers.sql`
- `worklenz-backend/database/sql/3_views.sql`
- `worklenz-backend/database/sql/2_dml.sql`
- `worklenz-backend/src/config/db.ts`
- `scripts/db-init-wrapper.sh`
- `docker-compose.yaml`

## Validation

- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-backend && npm run test`
- Apply the migration to a local PostgreSQL database when available.
- For Docker initialization changes, recreate a local database volume and verify container startup.

## Common mistakes

- Adding a migration that sorts before an older migration by accident.
- Editing only `database/sql` for a change that existing deployments need as a migration.
- Editing only a migration for a change that fresh installs also need in base SQL.
- Forgetting function callers in `src/socket.io/commands` when changing stored function return shapes.
- Including environment-specific database names, passwords, or host values in SQL.
