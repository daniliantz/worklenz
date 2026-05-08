# Review Example

## Example user task

Broadcast a realtime update when a task custom field changes.

## Expected skill usage

Use `realtime-socket-events` before editing socket enums, command handlers, registration, or frontend listeners.

## Relevant files

- `worklenz-backend/src/socket.io/events.ts`
- `worklenz-backend/src/socket.io/index.ts`
- `worklenz-backend/src/socket.io/commands/on_custom_column_update.ts`
- `worklenz-frontend/src/shared/socket-events.ts`
- `worklenz-frontend/src/socket/socketContext.tsx`

## Expected agent behavior

- Keep backend and frontend enum values synchronized.
- Add or update a command handler with the existing user/session lookup pattern.
- Register the event in `src/socket.io/index.ts`.
- Update the frontend listener or emitter that consumes the event.
- Validate both TypeScript builds.

## What reviewer should check

- No existing event enum values were reordered.
- Payload shape matches between frontend emitter/listener and backend command.
- Backend handler handles unauthenticated or malformed payloads safely.
- Related notifications or project update broadcasts match nearby handlers.

## Validation commands

- `cd worklenz-backend && npm run build:dev`
- `cd worklenz-backend && npm run test`
- `cd worklenz-frontend && npm run build`
