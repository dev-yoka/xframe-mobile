# features/voice

**Phase 6** — Push-to-talk voice input.

## Scope
- Hold mic button → `record` package writes 16kHz mono `.m4a`.
- Live waveform during recording.
- Cancel by sliding away (iMessage pattern).
- Release → upload to `POST /api/v1/agent/attachments` → on `ready`, send message
  with `attachment_id` and `source: voice`.

## iOS setup
- `Info.plist`: `NSMicrophoneUsageDescription` required.
- Permission requested only on first tap.

See `docs/ai-agent/02-architecture-proposal.md` §3.3 (voice pipeline) and §3.9.
