# Phase 2 — Auth flow

**Status:** ✅ Shipped (awaiting review).
**Branch suggestion:** `phase-2/auth`.

## What's in this phase

- **Dependencies:** `dio`, `flutter_secure_storage`, `local_auth`, `url_launcher`.
- **`JwtStorage`** — Keychain-backed token persistence (`first_unlock_this_device`).
- **`BiometricGate`** — Face ID / Touch ID before reading refresh token on cold start; pass-through when biometrics are unavailable or not enrolled.
- **`dio_provider.dart`** — PriceFRAME + xFRAME agent `Dio` instances with shared `AuthInterceptor` (Bearer attach, single serialized refresh on 401, re-login stream).
- **`AuthRepository`** — login, refresh, logout, revoke-all against PriceFRAME `/api/auth/*` (delta-PR #3 shape).
- **`AuthController`** — Riverpod notifier: bootstrap → biometric → refresh → authenticated; login / sign-out.
- **`LoginScreen`** — Cupertino email/password form with `XfTextField` / `XfButton`, error banner, forgot-password via `url_launcher`.
- **Routing** — `go_router` redirects unauthenticated users to `/login`; authenticated users land on the design-system home.
- **Debug logout** — `kDebugMode` trailing “Log out” on home (removed in Phase 4).

## Decisions (from Phase 1 open questions)

| Topic | Choice |
|-------|--------|
| Flutter pinning | Stable channel |
| Figma | Create design-system file now (not in this PR) |
| Firebase | Same project as PriceFRAME |
| Bundle ID | `com.buyframe.xframe` |

## Tests

- `test/auth/jwt_storage_test.dart` — in-memory round-trip.
- `test/auth/auth_repository_test.dart` — login success, 401 mapping, refresh rotation (mock `Dio`).
- `test/auth/biometric_gate_test.dart` — pass-through when unavailable / not enrolled.
- `test/features/login_screen_test.dart` — validation, 401 banner, happy path.
- `test/features/home_screen_test.dart` — updated for `ProviderScope`.

## Manual test plan

1. Fresh install → login screen.
2. Invalid credentials → banner, no navigation.
3. Valid credentials → design-system home.
4. Kill app → relaunch → biometric prompt → home after success.
5. Debug **Log out** → login screen.
6. Toggle light/dark on login + home.

## What's deferred

| To phase | Item |
|----------|------|
| 3 | OpenAPI-generated clients; move auth paths to generated types |
| 4 | Replace home with conversation list; remove debug logout |
| 9 | Sentry sink for `log` |

## Notes for Phase 3

- `AuthRepository` uses hand-rolled JSON maps until OpenAPI clients land.
- `priceframeAuthlessDio` is used for login/refresh; authenticated calls use `priceframeDio` / `xframeAgentDio` interceptors.

## Tooling

- `dart run build_runner build --delete-conflicting-outputs` requires `dependency_overrides.analyzer_plugin: ^0.13.0` (see `pubspec.yaml`) because `riverpod_generator` pulls an older `analyzer_plugin` that does not compile against `analyzer` 7.x.
- `custom_lint` / `riverpod_lint` were removed from dev_dependencies for the same reason; re-add when versions align.
