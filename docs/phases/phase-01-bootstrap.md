# Phase 1 — Bootstrap and design system

**Status:** ✅ Shipped (this skeleton).
**Branch suggestion:** `phase-1/bootstrap-and-design-system`.

## What's in this phase

- Repo scaffolded with the structure from `docs/ai-agent/02-architecture-proposal.md` §3.9.
- `CupertinoApp` root with light + dark themes wired to design tokens.
- Design tokens in `lib/ui/tokens.dart`: spacing (4pt grid), radii, type scale (Apple HIG), brand and financial semantic colors.
- Shared components: `XfButton`, `XfTextField`, `XfCard`, `XfListTile`, `XfLoadingIndicator`, `XfEmptyState`, `XfErrorView`.
- Home screen (`features/home/home_screen.dart`) doubles as a **design-system showcase** — every reviewer can audit type, color, and components in light + dark mode.
- CI on GitHub Actions: format check, analyze, test, iOS build (no signing).
- README and `docs/design-system.md` documenting the language.
- Feature-folder stubs with READMEs and `// TODO(phase-N)` markers for everything downstream.

## What's deferred

| To phase | Item                                                      |
|----------|-----------------------------------------------------------|
| 2        | Secure JWT storage, biometric gate, auth repo, login UI   |
| 3        | OpenAPI-generated clients, Dio setup, Drift schema        |
| 4        | SSE consumer, conversation list + detail, streaming UI    |
| 5        | Outbox worker, FCM push, connectivity awareness           |
| 6        | Voice push-to-talk, image + PDF attachments               |
| 7        | Tool-call confirmation bottom sheets, diff cards          |
| 8        | Native quote screens against PriceFRAME pricing-context   |
| 9        | Sentry, app icon, TestFlight pipeline                     |

## Running locally

```bash
flutter pub get
flutter run
```

The simulator launches the design-system showcase. Toggle appearance from `Features → Toggle Appearance` to validate dark mode.

## Tests

```bash
flutter test
```

Passes:
- `test/ui/xf_button_test.dart` — primary/disabled/loading behavior.
- `test/ui/xf_text_field_test.dart` — label, error, onChanged.
- `test/features/home_screen_test.dart` — showcase renders in both themes.

## Open questions for the next phase

1. **Flutter version pinning** — use FVM (`.fvm/fvm_config.json`) or just rely on CI's `subosito/flutter-action@v2` stable channel? I left it on stable; switch to FVM if the team wants reproducible local dev.
2. **Figma file** — create it now or after Phase 4 when there are real screens to design?
3. **Firebase project** — same project as PriceFRAME (uses `firebase-admin` already), or a new one for mobile? Affects Phase 5.
4. **App identifier** — `com.thunes.xframe`? Confirm before TestFlight prep in Phase 9.

## Notes for whoever picks up Phase 2

- The auth stub files (`lib/auth/*.dart`) already have inline TODOs pointing at the relevant section of `docs/ai-agent/03-priceframe-delta-prs.md` §PR3. Read that PR before implementing.
- Use Context7 MCP for current `flutter_secure_storage` and `local_auth` docs before writing code.
- The Dio setup is intentionally not in this phase — it belongs with the API clients in Phase 3 so the auth interceptor lands together with the typed clients.
