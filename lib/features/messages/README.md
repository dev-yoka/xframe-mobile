# features/messages

**Phase 4 + Phase 7** — Message composition, streaming, and tool-call confirmation UX.

## Scope
- Compose bar (text in Phase 4; voice + attachments in Phase 6).
- Streaming token rendering with `flutter_markdown` (raw HTML off).
- **Tool-call diff cards** (Phase 7) — Cupertino bottom sheet for `v1.tool.proposed`:
  - Plain-English tool name.
  - Before/after diff.
  - Accept / Edit / Reject.
  - Haptic feedback per action.
  - Hard-block for `set_fx_spread` below `minimum_spread`.

## Contracts
- `POST /api/v1/agent/runs/{id}/decisions` — `{ tool_call_id, decision: 'accept'|'reject'|'edit', edited_args? }`.

See `docs/ai-agent/02-architecture-proposal.md` §3.2 (human-in-the-loop) and §3.3 (event protocol).
