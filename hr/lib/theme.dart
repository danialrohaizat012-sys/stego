import 'package:material_ui/material_ui.dart';

/// Stego palette, taken from the Stegoland logo: deep-space navy for
/// actions, flame yellow for highlights, rocket red for the accent.
/// Green, amber and red tags still carry request status.
const brandNavy = Color(0xFF0F2C7E);
const brandNavyDeep = Color(0xFF0A1F5C);
const brandFlame = Color(0xFFFFC93C);
const brandRocket = Color(0xFFE53935);
const brandSky = Color(0xFF4FB3F6);

/// UI fonts shared with the Stegoland customer app.
const brandDisplayFont = 'Fredoka';
const brandBodyFont = 'Nunito';

ThemeData buildTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final scheme = ColorScheme.fromSeed(
    seedColor: brandNavy,
    brightness: brightness,
  ).copyWith(
    primary: dark ? const Color(0xFF9DB6FF) : brandNavy,
    onPrimary: dark ? brandNavyDeep : Colors.white,
    primaryContainer: dark ? const Color(0xFF233F8F) : const Color(0xFFFFE9A8),
    onPrimaryContainer: dark ? const Color(0xFFDDE5FF) : const Color(0xFF2B2000),
    secondary: brandFlame,
    onSecondary: const Color(0xFF231A00),
    tertiary: brandRocket,
    surface: dark ? const Color(0xFF151A2E) : Colors.white,
    onSurface: dark ? const Color(0xFFE7EAF5) : const Color(0xFF17213D),
    surfaceContainerLowest: dark ? const Color(0xFF0D1122) : const Color(0xFFF4F7FC),
    surfaceContainerLow: dark ? const Color(0xFF12172A) : const Color(0xFFF4F7FC),
    surfaceContainer: dark ? const Color(0xFF1C2238) : const Color(0xFFEDF1F9),
    surfaceContainerHighest: dark ? const Color(0xFF262D46) : const Color(0xFFE3E9F4),
    outlineVariant: dark ? const Color(0xFF2E3550) : const Color(0xFFE5EAF3),
  );

  final plain = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    brightness: brightness,
    fontFamily: brandBodyFont,
    scaffoldBackgroundColor: scheme.surfaceContainerLowest,
  );
  TextStyle? display(TextStyle? t) => t?.copyWith(fontFamily: brandDisplayFont, fontWeight: FontWeight.w600);
  final base = plain.copyWith(
    textTheme: plain.textTheme.copyWith(
      displaySmall: display(plain.textTheme.displaySmall),
      headlineLarge: display(plain.textTheme.headlineLarge),
      headlineMedium: display(plain.textTheme.headlineMedium),
      headlineSmall: display(plain.textTheme.headlineSmall),
      titleLarge: display(plain.textTheme.titleLarge),
    ),
  );

  return base.copyWith(
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.surfaceContainerLowest,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: base.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600, color: scheme.onSurface),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: scheme.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.outlineVariant),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: scheme.surface,
      surfaceTintColor: Colors.transparent,
      indicatorColor: brandFlame.withValues(alpha: dark ? .3 : .45),
      height: 68,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (s) => base.textTheme.labelMedium?.copyWith(
          fontWeight: s.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: scheme.outline.withValues(alpha: .5)),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    ),
    dividerTheme: DividerThemeData(color: scheme.outlineVariant, space: 1, thickness: 1),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: scheme.surface,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 640),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    ),
    listTileTheme: const ListTileThemeData(contentPadding: EdgeInsets.symmetric(horizontal: 16)),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}

/// Status colours kept outside the seed scheme so they stay recognisable.
({Color bg, Color fg}) statusColors(BuildContext context, String tone) {
  final dark = Theme.of(context).brightness == Brightness.dark;
  return switch (tone) {
    'ok' => dark
        ? (bg: const Color(0xFF0B2B1D), fg: const Color(0xFF47CD89))
        : (bg: const Color(0xFFECFDF3), fg: const Color(0xFF067647)),
    'warn' => dark
        ? (bg: const Color(0xFF33240A), fg: const Color(0xFFFDB022))
        : (bg: const Color(0xFFFFFAEB), fg: const Color(0xFFB54708)),
    'bad' => dark
        ? (bg: const Color(0xFF3A1512), fg: const Color(0xFFF97066))
        : (bg: const Color(0xFFFEF3F2), fg: const Color(0xFFB42318)),
    _ => (
        bg: Theme.of(context).colorScheme.surfaceContainer,
        fg: Theme.of(context).colorScheme.onSurfaceVariant
      ),
  };
}
