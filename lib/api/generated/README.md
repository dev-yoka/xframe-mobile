# Generated API clients

Dart types and thin HTTP facades aligned with the OpenAPI contracts in `openapi/`.

Regenerate when upstream specs change:

- **PriceFRAME** — expand `openapi/priceframe.yaml` as endpoints are added to the server.
- **xFRAME Ai Agent** — sync from `xframe-ai-agent/openapi.yaml` on each agent release tag.

Phase 3 ships hand-maintained facades (not `openapi_generator` output) so the mobile repo
builds without a codegen step while upstream specs are still minimal. Swap to
`openapi_generator` once both specs are complete.
