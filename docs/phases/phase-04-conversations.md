# Phase 4 — Conversations + streaming

**Status:** ✅ Shipped (awaiting review).
**Branch suggestion:** `phase-4/conversations-streaming`.

## What's in this phase

### API contract

- Extended `openapi/xframe_agent.yaml` with conversations, runs, and SSE stream paths (architecture §3.5).
- `XframeAgentApi` / `XframeAgentClient` — list, create, detail, `startRun`, `openRunStream`.
- `AgentEvent` + `SseParser` + `SseConsumer` — parses `text/event-stream`, `Last-Event-ID` resume, lifecycle pause/resume.

### Data layer

- `ConversationRepository` — network sync into Drift cache, offline read fallback, `startRun` with ULID idempotency key.
- Riverpod: `conversationsListProvider`, `conversationDetailProvider`, shared `sseConsumerProvider`.

### UI

- `ConversationsListScreen` — pull-to-refresh, empty state, create conversation (`+`).
- `ConversationDetailScreen` — message list, streaming assistant draft, compose bar.
- `MessageBubble`, `ComposeBar`, `MarkdownRenderer` (`flutter_markdown`, no raw HTML).
- Router: `/` → list, `/conversations/:id` → detail (replaces design-system home).
- Debug logout removed from post-auth shell.

## Tests

- `test/api/sse_parser_test.dart`
- `test/features/conversations_list_screen_test.dart`
- Existing API/auth/Drift tests unchanged.

## Manual test plan

1. Sign in (Phase 2).
2. Open app → conversation list (empty until agent ships conversation endpoints).
3. Tap **+** to create a conversation (requires agent `POST /conversations`).
4. Send a message → `POST .../runs` + SSE stream (requires agent run endpoints).
5. Toggle airplane mode → reopen conversation → cached messages still visible.

Until the agent service implements conversation/run routes beyond health, list/create/send will surface API errors; local cache still works for data synced earlier.

## What's deferred

| To phase | Item |
|----------|------|
| 5 | `OutboxWorker`, offline enqueue on send failure, FCM |
| 7 | Tool-call confirmation sheets (`v1.tool.proposed`) |
| 6 | Voice capture + attachment upload |

## Tooling

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter test
flutter analyze
```
