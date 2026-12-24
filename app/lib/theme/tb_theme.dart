import 'package:material_ui/material_ui.dart';

import 'tb_layout.dart';

/// Direction B "Night, face to face" (docs/design/DESIGN.md, approved
/// 14-Dec-2026).  Dark is the default; a light variant exists for travelers
/// who choose it in Settings.  Red is for emergencies only.
abstract final class TbColors {
  static const night = Color(0xFF0C1020);
  static const raised = Color(0xFF171C2E);
  static const raised2 = Color(0xFF1F2538);
  static const line = Color(0xFF2C3349);
  static const text = Color(0xFFF4F6FB);
  static const textMuted = Color(0xFFA7B0C6);
  static const voice = Color(0xFF0F5BD8);
  static const link = Color(0xFF9CC0FF);
  static const sunset = Color(0xFFE8603C);
  static const live = Color(0xFF5BD69A);
  static const liveTint = Color(0xFF12301F);
  static const caution = Color(0xFFF5C76B);
  static const cautionTint = Color(0xFF33280F);
  static const emergency = Color(0xFFC62828);
  static const emergencyText = Color(0xFFFFD7D7);
  static const emergencyTint = Color(0xFF3A1416);

  // Light variant.
  static const ground = Color(0xFFF7F6F2);
  static const ink = Color(0xFF111827);
  static const inkMuted = Color(0xFF5B6475);
}

/// [base] at weight [w].  The bundled fonts are variable fonts: a weight
/// only shows when the `wght` variation says it too, and the theme's styles
/// carry a variation, so setting `fontWeight` alone keeps the theme's weight.
/// Every bold or semi-bold text in the app goes through this.
TextStyle weighted(TextStyle? base, FontWeight w) =>
    (base ?? const TextStyle()).copyWith(
      fontWeight: w,
      fontVariations: [FontVariation('wght', w.value.toDouble())],
    );

/// Text in a variable font needs its weight as a font variation too.
TextStyle _w(
  double size,
  FontWeight weight,
  double height, {
  String family = 'Inter',
}) => TextStyle(
  fontFamily: family,
  fontSize: size,
  fontWeight: weight,
  height: height / size,
  fontVariations: [FontVariation('wght', weight.value.toDouble())],
);

TextTheme _textTheme(Color color, Color muted) {
  const display = 'PlusJakartaSans';
  return TextTheme(
    displaySmall: _w(32, FontWeight.w800, 38, family: display),
    headlineMedium: _w(28, FontWeight.w800, 34, family: display),
    headlineSmall: _w(24, FontWeight.w700, 31, family: display),
    titleLarge: _w(20, FontWeight.w700, 26, family: display),
    titleMedium: _w(16, FontWeight.w600, 22),
    titleSmall: _w(14, FontWeight.w600, 20),
    bodyLarge: _w(16, FontWeight.w400, 23),
    bodyMedium: _w(15, FontWeight.w400, 21),
    bodySmall: _w(13, FontWeight.w400, 18),
    labelLarge: _w(15, FontWeight.w600, 20),
    labelMedium: _w(13, FontWeight.w600, 18),
    labelSmall: _w(11, FontWeight.w600, 14),
  ).apply(bodyColor: color, displayColor: color);
}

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
      filled: true,
      fillColor: scheme.surfaceContainerHigh,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    ),
    dividerTheme: DividerThemeData(color: scheme.outlineVariant, space: 1),
  );
}

/// The default theme: night.
ThemeData tbDarkTheme() => _build(
  const ColorScheme(
    brightness: Brightness.dark,
    primary: TbColors.text,
    onPrimary: TbColors.night,
    primaryContainer: TbColors.raised2,
    onPrimaryContainer: TbColors.text,
    secondary: TbColors.voice,
    onSecondary: Colors.white,
    secondaryContainer: Color(0xFF14284D),
    onSecondaryContainer: TbColors.link,
    tertiary: TbColors.sunset,
    onTertiary: Colors.white,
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
    surfaceContainerLow: Color(0xFF121729),
    surfaceContainer: TbColors.raised,
    surfaceContainerHigh: TbColors.raised2,
    surfaceContainerHighest: Color(0xFF262D43),
    outline: Color(0xFF8A93AA),
    outlineVariant: TbColors.line,
    inverseSurface: TbColors.text,
    onInverseSurface: TbColors.night,
    inversePrimary: TbColors.voice,
  ),
  TbColors.night,
  TbColors.textMuted,
);

/// The light variant, chosen in Settings.
ThemeData tbLightTheme() => _build(
  const ColorScheme(
    brightness: Brightness.light,
    primary: TbColors.ink,
    onPrimary: Colors.white,
    primaryContainer: Color(0xFFE7EEFC),
    onPrimaryContainer: TbColors.ink,
    secondary: TbColors.voice,
    onSecondary: Colors.white,
    secondaryContainer: Color(0xFFE7EEFC),
    onSecondaryContainer: Color(0xFF0B47AB),
    tertiary: Color(0xFFB4441F),
    onTertiary: Colors.white,
    tertiaryContainer: Color(0xFFFFF4E5),
    onTertiaryContainer: Color(0xFF7A4B00),
    error: Color(0xFFC62828),
    onError: Colors.white,
    errorContainer: Color(0xFFFDE2E1),
    onErrorContainer: Color(0xFF7A1212),
    surface: TbColors.ground,
    onSurface: TbColors.ink,
    onSurfaceVariant: TbColors.inkMuted,
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: Color(0xFFFBFAF7),
    surfaceContainer: Colors.white,
    surfaceContainerHigh: Color(0xFFF1F3F7),
    surfaceContainerHighest: Color(0xFFE6E9EF),
    outline: Color(0xFF6B7280),
    outlineVariant: Color(0xFFE3E6EC),
    inverseSurface: TbColors.ink,
    onInverseSurface: Colors.white,
    inversePrimary: Color(0xFF9CC0FF),
  ),
  TbColors.ground,
  TbColors.inkMuted,
);
