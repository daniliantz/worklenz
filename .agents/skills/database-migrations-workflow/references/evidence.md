# Evidence

## Why this skill exists

The repository carries its database schema, functions, triggers, seed data, Docker initialization, and release migrations in source. Backend behavior depends heavily on PostgreSQL functions called from controllers and Socket.IO handlers.

## Detected patterns

- `worklenz-backend/database/README.md` documents base SQL execution order.
- `worklenz-backend/database/migrations/README.md` says migrations run in filename order and are removed after all databases receive them.
- Migration files use timestamp prefixes, transactions, function replacement, trigger replacement, and comments.
- `docker-compose.yaml` mounts the database directory into the PostgreSQL service.
- Backend code uses `db.query(...)` from `worklenz-backend/src/config/db.ts`.

## Relevant files

- `worklenz-backend/database/README.md`
- `worklenz-backend/database/migrations/README.md`
- `worklenz-backend/database/migrations/20250506000000-fix-multilevel-subtask-progress-calculation.sql`
- `worklenz-backend/database/sql`
- `worklenz-backend/src/config/db.ts`
- `docker-compose.yaml`
- `scripts/db-init-wrapper.sh`

## Commands

- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-backend && npm run test`
- Docker database startup validation through `docker compose` when changing initialization.

## Confidence

High. Database structure and migration guidance are explicitly documented in the repository.

## Risks / uncertainty

- There is no package script dedicated to applying migrations; local execution depends on the developer database setup.
- Some migrations may be historical release artifacts; confirm whether a change must also update base SQL for fresh installs.
