import 'package:material_ui/material_ui.dart';
import 'app_colors.dart';

/// Konfigurasi tema Material 3 untuk aplikasi Jelajah Nusantara.
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.deepEspresso,
      primary: AppColors.deepEspresso,
      secondary: AppColors.warmCaramel,
      tertiary: AppColors.sageOlive,
      surface: AppColors.cardSurface,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.pageBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.pageBackground,
        foregroundColor: AppColors.deepEspresso,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: AppColors.cardSurface,
        elevation: 3,
        shadowColor: AppColors.deepEspresso.withValues(alpha: 0.10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: AppColors.ivoryBorder, width: 1),
        ),
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          color: AppColors.deepEspresso,
          letterSpacing: -0.5,
        ),
        titleMedium: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w800,
          color: AppColors.deepEspresso,
          letterSpacing: -0.2,
        ),
        bodyMedium: TextStyle(
          fontSize: 13.5,
          color: AppColors.textMuted,
          height: 1.45,
        ),
      ),
    );
  }
}
