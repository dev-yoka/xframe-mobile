import 'package:flutter/cupertino.dart';

/// Design tokens for xFRAME mobile — "Operations Terminal" identity.
///
/// All visual constants live here. Screens and components must reference
/// these tokens — never use raw values inline.
///
/// Palette is intentionally restrained: red (#CC0000) carries criticality,
/// black is structural, grey is supportive, white is the canvas. A persistent
/// 20px grid sits behind every screen.
class XfTokens {
  XfTokens._();

  // --- Spacing — 4pt grid, aligns to 20px background grid (5 units / cell) ---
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

  /// The grid cell size — every major block snaps to multiples of this.
  static const double gridCell = 20;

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
  static const double borderRule = 3; // left-rule accent on cards / step

  // --- Motion ---
  static const Duration motionFast = Duration(milliseconds: 120);
  static const Duration motionBase = Duration(milliseconds: 220);
  static const Duration motionSlow = Duration(milliseconds: 380);
  static const Curve motionStandard = Curves.easeOutCubic;
  static const Curve motionEmphasized = Cubic(0.2, 0.8, 0.2, 1);

  // --- Brand: signal red ---
  // Red carries criticality, active state, primary destructive/submit actions,
  // and the "x" in the xFRAME wordmark. Black is the default primary button.
  static const Color brandRed = Color(0xFFCC0000);
  static const Color brandRedDeep = Color(0xFF990000);
  static const Color brandRedSoft = Color(0xFFFEEAEA);
  static const Color brandRedSoftDark = Color(0xFF3A0B0B);

  // Aliases kept so existing call sites keep compiling.
  static const Color brand50 = brandRedSoft;
  static const Color brand100 = Color(0xFFFBD0D0);
  static const Color brand200 = Color(0xFFF5A0A0);
  static const Color brand300 = Color(0xFFEC6868);
  static const Color brand400 = Color(0xFFDD3333);
  static const Color brand500 = brandRed;
  static const Color brand600 = brandRedDeep;
  static const Color brand700 = Color(0xFF7A0000);
  static const Color brand800 = Color(0xFF4D0000);
  static const Color brand900 = Color(0xFF1F0000);
  static const Color accent500 = Color(0xFF000000);
  static const Color accent400 = Color(0xFF222222);

  // Grid line color — light grey in light mode, near-charcoal in dark.
  static const CupertinoDynamicColor gridLine =
      CupertinoDynamicColor.withBrightness(
    color: Color(0xFFE8E8EC),
    darkColor: Color(0xFF1F1F26),
  );

  // Surfaces.
  static const CupertinoDynamicColor canvas =
      CupertinoDynamicColor.withBrightness(
    color: Color(0xFFFFFFFF),
    darkColor: Color(0xFF0B0B0F),
  );

  static const CupertinoDynamicColor surface =
      CupertinoDynamicColor.withBrightness(
    color: Color(0xFFFFFFFF),
    darkColor: Color(0xFF15151B),
  );

  static const CupertinoDynamicColor surfaceMuted =
      CupertinoDynamicColor.withBrightness(
    color: Color(0xFFF6F6F8),
    darkColor: Color(0xFF1A1A21),
  );

  static const CupertinoDynamicColor hairlineColor =
      CupertinoDynamicColor.withBrightness(
    color: Color(0xFFE5E5EA),
    darkColor: Color(0xFF2A2A33),
  );

  static const CupertinoDynamicColor brandPrimary =
      CupertinoDynamicColor.withBrightness(
    color: brandRed,
    darkColor: Color(0xFFEF4444),
  );

  static const CupertinoDynamicColor brandPrimaryEmphasized =
      CupertinoDynamicColor.withBrightness(
    color: brandRedDeep,
    darkColor: brandRed,
  );

  static const CupertinoDynamicColor brandOnPrimary =
      CupertinoDynamicColor.withBrightness(
    color: Color(0xFFFFFFFF),
    darkColor: Color(0xFFFFFFFF),
  );

  static const CupertinoDynamicColor brandSurface =
      CupertinoDynamicColor.withBrightness(
    color: brandRedSoft,
    darkColor: brandRedSoftDark,
  );

  static const CupertinoDynamicColor brandSurfaceMuted =
      CupertinoDynamicColor.withBrightness(
    color: Color(0xFFFFF5F5),
    darkColor: Color(0xFF1F0B0B),
  );

  /// Structural black/white — the "primary button" tone.
  static const CupertinoDynamicColor structural =
      CupertinoDynamicColor.withBrightness(
    color: Color(0xFF000000),
    darkColor: Color(0xFFFFFFFF),
  );

  static const CupertinoDynamicColor onStructural =
      CupertinoDynamicColor.withBrightness(
    color: Color(0xFFFFFFFF),
    darkColor: Color(0xFF000000),
  );

  /// Secondary grey from brand spec (#777681) for supporting text.
  static const CupertinoDynamicColor secondaryGrey =
      CupertinoDynamicColor.withBrightness(
    color: Color(0xFF777681),
    darkColor: Color(0xFF9A99A4),
  );

  /// Operations Terminal uses flat fills only — kept as a "gradient" of one
  /// color so legacy call sites still compile but render as solid red.
  static LinearGradient brandGradient(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final c = brightness == Brightness.dark
        ? const Color(0xFFEF4444)
        : brandRed;
    return LinearGradient(colors: [c, c]);
  }

  // --- Avatar palette — deterministic per-conversation accent. ---
  // Kept restrained: black, grey, and tinted reds so the chat list stays
  // visually unified with the brand.
  static const List<List<Color>> avatarGradients = [
    [Color(0xFF000000), Color(0xFF1F1F26)],
    [Color(0xFFCC0000), Color(0xFF990000)],
    [Color(0xFF3F3F46), Color(0xFF18181B)],
    [Color(0xFF777681), Color(0xFF4B4A52)],
    [Color(0xFF4D0000), Color(0xFF1F0000)],
    [Color(0xFF1B8E3F), Color(0xFF0F5F2A)],
    [Color(0xFFB86E00), Color(0xFF7A4900)],
    [Color(0xFF000000), Color(0xFFCC0000)],
  ];

  // --- Financial semantic colors ---
  static const CupertinoDynamicColor revenuePositive =
      CupertinoDynamicColor.withBrightness(
    color: Color(0xFF1B8E3F),
    darkColor: Color(0xFF34D399),
  );
  static const CupertinoDynamicColor revenueNegative =
      CupertinoDynamicColor.withBrightness(
    color: brandRed,
    darkColor: Color(0xFFEF4444),
  );
  static const CupertinoDynamicColor warning =
      CupertinoDynamicColor.withBrightness(
    color: Color(0xFFB86E00),
    darkColor: Color(0xFFF4B860),
  );
  static const CupertinoDynamicColor approvalPending = warning;
  static const CupertinoDynamicColor approvalApproved = revenuePositive;
  static const CupertinoDynamicColor approvalRejected = revenueNegative;

  // --- Elevation / shadow ---
  // Operations Terminal aesthetic prefers hairlines over shadows. Shadows
  // are reserved for modals and floating CTAs only.
  static List<BoxShadow> shadowSm(BuildContext context) {
    final dark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    return [
      BoxShadow(
        color:
            const Color(0xFF000000).withOpacity(dark ? 0.32 : 0.025),
        offset: const Offset(0, 1),
        blurRadius: 2,
      ),
    ];
  }

  static List<BoxShadow> shadowMd(BuildContext context) {
    final dark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    return [
      BoxShadow(
        color:
            const Color(0xFF000000).withOpacity(dark ? 0.45 : 0.04),
        offset: const Offset(0, 4),
        blurRadius: 12,
      ),
    ];
  }

  static List<BoxShadow> shadowLg(BuildContext context) {
    final dark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    return [
      BoxShadow(
        color:
            const Color(0xFF000000).withOpacity(dark ? 0.55 : 0.08),
        offset: const Offset(0, 12),
        blurRadius: 32,
        spreadRadius: -4,
      ),
    ];
  }

  /// Glow disabled — Operations Terminal is flat. Returns empty list so
  /// existing call sites keep working with no visible glow.
  static List<BoxShadow> brandGlow(BuildContext context) => const [];

  // --- Typography scale ---
  static const TextStyle display = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.8,
    height: 1.08,
  );

  static const TextStyle largeTitle = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
    height: 1.1,
  );

  static const TextStyle title1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.4,
    height: 1.14,
  );

  static const TextStyle title2 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.26,
    height: 1.2,
  );

  static const TextStyle title3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
    height: 1.22,
  );

  static const TextStyle headline = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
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
    fontWeight: FontWeight.w500,
    height: 1.33,
  );

  static const TextStyle caption2 = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    height: 1.27,
  );

  /// All-caps eyebrow label used for section headers and step labels.
  static const TextStyle eyebrow = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.6,
    height: 1.27,
  );

  /// Monospaced — for money, IDs, timestamps. Uses SF Mono on iOS.
  static const TextStyle monoBody = TextStyle(
    fontFamily: '.SF Mono',
    fontFamilyFallback: ['Menlo', 'Courier New', 'monospace'],
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  /// Compact mono — for inline timestamps and tag IDs.
  static const TextStyle monoCaption = TextStyle(
    fontFamily: '.SF Mono',
    fontFamilyFallback: ['Menlo', 'Courier New', 'monospace'],
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  /// Large mono — for headline rate displays.
  static const TextStyle monoTitle = TextStyle(
    fontFamily: '.SF Mono',
    fontFamilyFallback: ['Menlo', 'Courier New', 'monospace'],
    fontSize: 22,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}
