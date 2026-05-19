# features/conversations

**Phase 4** — Conversation list + conversation detail (read-only streaming).

## Scope
- `conversations_list_screen.dart` — pull-to-refresh, infinite scroll, `since=cursor` pagination.
- `conversation_detail_screen.dart` — message list, streaming token rendering, compose bar.

## Contracts
- `GET /api/v1/agent/conversations?since=cursor`
- `GET /api/v1/agent/conversations/{id}`
- `POST /api/v1/agent/conversations/{id}/runs`
- `GET /api/v1/agent/runs/{run_id}/stream` (SSE)

See `docs/ai-agent/02-architecture-proposal.md` §3.5.
