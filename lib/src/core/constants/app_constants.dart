/// Centralized export for all styling constants
/// This file makes it easy to import all styling constants in one go
///
/// Usage:
/// ```dart
/// import 'package:mobile/src/core/constants/app_constants.dart';
///
/// // Then use:
/// Container(
///   color: AppColors.primary,
///   padding: EdgeInsets.all(AppSizes.paddingMd),
///   child: Text('Hello', style: AppTextStyles.headlineMedium),
/// )
/// ```

// Export all constant files
export 'app_colors.dart';
export 'app_text_styles.dart';
export 'app_sizes.dart';
export 'api_constants.dart';

// Export theme
export '../theme/app_theme.dart';
