import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const navyBlue = Color(0xFF0A192F);
  static const oceanBlue = Color(0xFF006BA6);
  static const turquoise = Color(0xFF2EC4B6);
  static const surfaceWhite = Color(0xFFFFFFFF);
  static const softOceanWhite = Color(0xFFF3F9FC);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.light(
          primary: oceanBlue,
          onPrimary: surfaceWhite,
          primaryContainer: Color(0xFFD6EEF8),
          onPrimaryContainer: navyBlue,
          secondary: turquoise,
          onSecondary: navyBlue,
          secondaryContainer: Color(0xFFD5F5F1),
          onSecondaryContainer: navyBlue,
          surface: surfaceWhite,
          onSurface: navyBlue,
          onSurfaceVariant: Color(0xFF3E5C76),
          errorContainer: Color(0xFFFFE5E5),
          onErrorContainer: Color(0xFF7A1C1C),
        ),
        scaffoldBackgroundColor: softOceanWhite,
        cardTheme: const CardThemeData(
          color: surfaceWhite,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
            side: BorderSide(color: Color(0xFFE0EEF5)),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: surfaceWhite,
          indicatorColor: turquoise.withValues(alpha: 0.25),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return TextStyle(
              fontSize: 12,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? navyBlue : const Color(0xFF3E5C76),
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return IconThemeData(
              color: selected ? oceanBlue : const Color(0xFF3E5C76),
            );
          }),
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: turquoise,
          onPrimary: navyBlue,
          primaryContainer: Color(0xFF0E3454),
          onPrimaryContainer: surfaceWhite,
          secondary: Color(0xFF48CAE4),
          onSecondary: navyBlue,
          secondaryContainer: Color(0xFF103E47),
          onSecondaryContainer: Color(0xFFD5F5F1),
          surface: Color(0xFF10243E),
          onSurface: surfaceWhite,
          onSurfaceVariant: Color(0xFFAAC4D9),
          errorContainer: Color(0xFF5C1E24),
          onErrorContainer: Color(0xFFFFD6D6),
        ),
        scaffoldBackgroundColor: navyBlue,
        cardTheme: const CardThemeData(
          color: Color(0xFF10243E),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
            side: BorderSide(color: Color(0xFF1B3A5C)),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: const Color(0xFF0D1E34),
          indicatorColor: turquoise.withValues(alpha: 0.25),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return TextStyle(
              fontSize: 12,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? turquoise : const Color(0xFFAAC4D9),
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return IconThemeData(
              color: selected ? turquoise : const Color(0xFFAAC4D9),
            );
          }),
        ),
      );
}
