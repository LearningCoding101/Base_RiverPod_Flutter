# 🎨 Design System Guide

## What is a Design System?

A design system is a collection of reusable components, guided by clear standards, that can be assembled together to build applications. It ensures consistency, improves developer productivity, and creates a cohesive user experience.

## Our Design System Structure

```
lib/src/core/
├── constants/
│   ├── app_colors.dart          # Color palette
│   ├── app_text_styles.dart     # Typography system  
│   ├── app_sizes.dart           # Spacing & sizing
│   └── app_constants.dart       # Central export
└── theme/
    └── app_theme.dart           # Theme configuration
```

## Color System

### File: `app_colors.dart`

Our color system follows Material Design 3 principles with semantic color naming:

```dart
class AppColors {
  // Primary Colors - Brand identity
  static const Color primary = Color(0xFF6750A4);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFEADDFF);
  static const Color onPrimaryContainer = Color(0xFF21005D);

  // Secondary Colors - Supporting elements
  static const Color secondary = Color(0xFF625B71);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFE8DEF8);
  static const Color onSecondaryContainer = Color(0xFF1D192B);

  // Surface Colors - Background elements
  static const Color surface = Color(0xFFFFFBFE);
  static const Color onSurface = Color(0xFF1C1B1F);
  static const Color surfaceVariant = Color(0xFFE7E0EC);
  static const Color onSurfaceVariant = Color(0xFF49454F);

  // Semantic Colors - Status indication
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFBA1A1A);
  static const Color info = Color(0xFF2196F3);

  // Neutral Scale - Grays and backgrounds
  static const Color neutral10 = Color(0xFF1C1B1F);
  static const Color neutral20 = Color(0xFF313033);
  static const Color neutral90 = Color(0xFFE6E0E6);
  static const Color neutral95 = Color(0xFFF4EFF4);
  static const Color neutral99 = Color(0xFFFFFBFE);

  // Utility Colors
  static const Color transparent = Color(0x00000000);
  static const Color shadow = Color(0x1F000000);
  static const Color outline = Color(0xFF79747E);
}
```

### Usage Examples

```dart
// Using semantic colors
Container(
  color: AppColors.primary,
  child: Text(
    'Primary Text',
    style: TextStyle(color: AppColors.onPrimary),
  ),
)

// Using status colors
Icon(
  Icons.check_circle,
  color: AppColors.success,
)

// Using neutral colors for backgrounds
Container(
  color: AppColors.neutral95,
  child: Text(
    'Subtle background',
    style: TextStyle(color: AppColors.neutral20),
  ),
)
```

## Typography System

### File: `app_text_styles.dart`

Complete typography system based on Material Design 3:

```dart
class AppTextStyles {
  // Font Family
  static const String primaryFontFamily = 'Roboto';
  static const String secondaryFontFamily = 'RobotoMono';

  // Font Weights
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;

  // Display Styles - Large headings
  static const TextStyle displayLarge = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 57,
    fontWeight: regular,
    height: 1.12,
    letterSpacing: -0.25,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 45,
    fontWeight: regular,
    height: 1.16,
  );

  static const TextStyle displaySmall = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 36,
    fontWeight: regular,
    height: 1.22,
  );

  // Headline Styles - Section headers
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 32,
    fontWeight: regular,
    height: 1.25,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 28,
    fontWeight: regular,
    height: 1.29,
  );

  static const TextStyle headlineSmall = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 24,
    fontWeight: regular,
    height: 1.33,
  );

  // Title Styles - Component headers
  static const TextStyle titleLarge = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 22,
    fontWeight: regular,
    height: 1.27,
  );

  static const TextStyle titleMedium = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 16,
    fontWeight: medium,
    height: 1.50,
    letterSpacing: 0.15,
  );

  static const TextStyle titleSmall = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 14,
    fontWeight: medium,
    height: 1.43,
    letterSpacing: 0.10,
  );

  // Body Styles - Main content
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 16,
    fontWeight: regular,
    height: 1.50,
    letterSpacing: 0.15,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 14,
    fontWeight: regular,
    height: 1.43,
    letterSpacing: 0.25,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 12,
    fontWeight: regular,
    height: 1.33,
    letterSpacing: 0.40,
  );

  // Label Styles - UI elements
  static const TextStyle labelLarge = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 14,
    fontWeight: medium,
    height: 1.43,
    letterSpacing: 0.10,
  );

  static const TextStyle labelMedium = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 12,
    fontWeight: medium,
    height: 1.33,
    letterSpacing: 0.50,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 11,
    fontWeight: medium,
    height: 1.45,
    letterSpacing: 0.50,
  );

  // Custom Utility Styles
  static const TextStyle button = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 14,
    fontWeight: medium,
    height: 1.43,
    letterSpacing: 0.10,
  );

  static const TextStyle overline = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 10,
    fontWeight: medium,
    height: 1.60,
    letterSpacing: 1.50,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: primaryFontFamily,
    fontSize: 12,
    fontWeight: regular,
    height: 1.33,
    letterSpacing: 0.40,
  );
}
```

### Typography Usage

```dart
// Using predefined styles
Text(
  'Main Heading',
  style: AppTextStyles.headlineLarge,
)

// Customizing styles with copyWith
Text(
  'Custom Text',
  style: AppTextStyles.bodyMedium.copyWith(
    color: AppColors.primary,
    fontWeight: AppTextStyles.bold,
  ),
)

// Using semantic weights
Text(
  'Important Text',
  style: AppTextStyles.titleMedium.copyWith(
    fontWeight: AppTextStyles.semiBold,
  ),
)
```

## Spacing & Sizing System

### File: `app_sizes.dart`

Consistent sizing system based on 8dp grid:

```dart
class AppSizes {
  // Base Spacing (8dp grid system)
  static const double spacing4 = 4.0;
  static const double spacing8 = 8.0;
  static const double spacing12 = 12.0;
  static const double spacing16 = 16.0;
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  static const double spacing32 = 32.0;
  static const double spacing40 = 40.0;
  static const double spacing48 = 48.0;
  static const double spacing56 = 56.0;
  static const double spacing64 = 64.0;

  // Semantic Spacing
  static const double paddingXs = spacing4;
  static const double paddingSm = spacing8;
  static const double paddingMd = spacing16;
  static const double paddingLg = spacing24;
  static const double paddingXl = spacing32;

  static const double marginXs = spacing4;
  static const double marginSm = spacing8;
  static const double marginMd = spacing16;
  static const double marginLg = spacing24;
  static const double marginXl = spacing32;

  // Component Sizes
  static const double buttonHeightSm = 32.0;
  static const double buttonHeightMd = 40.0;
  static const double buttonHeightLg = 48.0;

  static const double iconXs = 16.0;
  static const double iconSm = 20.0;
  static const double iconMd = 24.0;
  static const double iconLg = 32.0;
  static const double iconXl = 48.0;

  static const double avatarSm = 32.0;
  static const double avatarMd = 48.0;
  static const double avatarLg = 64.0;

  // Border Radius
  static const double radiusXs = 4.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
  static const double radiusRound = 100.0;

  // Border Width
  static const double borderThin = 1.0;
  static const double borderMedium = 2.0;
  static const double borderThick = 4.0;

  // Elevation/Shadow
  static const double elevationSm = 2.0;
  static const double elevationMd = 4.0;
  static const double elevationLg = 8.0;
  static const double elevationXl = 16.0;

  // Layout Breakpoints
  static const double breakpointSm = 600.0;
  static const double breakpointMd = 960.0;
  static const double breakpointLg = 1280.0;
  static const double breakpointXl = 1920.0;

  // Content Constraints
  static const double maxContentWidth = 1200.0;
  static const double minTouchTarget = 44.0;
}
```

### Sizing Usage

```dart
// Using semantic spacing
Container(
  padding: EdgeInsets.all(AppSizes.paddingMd),
  margin: EdgeInsets.symmetric(
    horizontal: AppSizes.marginLg,
    vertical: AppSizes.marginSm,
  ),
  child: Text('Spaced content'),
)

// Using component sizes
SizedBox(
  height: AppSizes.buttonHeightMd,
  child: ElevatedButton(
    onPressed: () {},
    child: Text('Standard Button'),
  ),
)

// Using border radius
Container(
  decoration: BoxDecoration(
    color: AppColors.primary,
    borderRadius: BorderRadius.circular(AppSizes.radiusLg),
    border: Border.all(
      color: AppColors.outline,
      width: AppSizes.borderThin,
    ),
  ),
  child: Padding(
    padding: EdgeInsets.all(AppSizes.paddingMd),
    child: Text('Styled Container'),
  ),
)
```

## Central Export

### File: `app_constants.dart`

Single import for all design system constants:

```dart
// Export all design system constants
export 'app_colors.dart';
export 'app_text_styles.dart';
export 'app_sizes.dart';
```

### Usage

```dart
// Single import for everything
import 'package:mobile/src/core/constants/app_constants.dart';

Widget build(BuildContext context) {
  return Container(
    padding: EdgeInsets.all(AppSizes.paddingMd),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppSizes.radiusLg),
      border: Border.all(
        color: AppColors.outline,
        width: AppSizes.borderThin,
      ),
    ),
    child: Text(
      'Design System Example',
      style: AppTextStyles.titleMedium.copyWith(
        color: AppColors.primary,
        fontWeight: AppTextStyles.semiBold,
      ),
    ),
  );
}
```

## Building Consistent Components

### Example: Custom Card Component

```dart
class AppCard extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;
  final bool hasShadow;
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.child,
    this.backgroundColor,
    this.padding,
    this.hasShadow = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        border: Border.all(
          color: AppColors.outline.withOpacity(0.2),
          width: AppSizes.borderThin,
        ),
        boxShadow: hasShadow
            ? [
                BoxShadow(
                  color: AppColors.shadow,
                  blurRadius: AppSizes.elevationMd,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSizes.radiusLg),
          child: Padding(
            padding: padding ?? EdgeInsets.all(AppSizes.paddingMd),
            child: child,
          ),
        ),
      ),
    );
  }
}
```

### Example: Custom Button Component

```dart
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonStyle? style;
  final bool isLoading;
  final IconData? icon;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.style,
    this.isLoading = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    Widget buttonChild = Text(
      text,
      style: AppTextStyles.button.copyWith(
        color: AppColors.onPrimary,
      ),
    );

    if (icon != null) {
      buttonChild = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: AppSizes.iconSm,
            color: AppColors.onPrimary,
          ),
          SizedBox(width: AppSizes.spacing8),
          buttonChild,
        ],
      );
    }

    if (isLoading) {
      buttonChild = SizedBox(
        height: AppSizes.iconSm,
        width: AppSizes.iconSm,
        child: CircularProgressIndicator(
          strokeWidth: AppSizes.borderMedium,
          color: AppColors.onPrimary,
        ),
      );
    }

    return SizedBox(
      height: AppSizes.buttonHeightMd,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: style ??
            ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.onPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.radiusMd),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.paddingLg,
              ),
            ),
        child: buttonChild,
      ),
    );
  }
}
```

## Responsive Design

### Breakpoint Utilities

```dart
class ResponsiveUtils {
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < AppSizes.breakpointSm;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= AppSizes.breakpointSm && width < AppSizes.breakpointMd;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= AppSizes.breakpointMd;
  }

  static double getContentPadding(BuildContext context) {
    if (isMobile(context)) return AppSizes.paddingMd;
    if (isTablet(context)) return AppSizes.paddingLg;
    return AppSizes.paddingXl;
  }
}
```

### Responsive Widget

```dart
class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= AppSizes.breakpointMd) {
          return desktop ?? tablet ?? mobile;
        } else if (constraints.maxWidth >= AppSizes.breakpointSm) {
          return tablet ?? mobile;
        } else {
          return mobile;
        }
      },
    );
  }
}
```

## Best Practices

### 1. Use Semantic Names
```dart
// Good - Semantic
padding: EdgeInsets.all(AppSizes.paddingMd),

// Bad - Direct values
padding: EdgeInsets.all(AppSizes.spacing16),
```

### 2. Follow the 8dp Grid
```dart
// Good - Multiple of 8
static const double customSpacing = 24.0; // 8 * 3

// Bad - Not following grid
static const double customSpacing = 25.0;
```

### 3. Use copyWith for Customization
```dart
// Good - Preserve base properties
Text(
  'Custom text',
  style: AppTextStyles.bodyMedium.copyWith(
    color: AppColors.primary,
    fontWeight: AppTextStyles.bold,
  ),
)

// Bad - Redefine everything
Text(
  'Custom text',
  style: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
    // Missing height, letterSpacing, etc.
  ),
)
```

### 4. Test with Both Themes
Always ensure your components work in both light and dark themes.

### 5. Use Const Constructors
```dart
// Good - Performance optimization
static const TextStyle bodyMedium = TextStyle(...);

// Bad - Creates new instance each time
static TextStyle get bodyMedium => TextStyle(...);
```

## Next Steps

- Learn about [Theming](../05-theming/README.md)
- Understand [Widget Architecture](../06-widget-architecture/README.md)
- Explore [Feature Structure](../07-feature-structure/README.md)
