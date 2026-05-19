# features/attachments

**Phase 6** — Image and PDF attachments.

## Scope
- Image attach via `image_picker` (camera or library).
- PDF attach via `file_picker`.
- 10 MB size guard client-side.
- Inline thumbnails in the message.
- Upload to `POST /api/v1/agent/attachments`; reference by ULID.

## Server contract
Per `docs/ai-agent/02-architecture-proposal.md` §3.3:
- Image: PNG/JPEG/WebP/HEIC, 10 MB, up to 5 per message.
- PDF: 10 MB, up to 30 pages.
- ClamAV scan; `ready` event when scan completes.
