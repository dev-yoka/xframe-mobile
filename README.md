# xframe-mobile

Flutter iOS app for the xFRAME Ai Agent and PriceFRAME. iOS-first; Android builds but is not a v1 target.

## Status

**Phase 4 — Conversations + streaming.** Conversation list/detail UI, Drift-backed cache, SSE consumer for agent runs.

Phases 1–3 are complete (bootstrap, auth, API + Drift). Phase 5+ (offline worker, FCM, voice, tools) remain stubbed.

Subsequent phases (auth, API clients, Drift, streaming, offline, voice, tool-call confirmations, quote browse, TestFlight) are scaffolded with `// TODO(phase-N)` markers tied to the Cursor prompt.

## Quickstart

```bash
# 1. Install Flutter (pin to the same channel as CI: stable).
flutter --version

# 2. Get packages and run codegen (codegen will be a no-op in Phase 1
#    since no @freezed / @riverpod-annotated classes exist yet).
flutter pub get
dart run build_runner build --delete-conflicting-outputs

# 3. Run the iOS simulator.
flutter run \
  --dart-define=PRICEFRAME_BASE_URL=http://localhost:3333 \
  --dart-define=XFRAME_AGENT_BASE_URL=http://localhost:8000
```

After sign-in, the app opens the **Conversations** list. The Phase 1 design-system showcase remains in `lib/features/home/home_screen.dart` for reference but is no longer routed.

## Architecture in 30 seconds

This app talks to **two backends** with **one JWT**:

- **PriceFRAME** (AdonisJS + Postgres) — the system of record for quotes, corridors, approvals.
- **xFRAME Ai Agent** (Python + FastAPI) — multi-step agent loop with streaming and tools that wrap PriceFRAME's REST API using the end-user's JWT.

See `docs/ai-agent/02-architecture-proposal.md` §3.9 for the full mobile spec, and `docs/design-system.md` for the design-language decisions.

## Project structure

```
lib/
  main.dart                 # entry point
  bootstrap.dart            # async init + root widget (CupertinoApp)
  config/env.dart           # --dart-define-driven config
  auth/                     # Phase 2
  api/                      # Phase 3 — generated OpenAPI clients live under generated/
  db/                       # Phase 3 — Drift schema + outbox worker
  features/
    home/                   # Phase 1 — design-system showcase (reference only)
    conversations/          # Phase 4 — list + detail
    messages/               # Phase 4 + 7
    voice/                  # Phase 6
    attachments/            # Phase 6
    quotes/                 # Phase 8 — talks to PriceFRAME directly
  fcm/                      # Phase 5
  ui/
    tokens.dart             # design tokens (spacing, radii, type, color)
    theme.dart              # CupertinoThemeData (light + dark)
    components/             # XfButton, XfTextField, XfCard, XfListTile, XfStates
    markdown_renderer.dart  # Phase 4
test/
integration_test/
docs/
  design-system.md
  phases/
```

## Design language

**Cupertino-first**, not Material. SF Pro on iOS, system semantic colors so dark mode adapts for free, Apple HIG type scale, 4pt spacing grid, haptics on every meaningful tap, 44pt minimum tap targets.

Money is rendered with the mono type style (`XfTokens.monoBody`) and **always** flows through a `Decimal` value — never `double`. See `docs/ai-agent/01-workspace-and-domain.md` §1.3.

## Testing

```bash
flutter test                    # all unit + widget tests
flutter test --coverage         # with coverage
```

Phase 1 ships widget tests for `XfButton`, `XfTextField`, and `HomeScreen`.

## CI

GitHub Actions on every PR:
- Format check (`dart format`)
- Analyze (`flutter analyze` with `very_good_analysis` + strict lints)
- Test (`flutter test`)
- iOS build (no signing)

See `.github/workflows/ci.yml`.

## Configuration

Build-time config via `--dart-define`. See `lib/config/env.dart`.

| Variable                 | Default                   | When set                              |
|--------------------------|---------------------------|---------------------------------------|
| `PRICEFRAME_BASE_URL`    | `http://localhost:3333`   | Always                                |
| `XFRAME_AGENT_BASE_URL`  | `http://localhost:8000`   | Always                                |
| `SENTRY_DSN`             | empty                     | Phase 9                                |
| `IS_PRODUCTION`          | `false`                   | Release builds                        |

## Conventions

- **Conventional commits.** `feat:`, `fix:`, `chore:`, `docs:`, `test:`, etc.
- **One screen = one PR.** Vertical slices: model, view, controller, tests, screenshot.
- **No `print()`.** Use the `log` instance from `bootstrap.dart`.
- **No `dynamic`** outside generated code.
- **No `// TODO`** without a linked GitHub issue (except for the phase-marker TODOs already present, which point to the phase docs).

## Phase docs

| Phase | Status | Doc |
|-------|--------|-----|
| 1     | ✅ Done    | `docs/phases/phase-01-bootstrap.md` |
| 2     | ✅ Done    | `docs/phases/phase-02-auth.md`        |
| 3     | ✅ Done    | `docs/phases/phase-03-api-drift.md`   |
| 4     | ⏳ Stubbed | Conversations + streaming            |
| 5     | ⏳ Stubbed | Offline outbox + FCM                 |
| 6     | ⏳ Stubbed | Voice + attachments                  |
| 7     | ⏳ Stubbed | Tool-call confirmations              |
| 8     | ⏳ Stubbed | Quote browse                         |
| 9     | ⏳ Stubbed | TestFlight prep                      |
