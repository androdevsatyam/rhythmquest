import 'package:flutter/material.dart';
import 'package:rhythmquest/core/theme/app_colors.dart';
import 'package:rhythmquest/core/theme/app_typography.dart';

/// Application ThemeData configuration.
class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          surface: AppColors.surface,
          error: AppColors.error,
        ),
        scaffoldBackgroundColor: AppColors.background,
        textTheme: AppTypography.textTheme,
      );
}
