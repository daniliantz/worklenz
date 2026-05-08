# Evidence

## Why this skill exists

Worklenz has a large Socket.IO event surface for collaborative task and project updates. Backend and frontend enums must remain synchronized, and backend handlers follow a command registration pattern.

## Detected patterns

- `worklenz-backend/src/bin/www.ts` creates Socket.IO with path `/socket`, wraps session middleware, and rejects unauthenticated sockets.
- `worklenz-backend/src/socket.io/events.ts` says it must sync with the client.
- `worklenz-frontend/src/shared/socket-events.ts` says it must sync with the backend.
- `worklenz-backend/src/socket.io/index.ts` maps each `SocketEvents.*.toString()` to a command function.
- Command handlers such as `on-task-name-change.ts` parse payloads, query PostgreSQL, emit events, notify members, and log activity.
- `worklenz-frontend/src/socket/socketContext.tsx` owns the socket connection and global listeners.

## Relevant files

- `worklenz-backend/src/bin/www.ts`
- `worklenz-backend/src/socket.io/events.ts`
- `worklenz-backend/src/socket.io/index.ts`
- `worklenz-backend/src/socket.io/commands/on-task-name-change.ts`
- `worklenz-frontend/src/shared/socket-events.ts`
- `worklenz-frontend/src/socket/socketContext.tsx`

## Commands

- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-backend && npm run test`
- `cd worklenz-frontend && npm run build`

## Confidence

High. The enum synchronization comments and registration structure are explicit.

## Risks / uncertainty

- Existing enums are numeric; adding values anywhere except the end can silently change event names.
- Many handlers accept JSON strings rather than typed objects, so payload mismatches may compile but fail at runtime.
