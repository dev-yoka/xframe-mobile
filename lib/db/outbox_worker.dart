// Phase 5 — Riverpod-managed FIFO outbox processor.
//
// Consumes [XframeDatabase] pending_* tables:
//   - FIFO from pending_runs (see [XframeDatabase.nextRunnableRun]).
//   - Exponential backoff: 1s, 5s, 30s, 2m, 10m (implemented in Phase 5).
//   - After 5 failures → OutboxRunState.exhausted + manual retry UI.
//
// Phase 3 defines the schema and query helpers only.
