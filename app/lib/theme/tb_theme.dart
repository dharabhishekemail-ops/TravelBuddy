import 'package:material_ui/material_ui.dart';

import 'tb_layout.dart';

/// Direction B "Calm dark, premium" (docs/design/DESIGN.md; chosen by
/// Abhishek on 29-Dec-2026 from the design canvas): a warm near-black, ivory
/// text, one gold accent, a serif for headings.  Dark is the default; a warm
/// ivory light variant exists for travelers who choose it in Settings.  Red
/// is for emergencies only.
abstract final class TbColors {
  static const night = Color(0xFF0F1014);
  static const raised = Color(0xFF1A1C22);
  static const raised2 = Color(0xFF22252C);
  static const line = Color(0xFF2A2D35);
  static const text = Color(0xFFF4EFE6);
  static const textMuted = Color(0xFFA3A8B4);

  /// The one accent: the Talk button, filled buttons, links, the active tab.
  static const gold = Color(0xFFE9B872);

  /// Text and icons on [gold].
  static const onGold = Color(0xFF14151A);
  static const voice = gold;
  static const link = gold;
  static const sunset = Color(0xFFE8806A);
  static const live = Color(0xFF7FD6A4);
  static const liveTint = Color(0xFF15291F);
  static const caution = Color(0xFFF5C76B);
  static const cautionTint = Color(0xFF30260F);
  static const emergency = Color(0xFFC2352B);
  static const emergencyText = Color(0xFFFFD7D2);
  static const emergencyTint = Color(0xFF3A1618);

  // Light variant: warm ivory, near-black ink, bronze accent.
  static const ground = Color(0xFFF7F3EC);
  static const ink = Color(0xFF14151A);
  static const inkMuted = Color(0xFF5B5F68);
  static const bronze = Color(0xFF8C5B14);
}

/// [base] at weight [w].  The bundled fonts are variable fonts: a weight
/// only shows when the `wght` variation says it too, and the theme's styles
/// carry a variation, so setting `fontWeight` alone keeps the theme's weight.
/// Every bold or semi-bold text in the app goes through this.
/// The style's other axes (the serif's optical size, its upright letters)
/// are kept.
TextStyle weighted(TextStyle? base, FontWeight w) {
  final b = base ?? const TextStyle();
  return b.copyWith(
    fontWeight: w,
    fontVariations: [
      for (final v in b.fontVariations ?? const <FontVariation>[])
        if (v.axis != 'wght') v,
      FontVariation('wght', w.value.toDouble()),
    ],
  );
}

/// Text in a variable font needs its weight as a font variation too.
TextStyle _w(double size, FontWeight weight, double height) => TextStyle(
  fontFamily: 'Inter',
  fontSize: size,
  fontWeight: weight,
  height: height / size,
  fontVariations: [FontVariation('wght', weight.value.toDouble())],
);

/// A heading in Fraunces, the display serif.  Its axes are set in full:
/// left to the font, it draws at weight 900 with its "wonky" leaning
/// letters and at its smallest optical size.  Scripts Fraunces does not
/// have (Cyrillic, Greek, Arabic, Devanagari, CJK, Thai ...) fall back to
/// Inter, then to the phone's own fonts.
TextStyle _serif(double size, double height, {double weight = 500}) =>
    TextStyle(
      fontFamily: 'Fraunces',
      fontFamilyFallback: const ['Inter'],
      fontSize: size,
      fontWeight: FontWeight.values[(weight ~/ 100) - 1],
      height: height / size,
      letterSpacing: -0.01 * size,
      fontVariations: [
        FontVariation('wght', weight),
        FontVariation('opsz', size.clamp(9, 144)),
        const FontVariation('WONK', 0),
        const FontVariation('SOFT', 50),
      ],
    );

TextTheme _textTheme(Color color, Color muted) => TextTheme(
  displaySmall: _serif(34, 40),
  headlineMedium: _serif(28, 34),
  headlineSmall: _serif(24, 30),
  titleLarge: _serif(22, 28),
  titleMedium: _w(16, FontWeight.w600, 22),
  titleSmall: _w(14, FontWeight.w600, 20),
  bodyLarge: _w(16, FontWeight.w400, 23),
  bodyMedium: _w(15, FontWeight.w400, 21),
  bodySmall: _w(13, FontWeight.w400, 18),
  labelLarge: _w(15, FontWeight.w600, 20),
  labelMedium: _w(13, FontWeight.w600, 18),
  labelSmall: _w(11, FontWeight.w600, 14),
).apply(bodyColor: color, displayColor: color);

ThemeData _build(ColorScheme scheme, Color ground, Color muted) {
  final text = _textTheme(scheme.onSurface, muted);
  final pill = RoundedRectangleBorder(borderRadius: BorderRadius.circular(26));
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: ground,
    textTheme: text,
    fontFamily: 'Inter',
    appBarTheme: AppBarTheme(
      backgroundColor: ground,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleSpacing: TbSpace.page,
      titleTextStyle: text.titleLarge,
    ),
    cardTheme: CardThemeData(
      color: scheme.surfaceContainer,
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(48, 52),
        shape: pill,
        textStyle: text.labelLarge,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 52),
        shape: pill,
        side: BorderSide(color: scheme.outlineVariant),
        textStyle: text.labelLarge,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: const Size(48, 48),
        textStyle: text.labelLarge,
      ),
    ),
    listTileTheme: ListTileThemeData(
      iconColor: muted,
      contentPadding: kPageInsets,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      // Helper and error text wrap instead of ending in "…" at large text
      // and in long languages (UXQ-01).  Hints stay one line while the label
      // sits in the field (an empty field would grow for a hidden hint);
      // TbLabelled lets them wrap once the label has moved above.
      helperMaxLines: 8,
      errorMaxLines: 3,
      filled: true,
      fillColor: scheme.surfaceContainerHigh,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    ),
    dividerTheme: DividerThemeData(color: scheme.outlineVariant, space: 1),
    // Floating "Add" buttons are the page's one main action: the accent.
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: scheme.primary,
      foregroundColor: scheme.onPrimary,
      elevation: 0,
      focusElevation: 0,
      hoverElevation: 0,
      highlightElevation: 0,
      extendedTextStyle: text.labelLarge,
      shape: pill,
    ),
    // The range picker's header takes titleLarge by default; at the serif's
    // 22 pt "Start date - End date" overflows a narrow phone.
    datePickerTheme: DatePickerThemeData(
      rangePickerHeaderHeadlineStyle: _serif(
        20,
        26,
      ).copyWith(color: scheme.onSurface),
    ),
  );
}

/// The default theme: calm dark.
ThemeData tbDarkTheme() => _build(
  const ColorScheme(
    brightness: Brightness.dark,
    primary: TbColors.gold,
    onPrimary: TbColors.onGold,
    primaryContainer: Color(0xFF3A2F1C),
    onPrimaryContainer: Color(0xFFF6DDB4),
    secondary: TbColors.gold,
    onSecondary: TbColors.onGold,
    secondaryContainer: Color(0xFF2E2719),
    onSecondaryContainer: Color(0xFFF6DDB4),
    tertiary: TbColors.sunset,
    onTertiary: TbColors.onGold,
    tertiaryContainer: TbColors.cautionTint,
    onTertiaryContainer: TbColors.caution,
    error: Color(0xFFFF8A80),
    onError: TbColors.night,
    errorContainer: TbColors.emergencyTint,
    onErrorContainer: TbColors.emergencyText,
    surface: TbColors.night,
    onSurface: TbColors.text,
    onSurfaceVariant: TbColors.textMuted,
    surfaceContainerLowest: TbColors.night,
    surfaceContainerLow: Color(0xFF15161B),
    surfaceContainer: TbColors.raised,
    surfaceContainerHigh: TbColors.raised2,
    surfaceContainerHighest: Color(0xFF2B2E36),
    outline: Color(0xFF8E93A0),
    outlineVariant: TbColors.line,
    inverseSurface: TbColors.text,
    onInverseSurface: TbColors.night,
    inversePrimary: TbColors.bronze,
  ),
  TbColors.night,
  TbColors.textMuted,
);

/// The light variant, chosen in Settings.
ThemeData tbLightTheme() => _build(
  const ColorScheme(
    brightness: Brightness.light,
    primary: TbColors.ink,
    onPrimary: TbColors.ground,
    primaryContainer: Color(0xFFF1E4CC),
    onPrimaryContainer: Color(0xFF4A3008),
    secondary: TbColors.bronze,
    onSecondary: Colors.white,
    secondaryContainer: Color(0xFFF1E4CC),
    onSecondaryContainer: Color(0xFF4A3008),
    tertiary: Color(0xFFA8432C),
    onTertiary: Colors.white,
    tertiaryContainer: Color(0xFFFBEFD9),
    onTertiaryContainer: Color(0xFF6E4600),
    error: Color(0xFFB3261E),
    onError: Colors.white,
    errorContainer: Color(0xFFFBE1DD),
    onErrorContainer: Color(0xFF6E140E),
    surface: TbColors.ground,
    onSurface: TbColors.ink,
    onSurfaceVariant: TbColors.inkMuted,
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: Color(0xFFFBF8F3),
    surfaceContainer: Colors.white,
    surfaceContainerHigh: Color(0xFFF0EBE2),
    surfaceContainerHighest: Color(0xFFE6E0D5),
    outline: Color(0xFF6E7079),
    outlineVariant: Color(0xFFE4DED3),
    inverseSurface: TbColors.ink,
    onInverseSurface: TbColors.ground,
    inversePrimary: TbColors.gold,
  ),
  TbColors.ground,
  TbColors.inkMuted,
);
