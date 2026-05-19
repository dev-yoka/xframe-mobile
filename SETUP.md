# Local setup after unzipping

This skeleton is **logic-complete** for Phase 1 (Dart source, tests, design system, docs, CI). It is **missing the platform-specific scaffolding** that Flutter generates on first run (`ios/Runner.xcodeproj`, `ios/Runner/AppDelegate.swift`, `ios/Flutter/`, `android/` build files, `.metadata`). That scaffolding is large, version-dependent, and best produced by `flutter create` on your machine so it matches your local Flutter version exactly.

Run these once after unzipping:

## 1. Install Flutter

If you don't have it yet:

- macOS: `brew install --cask flutter` (or via FVM / asdf)
- Confirm `flutter --version` shows **3.24.x or newer** on the stable channel.

The repo includes `.tool-versions` pointing at `flutter 3.24.5-stable` for asdf users.

## 2. Materialize platform scaffolding

From the repo root:

```bash
# This will create ios/, android/, .metadata, and a few other files,
# leaving the lib/, test/, docs/ already in this repo untouched.
flutter create --org com.thunes.xframe --project-name xframe_mobile --platforms=ios,android .
```

`flutter create` is non-destructive — it won't overwrite existing files.

After it runs, **re-apply the `Info.plist`** from this repo on top, since `flutter create` will have written a default one. From the repo root:

```bash
git checkout -- ios/Runner/Info.plist
```

(Or, before running `flutter create`, back up `ios/Runner/Info.plist` and restore it after.)

## 3. Install dependencies

```bash
./scripts/bootstrap.sh
```

This runs `pub get`, codegen (currently a no-op), format check, analyze, and tests. If everything is green, you're set.

## 4. Run on the iOS simulator

```bash
open -a Simulator
flutter run -d "iPhone 16"
```

You should see the design-system showcase. Toggle dark mode from the simulator's `Features → Toggle Appearance` to verify both themes.

## 5. Verify CI works

```bash
git init && git add . && git commit -m "chore: phase 1 — bootstrap and design system"
gh repo create xframe-mobile --private --source=. --push
```

The CI workflow runs on push to `main` and on PRs.

## Troubleshooting

- **`pod install` fails** — run `cd ios && pod repo update && pod install`. The Podfile pins to iOS 14.0.
- **Codegen complains** — Phase 1 has no `@freezed` or `@riverpod` annotations yet, so build_runner should be a no-op. If it errors, run `dart run build_runner clean` and retry.
- **Tests fail on `find.text('xFRAME')`** — the simulator may auto-scale text differently; that won't fail in CI.

Once Phase 1 is green locally, hand the repo to Cursor with the prompt from the chat and proceed to Phase 2.
