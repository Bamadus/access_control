import 'package:access_control/app/theme/app_color.dart';
import 'package:material_ui/material_ui.dart';
import 'app_typography.dart';

class AppTheme {
  AppTheme._();

  static final ThemeData lightTheme = _buildTheme(
    Brightness.light,
  );

  static final ThemeData darkTheme = _buildTheme(
    Brightness.dark,
  );

  static ThemeData _buildTheme(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;

    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: AppColor.primary,
      brightness: brightness,
    ).copyWith(
      primary: isDark
          ? AppColor.accent
          : AppColor.primary,
      onPrimary: isDark
          ? AppColor.darkBackground
          : AppColor.lightSurface,
      surface: isDark
          ? AppColor.darkSurface
          : AppColor.lightSurface,
      onSurface: isDark
          ? AppColor.darkText
          : AppColor.lightText,
    );

    final ThemeData baseTheme = ThemeData(
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: isDark
          ? AppColor.darkBackground
          : AppColor.lightBackground,
    );

    return baseTheme.copyWith(
      textTheme: baseTheme.textTheme.copyWith(
        headlineLarge: baseTheme.textTheme.headlineLarge
            ?.merge(AppTypography.headlineLarge),
        headlineMedium: baseTheme.textTheme.headlineMedium
            ?.merge(AppTypography.headlineMedium),
        titleLarge: baseTheme.textTheme.titleLarge
            ?.merge(AppTypography.titleLarge),
        bodyMedium: baseTheme.textTheme.bodyMedium
            ?.merge(AppTypography.bodyMedium),
        bodySmall: baseTheme.textTheme.bodySmall
            ?.merge(AppTypography.bodySmall),
        labelLarge: baseTheme.textTheme.labelLarge
            ?.merge(AppTypography.labelLarge),
      ),
    );
  }
}