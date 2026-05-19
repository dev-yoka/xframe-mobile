# Phase 3 — API clients + Drift

**Status:** ✅ Shipped (awaiting review).
**Branch suggestion:** `phase-3/api-and-drift`.

## What's in this phase

### OpenAPI contracts

- `openapi/priceframe.yaml` — auth subset (login, refresh, logout, revoke-all) matching delta-PR #3.
- `openapi/xframe_agent.yaml` — synced with `xframe-ai-agent/openapi.yaml` (health today; expand on agent releases).

### Typed HTTP layer

- `lib/api/xf_api_exception.dart` — shared API error type (`unauthorized`, `validation`, `network`, …).
- `lib/api/api_error_mapper.dart` — `DioException` → `XfApiException`.
- `lib/api/generated/` — hand-maintained facades aligned with the YAML contracts (see `generated/README.md`).
- `PriceframeClient` / `XframeAgentClient` — thin wrappers used by features and tests.
- `api_providers.dart` — Riverpod providers for authenticated and authless PriceFRAME clients + agent client.

### Auth integration

- `AuthRepository` now calls `PriceframeClient` (auth paths use generated auth facade types; tokens remain `AuthTokens` freezed model).

### Drift (offline + cache)

- `XframeDatabase` with tables per architecture §3.4:
  - `pending_runs`, `pending_messages`, `pending_attachments`
  - `cached_conversations`, `cached_messages`
- ULID keys via `ulid` package for new outbox rows.
- `OutboxRunState` / `OutboxAttachmentState` enums.
- Query helpers: `enqueueRun`, `nextRunnableRun`, `updateRunState`, cache upserts/lists.
- `database_provider.dart` — `xframeDatabaseProvider` (keepAlive, closes on dispose).
- `outbox_worker.dart` — documented stub; **worker logic is Phase 5**.

## Tests

- `test/api/xframe_agent_client_test.dart` — health parse + 401 mapping.
- `test/db/drift_database_test.dart` — in-memory Drift FIFO, state updates, cache.
- Existing auth tests updated for `PriceframeClient` constructor.

## Manual test plan

1. Sign in (Phase 2) — unchanged UX; auth still hits PriceFRAME `/api/auth/*`.
2. Optional: call agent health from a debug hook once Phase 4 wires connectivity checks (not exposed in UI this phase).

## What's deferred

| To phase | Item |
|----------|------|
| 4 | Conversation list/detail; use cache tables + agent client for real endpoints |
| 5 | `OutboxWorker` FIFO processor, backoff, attachment upload |
| 3+ | Full `openapi_generator` when PriceFRAME commits a complete `openapi.yaml` |

## Notes for Phase 4

- Use `xframeAgentClientProvider` for conversations/runs; extend `openapi/xframe_agent.yaml` when the agent spec grows.
- Read/write `cached_*` on foreground; merge server `?since=` cursors.
- Replace design-system home with conversation UI; remove debug logout.

## Tooling

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter test
flutter analyze
```

- `lib/api/generated/**` is analyzer-excluded (see `analysis_options.yaml`).
- Drift + Riverpod codegen required after schema changes.
