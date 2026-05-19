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
  static const double space16 = 64;

  // --- Radii ---
  static const double radiusXs = 6;
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 24;
  static const double radius2xl = 32;
  static const double radiusFull = 999;

  // --- Border widths ---
  static const double hairline = 0.5;
  static const double border = 1;
  static const double borderThick = 1.5;

  // --- Motion ---
  static const Duration motionFast = Duration(milliseconds: 120);
  static const Duration motionBase = Duration(milliseconds: 220);
  static const Duration motionSlow = Duration(milliseconds: 380);
  static const Curve motionStandard = Curves.easeOutCubic;
  static const Curve motionEmphasized = Cubic(0.2, 0.8, 0.2, 1);

  // --- Brand colors ---
  // A refined indigo→violet palette tuned for AI / fintech surfaces.
  // The 500 step is the primary accent; 400 lifts to readable on dark bgs.
  static const Color brand50 = Color(0xFFEEF1FF);
  static const Color brand100 = Color(0xFFE0E5FF);
  static const Color brand200 = Color(0xFFC4CCFF);
  static const Color brand300 = Color(0xFF9AA5FB);
  static const Color brand400 = Color(0xFF7C84F5);
  static const Color brand500 = Color(0xFF4F46E5);
  static const Color brand600 = Color(0xFF4338CA);
  static const Color brand700 = Color(0xFF3730A3);
  static const Color brand800 = Color(0xFF1E1B4B);
  static const Color brand900 = Color(0xFF0F0D2E);

  // Accent (violet) — for gradient lifts and decorative depth.
  static const Color accent500 = Color(0xFF8B5CF6);
  static const Color accent400 = Color(0xFFA78BFA);

  static const CupertinoDynamicColor brandPrimary =
      CupertinoDynamicColor.withBrightness(
    color: brand500,
    darkColor: brand400,
  );

  static const CupertinoDynamicColor brandPrimaryEmphasized =
      CupertinoDynamicColor.withBrightness(
    color: brand600,
    darkColor: brand300,
  );

  static const CupertinoDynamicColor brandOnPrimary =
      CupertinoDynamicColor.withBrightness(
    color: Color(0xFFFFFFFF),
    darkColor: Color(0xFF0B0A1F),
  );

  static const CupertinoDynamicColor brandSurface =
      CupertinoDynamicColor.withBrightness(
    color: brand50,
    darkColor: brand800,
  );

  static const CupertinoDynamicColor brandSurfaceMuted =
      CupertinoDynamicColor.withBrightness(
    color: Color(0xFFF5F6FF),
    darkColor: Color(0xFF15132E),
  );

  /// Gradient used on primary CTAs and the auth hero.
  static LinearGradient brandGradient(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    if (brightness == Brightness.dark) {
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [brand400, accent400],
      );
    }
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [brand500, accent500],
    );
  }

  // --- Avatar palette — deterministic per-conversation accent. ---
  static const List<List<Color>> avatarGradients = [
    [Color(0xFF4F46E5), Color(0xFF8B5CF6)], // indigo → violet
    [Color(0xFF0EA5E9), Color(0xFF22D3EE)], // sky → cyan
    [Color(0xFF10B981), Color(0xFF34D399)], // emerald
    [Color(0xFFF59E0B), Color(0xFFFBBF24)], // amber
    [Color(0xFFEC4899), Color(0xFFF472B6)], // pink
    [Color(0xFF8B5CF6), Color(0xFFEC4899)], // violet → pink
    [Color(0xFF06B6D4), Color(0xFF6366F1)], // cyan → indigo
    [Color(0xFFEF4444), Color(0xFFF97316)], // red → orange
  ];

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

  // --- Elevation / shadow ---
  // Tasteful, monochromatic shadows tuned for both light and dark surfaces.
  static List<BoxShadow> shadowSm(BuildContext context) {
    final dark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    return [
      BoxShadow(
        color: const Color(0xFF0B0A1F)
            .withOpacity(dark ? 0.45 : 0.06),
        offset: const Offset(0, 1),
        blurRadius: 2,
      ),
    ];
  }

  static List<BoxShadow> shadowMd(BuildContext context) {
    final dark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    return [
      BoxShadow(
        color: const Color(0xFF0B0A1F)
            .withOpacity(dark ? 0.55 : 0.08),
        offset: const Offset(0, 4),
        blurRadius: 12,
      ),
      BoxShadow(
        color: const Color(0xFF0B0A1F)
            .withOpacity(dark ? 0.35 : 0.04),
        offset: const Offset(0, 1),
        blurRadius: 2,
      ),
    ];
  }

  static List<BoxShadow> shadowLg(BuildContext context) {
    final dark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    return [
      BoxShadow(
        color: const Color(0xFF0B0A1F)
            .withOpacity(dark ? 0.65 : 0.12),
        offset: const Offset(0, 12),
        blurRadius: 32,
        spreadRadius: -4,
      ),
      BoxShadow(
        color: const Color(0xFF0B0A1F)
            .withOpacity(dark ? 0.45 : 0.06),
        offset: const Offset(0, 2),
        blurRadius: 6,
      ),
    ];
  }

  /// Soft brand-tinted glow — used to lift primary CTAs and brand surfaces.
  static List<BoxShadow> brandGlow(BuildContext context) {
    final dark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    return [
      BoxShadow(
        color: brand500.withOpacity(dark ? 0.42 : 0.28),
        offset: const Offset(0, 8),
        blurRadius: 24,
        spreadRadius: -6,
      ),
    ];
  }

  // --- Typography scale ---
  // Maps to Apple HIG Dynamic Type. We do NOT define a custom font family —
  // CupertinoApp resolves to SF Pro automatically on iOS.
  //
  // For Android (best-effort secondary), the system falls back to Roboto.
  static const TextStyle display = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.8,
    height: 1.08,
  );

  static const TextStyle largeTitle = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    height: 1.12,
  );

  static const TextStyle title1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.36,
    height: 1.14,
  );

  static const TextStyle title2 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.26,
    height: 1.18,
  );

  static const TextStyle title3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    height: 1.2,
  );

  static const TextStyle headline = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.41,
    height: 1.29,
  );

  static const TextStyle body = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.41,
    height: 1.41,
  );

  static const TextStyle callout = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.32,
    height: 1.31,
  );

  static const TextStyle subhead = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.24,
    height: 1.33,
  );

  static const TextStyle footnote = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.08,
    height: 1.38,
  );

  static const TextStyle caption1 = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.33,
  );

  static const TextStyle caption2 = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.07,
    height: 1.27,
  );

  /// All-caps eyebrow label used for section headers. Strong tracking.
  static const TextStyle eyebrow = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.4,
    height: 1.27,
  );

  /// Monospaced — for money, IDs, timestamps. Uses SF Mono on iOS.
  static const TextStyle monoBody = TextStyle(
    fontFamily: '.SF Mono',
    fontFamilyFallback: ['Menlo', 'Courier New'],
    fontSize: 16,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.2,
  );

  /// Compact mono — for inline timestamps and tag IDs.
  static const TextStyle monoCaption = TextStyle(
    fontFamily: '.SF Mono',
    fontFamilyFallback: ['Menlo', 'Courier New'],
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
  );
}
