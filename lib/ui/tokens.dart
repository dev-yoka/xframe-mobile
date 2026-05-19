import 'package:flutter/cupertino.dart';

/// Design tokens for xFRAME mobile.
///
/// All visual constants live here. Screens and components must reference
/// these tokens — never use raw values inline.
///
/// Naming follows Apple HIG semantic conventions where applicable
/// (`label`, `secondaryLabel`, `separator`, `systemBackground`, …).
class XfTokens {
  XfTokens._();

  // --- Spacing — 4pt grid ---
  static const double space1 = 4;
  static const double space2 = 8;
  static const double space3 = 12;
  static const double space4 = 16;
  static const double space5 = 20;
  static const double space6 = 24;
  static const double space8 = 32;
  static const double space10 = 40;
  static const double space12 = 48;

  // --- Radii ---
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 24;

  // --- Border widths ---
  static const double hairline = 0.5;
  static const double border = 1;

  // --- Brand colors ---
  // Indigo accent (common in modern fintech / AI chat UIs on Dribbble).
  static const Color brandIndigoLight = Color(0xFF4F46E5);
  static const Color brandIndigoDark = Color(0xFF818CF8);

  static const CupertinoDynamicColor brandPrimary =
      CupertinoDynamicColor.withBrightness(
    color: brandIndigoLight,
    darkColor: brandIndigoDark,
  );

  static const CupertinoDynamicColor brandSurface =
      CupertinoDynamicColor.withBrightness(
    color: Color(0xFFEEF2FF),
    darkColor: Color(0xFF1E1B4B),
  );

  // --- Financial semantic colors ---
  // Used in pricing diffs, P&L deltas, approval state badges.
  static const CupertinoDynamicColor revenuePositive =
      CupertinoColors.systemGreen;
  static const CupertinoDynamicColor revenueNegative =
      CupertinoColors.systemRed;
  static const CupertinoDynamicColor warning = CupertinoColors.systemOrange;
  static const CupertinoDynamicColor approvalPending =
      CupertinoColors.systemYellow;
  static const CupertinoDynamicColor approvalApproved =
      CupertinoColors.systemGreen;
  static const CupertinoDynamicColor approvalRejected =
      CupertinoColors.systemRed;

  // --- Typography scale ---
  // Maps to Apple HIG Dynamic Type. We do NOT define a custom font family —
  // CupertinoApp resolves to SF Pro automatically on iOS.
  //
  // For Android (best-effort secondary), the system falls back to Roboto.
  static const TextStyle largeTitle = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.37,
  );

  static const TextStyle title1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.36,
  );

  static const TextStyle title2 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.35,
  );

  static const TextStyle title3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.38,
  );

  static const TextStyle headline = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.41,
  );

  static const TextStyle body = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.41,
  );

  static const TextStyle callout = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.32,
  );

  static const TextStyle subhead = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.24,
  );

  static const TextStyle footnote = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.08,
  );

  static const TextStyle caption1 = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle caption2 = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.07,
  );

  /// Monospaced — for money, IDs, timestamps. Uses SF Mono on iOS.
  static const TextStyle monoBody = TextStyle(
    fontFamily: '.SF Mono',
    fontFamilyFallback: ['Menlo', 'Courier New'],
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );
}
