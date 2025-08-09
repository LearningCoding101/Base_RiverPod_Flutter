import 'package:flutter/material.dart';
import 'package:mobile/src/core/constants/app_colors.dart';
import 'package:mobile/src/core/constants/app_text_styles.dart';
import 'package:mobile/src/core/constants/app_sizes.dart';

/// Application Theme System
/// Combines colors, typography, and sizes into cohesive themes
class AppTheme {
  AppTheme._(); // Private constructor to prevent instantiation

  /// Light Theme Configuration
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      // Color Scheme
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        secondary: AppColors.secondary,
        onSecondary: AppColors.onSecondary,
        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        background: AppColors.background,
        onBackground: AppColors.onBackground,
        error: AppColors.error,
        onError: AppColors.onError,
        surfaceVariant: AppColors.surfaceVariant,
        onSurfaceVariant: AppColors.onSurfaceVariant,
      ),

      // Typography
      textTheme: const TextTheme(
        displayLarge: AppTextStyles.displayLarge,
        displayMedium: AppTextStyles.displayMedium,
        displaySmall: AppTextStyles.displaySmall,
        headlineLarge: AppTextStyles.headlineLarge,
        headlineMedium: AppTextStyles.headlineMedium,
        headlineSmall: AppTextStyles.headlineSmall,
        titleLarge: AppTextStyles.titleLarge,
        titleMedium: AppTextStyles.titleMedium,
        titleSmall: AppTextStyles.titleSmall,
        labelLarge: AppTextStyles.labelLarge,
        labelMedium: AppTextStyles.labelMedium,
        labelSmall: AppTextStyles.labelSmall,
        bodyLarge: AppTextStyles.bodyLarge,
        bodyMedium: AppTextStyles.bodyMedium,
        bodySmall: AppTextStyles.bodySmall,
      ),

      // Component Themes
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        elevation: AppSizes.elevationMd,
        titleTextStyle: AppTextStyles.titleLarge,
        toolbarHeight: AppSizes.appBarHeight,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          textStyle: AppTextStyles.button,
          minimumSize: const Size(
            AppSizes.buttonWidthSm,
            AppSizes.buttonHeightMd,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          ),
          elevation: AppSizes.elevationSm,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: AppTextStyles.button,
          minimumSize: const Size(
            AppSizes.buttonWidthSm,
            AppSizes.buttonHeightMd,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          ),
          side: const BorderSide(
            color: AppColors.primary,
            width: AppSizes.borderThin,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: AppTextStyles.button,
          minimumSize: const Size(
            AppSizes.buttonWidthSm,
            AppSizes.buttonHeightMd,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          borderSide: const BorderSide(
            color: AppColors.inputBorder,
            width: AppSizes.borderThin,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          borderSide: const BorderSide(
            color: AppColors.inputBorder,
            width: AppSizes.borderThin,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          borderSide: const BorderSide(
            color: AppColors.inputFocused,
            width: AppSizes.borderMedium,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          borderSide: const BorderSide(
            color: AppColors.inputError,
            width: AppSizes.borderThin,
          ),
        ),
        filled: true,
        fillColor: AppColors.inputBackground,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSizes.paddingMd,
          vertical: AppSizes.paddingSm,
        ),
        hintStyle: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.onSurfaceVariant,
        ),
        labelStyle: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.onSurfaceVariant,
        ),
        errorStyle: AppTextStyles.errorText.copyWith(
          color: AppColors.error,
        ),
      ),

      cardTheme: CardTheme(
        elevation: AppSizes.elevationSm,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        ),
        margin: const EdgeInsets.all(AppSizes.marginSm),
      ),

      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSizes.paddingMd,
          vertical: AppSizes.paddingSm,
        ),
        minVerticalPadding: AppSizes.paddingSm,
      ),

      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.onSurfaceVariant,
        elevation: AppSizes.elevationMd,
      ),

      drawerTheme: const DrawerThemeData(
        backgroundColor: AppColors.surface,
        width: AppSizes.drawerWidth,
      ),

      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: AppSizes.borderThin,
        space: AppSizes.spacing16,
      ),
    );
  }

  /// Dark Theme Configuration
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      // Color Scheme
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryDarkTheme,
        onPrimary: AppColors.onPrimaryDarkTheme,
        secondary: AppColors.secondary,
        onSecondary: AppColors.onSecondary,
        surface: AppColors.surfaceDarkTheme,
        onSurface: AppColors.onSurfaceDarkTheme,
        background: AppColors.backgroundDarkTheme,
        onBackground: AppColors.onBackgroundDarkTheme,
        error: AppColors.error,
        onError: AppColors.onError,
      ),

      // Use same text theme with dark colors
      textTheme: lightTheme.textTheme.apply(
        bodyColor: AppColors.onSurfaceDarkTheme,
        displayColor: AppColors.onSurfaceDarkTheme,
      ),

      // Apply dark theme to components (inherit from light theme but adjust colors)
      appBarTheme: lightTheme.appBarTheme.copyWith(
        backgroundColor: AppColors.surfaceDarkTheme,
        foregroundColor: AppColors.onSurfaceDarkTheme,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: lightTheme.elevatedButtonTheme.style?.copyWith(
          backgroundColor:
              MaterialStateProperty.all(AppColors.primaryDarkTheme),
          foregroundColor:
              MaterialStateProperty.all(AppColors.onPrimaryDarkTheme),
        ),
      ),

      cardTheme: lightTheme.cardTheme.copyWith(
        color: AppColors.surfaceDarkTheme,
      ),

      inputDecorationTheme: lightTheme.inputDecorationTheme.copyWith(
        fillColor: AppColors.neutral20,
        hintStyle: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.neutral60,
        ),
        labelStyle: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.neutral60,
        ),
      ),

      bottomNavigationBarTheme: lightTheme.bottomNavigationBarTheme.copyWith(
        backgroundColor: AppColors.surfaceDarkTheme,
        selectedItemColor: AppColors.primaryDarkTheme,
        unselectedItemColor: AppColors.neutral60,
      ),

      drawerTheme: lightTheme.drawerTheme.copyWith(
        backgroundColor: AppColors.surfaceDarkTheme,
      ),
    );
  }
}
