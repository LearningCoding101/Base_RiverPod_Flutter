/// Application Sizing System
/// Centralized sizing constants for consistent spacing and dimensions
class AppSizes {
  AppSizes._(); // Private constructor to prevent instantiation

  // Base unit for calculations (Material Design base = 8dp)
  static const double baseUnit = 8.0;

  // Spacing Values (in logical pixels)
  static const double spacing4 = 4.0; // 0.5 * baseUnit
  static const double spacing8 = 8.0; // 1 * baseUnit
  static const double spacing12 = 12.0; // 1.5 * baseUnit
  static const double spacing16 = 16.0; // 2 * baseUnit
  static const double spacing20 = 20.0; // 2.5 * baseUnit
  static const double spacing24 = 24.0; // 3 * baseUnit
  static const double spacing28 = 28.0; // 3.5 * baseUnit
  static const double spacing32 = 32.0; // 4 * baseUnit
  static const double spacing40 = 40.0; // 5 * baseUnit
  static const double spacing48 = 48.0; // 6 * baseUnit
  static const double spacing56 = 56.0; // 7 * baseUnit
  static const double spacing64 = 64.0; // 8 * baseUnit
  static const double spacing72 = 72.0; // 9 * baseUnit
  static const double spacing80 = 80.0; // 10 * baseUnit
  static const double spacing96 = 96.0; // 12 * baseUnit

  // Semantic Spacing Names
  static const double spacingXs = spacing4;
  static const double spacingSm = spacing8;
  static const double spacingMd = spacing16;
  static const double spacingLg = spacing24;
  static const double spacingXl = spacing32;
  static const double spacingXxl = spacing48;

  // Padding Values
  static const double paddingXs = spacing4;
  static const double paddingSm = spacing8;
  static const double paddingMd = spacing16;
  static const double paddingLg = spacing24;
  static const double paddingXl = spacing32;

  // Margin Values
  static const double marginXs = spacing4;
  static const double marginSm = spacing8;
  static const double marginMd = spacing16;
  static const double marginLg = spacing24;
  static const double marginXl = spacing32;

  // Icon Sizes
  static const double iconXs = 16.0;
  static const double iconSm = 20.0;
  static const double iconMd = 24.0;
  static const double iconLg = 32.0;
  static const double iconXl = 48.0;
  static const double iconXxl = 64.0;

  // Button Sizes
  static const double buttonHeightSm = 32.0;
  static const double buttonHeightMd = 40.0;
  static const double buttonHeightLg = 48.0;
  static const double buttonHeightXl = 56.0;

  static const double buttonWidthSm = 80.0;
  static const double buttonWidthMd = 120.0;
  static const double buttonWidthLg = 160.0;
  static const double buttonWidthXl = 200.0;

  // Input Field Sizes
  static const double inputHeightSm = 36.0;
  static const double inputHeightMd = 48.0;
  static const double inputHeightLg = 56.0;

  // Card and Container Sizes
  static const double cardMinHeight = 72.0;
  static const double cardMaxWidth = 400.0;
  static const double containerMaxWidth = 1200.0;

  // Image Sizes
  static const double avatarSm = 32.0;
  static const double avatarMd = 48.0;
  static const double avatarLg = 64.0;
  static const double avatarXl = 96.0;

  static const double imageThumbnail = 80.0;
  static const double imageSmall = 120.0;
  static const double imageMedium = 200.0;
  static const double imageLarge = 300.0;

  // Border Radius
  static const double radiusXs = 2.0;
  static const double radiusSm = 4.0;
  static const double radiusMd = 8.0;
  static const double radiusLg = 12.0;
  static const double radiusXl = 16.0;
  static const double radiusXxl = 24.0;
  static const double radiusRound = 999.0; // For circular elements

  // Border Widths
  static const double borderThin = 1.0;
  static const double borderMedium = 2.0;
  static const double borderThick = 4.0;

  // Elevation/Shadow
  static const double elevationNone = 0.0;
  static const double elevationSm = 1.0;
  static const double elevationMd = 2.0;
  static const double elevationLg = 4.0;
  static const double elevationXl = 8.0;
  static const double elevationXxl = 16.0;

  // App Bar and Navigation
  static const double appBarHeight = 56.0;
  static const double tabBarHeight = 48.0;
  static const double bottomNavHeight = 56.0;
  static const double drawerWidth = 304.0;

  // Breakpoints for Responsive Design
  static const double breakpointMobile = 480.0;
  static const double breakpointTablet = 768.0;
  static const double breakpointDesktop = 1024.0;
  static const double breakpointLargeDesktop = 1440.0;

  // List and Grid
  static const double listItemHeight = 56.0;
  static const double listItemHeightDense = 48.0;
  static const double gridItemMinWidth = 160.0;
  static const double gridItemMaxWidth = 200.0;

  // Loading and Progress
  static const double progressIndicatorSm = 16.0;
  static const double progressIndicatorMd = 24.0;
  static const double progressIndicatorLg = 32.0;

  // Snackbar and Toast
  static const double snackbarHeight = 48.0;
  static const double snackbarMaxWidth = 400.0;

  // Dialog and Modal
  static const double dialogMaxWidth = 560.0;
  static const double dialogMinWidth = 280.0;
  static const double modalMaxHeight = 0.9; // 90% of screen height

  // Animation Durations (in milliseconds)
  static const int animationFast = 150;
  static const int animationNormal = 250;
  static const int animationSlow = 350;
  static const int animationVerySlow = 500;
}
