// lib/theme/app_theme.dart

import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      primaryColor: AppColors.primaryColor,
      hintColor: AppColors.accentColor,
      buttonTheme: ButtonThemeData(
        buttonColor: AppColors.buttonColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(color: AppColors.textColor),
        bodyMedium: TextStyle(color: AppColors.textColor),
        titleLarge: TextStyle(color: AppColors.primaryColor, fontSize: 24),
      ),
      scaffoldBackgroundColor: AppColors.backgroundColor,
      appBarTheme: AppBarTheme(
        color: AppColors.primaryColor,
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.secondaryColor,
      ),
      colorScheme: ColorScheme(
        background: AppColors.backgroundColor,  // Background color
        brightness: Brightness.light,  // Specify the brightness
        primary: AppColors.primaryColor,  // Primary color
        onPrimary: AppColors.onPrimary,  // Text color on primary
        secondary: AppColors.secondaryColor,  // Secondary color
        onSecondary: AppColors.onSecondary,  // Text color on secondary
        error: AppColors.errorColor,  // Error color
        onError: AppColors.onError,  // Text color on error
        surface: Colors.white,  // Surface color
        onSurface: AppColors.onSurface,  // Text color on surface
        onBackground: AppColors.onBackground,  // Text color on background
      ),
    );
  }
}
