---
name: realtime-socket-events
description: Use for Worklenz Socket.IO realtime behavior, including backend src/socket.io event enums, command handlers, registration, frontend shared socket-events enum, SocketProvider listeners, and socket emitters. Do not use for REST endpoints or Redux-only UI state.
---

## Skill purpose

Add or modify realtime Worklenz behavior while keeping backend and frontend Socket.IO event names, payloads, rooms, notifications, and auth expectations in sync.

## When to use

- Adding an event to `worklenz-backend/src/socket.io/events.ts`.
- Editing `worklenz-backend/src/socket.io/index.ts` registration.
- Adding or modifying a command handler in `worklenz-backend/src/socket.io/commands`.
- Updating frontend socket listeners or emitted events.
- Reviewing task/project realtime updates, notifications, or room behavior.

## When not to use

- REST API endpoint work; use `node-api-endpoints`.
- Plain Redux state updates with no socket traffic.
- Backend startup changes unrelated to Socket.IO.

## Repository-specific context

Backend `worklenz-backend/src/bin/www.ts` creates the Socket.IO server at path `/socket`, wraps `sessionMiddleware`, rejects unauthenticated socket connections, and calls `register(io, socket)`. Backend and frontend have mirrored numeric `SocketEvents` enums: `worklenz-backend/src/socket.io/events.ts` and `worklenz-frontend/src/shared/socket-events.ts`.

Command handlers live in `worklenz-backend/src/socket.io/commands` and are wired in `src/socket.io/index.ts`. Many parse JSON string payloads, get the user with `getLoggedInUserIdFromSocket`, call PostgreSQL functions, emit a same-named event, notify project updates, and create notifications.

## Workflow

1. Inspect both socket event enums before changing event order or adding events.
2. If adding an event, append it to both enums in the same relative position; do not reorder existing numeric enum members.
3. Add or update the backend command handler in `worklenz-backend/src/socket.io/commands`.
4. Register the handler in `worklenz-backend/src/socket.io/index.ts`.
5. Preserve session auth assumptions from `src/bin/www.ts`; do not bypass `getLoggedInUserIdFromSocket`.
6. Update frontend listener or emitter code, usually through `useSocket`, `SocketProvider`, or feature components that import `SocketEvents`.
7. Check notification side effects in `worklenz-backend/src/services/notifications` and project update broadcasts in `worklenz-backend/src/socket.io/util.ts`.

## Files and directories

- `worklenz-backend/src/bin/www.ts`
- `worklenz-backend/src/socket.io/events.ts`
- `worklenz-backend/src/socket.io/index.ts`
- `worklenz-backend/src/socket.io/commands`
- `worklenz-backend/src/socket.io/util.ts`
- `worklenz-backend/src/services/notifications/notifications.service.ts`
- `worklenz-frontend/src/shared/socket-events.ts`
- `worklenz-frontend/src/socket/socketContext.tsx`
- `worklenz-frontend/src/socket/config.ts`
- `worklenz-frontend/src/services/socket/socket.service.ts`

## Validation

- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-backend && npm run test`
- `cd worklenz-frontend && npm run build`
- For behavior changes, run backend and frontend dev servers and verify the socket event through the affected UI.

## Common mistakes

- Updating one `SocketEvents` enum without the other.
- Reordering numeric enum members, which changes every downstream event string.
- Forgetting to register a new command in `worklenz-backend/src/socket.io/index.ts`.
- Parsing payload shape differently than the frontend emits it.
- Emitting updates without notifying other members or project rooms when nearby handlers do.
