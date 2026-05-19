# features/quotes

**Phase 8** — Native iOS screens for quote browsing, talking to PriceFRAME directly
(not via the agent).

## Scope
- `quotes_list_screen.dart` — pull-to-refresh, search bar, filter sheet.
- `quote_detail_screen.dart` — uses **PR #1's** `GET /api/v1/quotes/:id/pricing-context`
  for the composite read.
- `corridor_detail_screen.dart` — pricing + financial + approval state.
- "Open in agent" CTA — starts a new agent conversation pre-loaded with quote context.

## Money rule
Every money string flows through a `Decimal` value and a `formatMoney(decimal, currency)`
helper. **Never `double`.** See `docs/ai-agent/01-workspace-and-domain.md` §1.3
(Decimal.js precision rule).

## Contracts
- `GET /api/quotes` (existing PriceFRAME endpoint).
- `GET /api/v1/quotes/:id/pricing-context` (PriceFRAME delta-PR #1).
