import 'package:flutter/material.dart';

/// Application Color Palette
/// Centralized color definitions for consistent theming
class AppColors {
  AppColors._(); // Private constructor to prevent instantiation

  // Primary Colors
  static const Color primary = Color(0xFF6750A4);
  static const Color primaryLight = Color(0xFF9A82DB);
  static const Color primaryDark = Color(0xFF4F378B);
  static const Color onPrimary = Color(0xFFFFFFFF);

  // Secondary Colors
  static const Color secondary = Color(0xFF625B71);
  static const Color secondaryLight = Color(0xFF8B8799);
  static const Color secondaryDark = Color(0xFF463F4F);
  static const Color onSecondary = Color(0xFFFFFFFF);

  // Surface Colors
  static const Color surface = Color(0xFFFFFBFE);
  static const Color surfaceVariant = Color(0xFFE7E0EC);
  static const Color onSurface = Color(0xFF1C1B1F);
  static const Color onSurfaceVariant = Color(0xFF49454F);

  // Background Colors
  static const Color background = Color(0xFFFFFBFE);
  static const Color onBackground = Color(0xFF1C1B1F);

  // Error Colors
  static const Color error = Color(0xFFBA1A1A);
  static const Color errorLight = Color(0xFFFFDAD6);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color onErrorContainer = Color(0xFF410002);

  // Success Colors (Custom)
  static const Color success = Color(0xFF4CAF50);
  static const Color successLight = Color(0xFFE8F5E8);
  static const Color onSuccess = Color(0xFFFFFFFF);

  // Warning Colors (Custom)
  static const Color warning = Color(0xFFFF9800);
  static const Color warningLight = Color(0xFFFFF3E0);
  static const Color onWarning = Color(0xFFFFFFFF);

  // Info Colors (Custom)
  static const Color info = Color(0xFF2196F3);
  static const Color infoLight = Color(0xFFE3F2FD);
  static const Color onInfo = Color(0xFFFFFFFF);

  // Neutral Colors
  static const Color neutral10 = Color(0xFF1C1B1F);
  static const Color neutral20 = Color(0xFF313033);
  static const Color neutral30 = Color(0xFF484649);
  static const Color neutral40 = Color(0xFF605D62);
  static const Color neutral50 = Color(0xFF787579);
  static const Color neutral60 = Color(0xFF939094);
  static const Color neutral70 = Color(0xFFAEAAAE);
  static const Color neutral80 = Color(0xFFCAC4CA);
  static const Color neutral90 = Color(0xFFE6E0E6);
  static const Color neutral95 = Color(0xFFF4EFF4);
  static const Color neutral99 = Color(0xFFFFFBFE);

  // Dark Theme Colors
  static const Color primaryDarkTheme = Color(0xFFD0BCFF);
  static const Color onPrimaryDarkTheme = Color(0xFF381E72);
  static const Color surfaceDarkTheme = Color(0xFF1C1B1F);
  static const Color onSurfaceDarkTheme = Color(0xFFE6E0E6);
  static const Color backgroundDarkTheme = Color(0xFF1C1B1F);
  static const Color onBackgroundDarkTheme = Color(0xFFE6E0E6);

  // Semantic Colors for specific use cases
  static const Color divider = Color(0xFFE0E0E0);
  static const Color shadow = Color(0x1F000000);
  static const Color overlay = Color(0x66000000);

  // Button Colors
  static const Color buttonPrimary = primary;
  static const Color buttonSecondary = secondary;
  static const Color buttonDisabled = Color(0xFF9E9E9E);

  // Input Colors
  static const Color inputBorder = Color(0xFFBDBDBD);
  static const Color inputFocused = primary;
  static const Color inputError = error;
  static const Color inputBackground = Color(0xFFFAFAFA);
}
