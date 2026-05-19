#!/usr/bin/env bash
#
# scripts/bootstrap.sh — first-time setup for a fresh clone.
# Idempotent; safe to re-run.
#
set -euo pipefail

cd "$(dirname "$0")/.."

echo "==> Flutter version"
flutter --version

echo "==> Pub get"
flutter pub get

echo "==> Codegen (no-op until @freezed / @riverpod classes exist)"
dart run build_runner build --delete-conflicting-outputs || true

echo "==> Format check"
dart format --output=none --set-exit-if-changed . || {
  echo "Formatting issues found. Run 'dart format .' to fix."
  exit 1
}

echo "==> Analyze"
flutter analyze

echo "==> Test"
flutter test

echo "==> Ready. Run: flutter run"
