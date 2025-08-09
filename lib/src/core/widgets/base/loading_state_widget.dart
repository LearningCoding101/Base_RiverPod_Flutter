import 'package:flutter/material.dart';

import 'package:mobile/src/core/constants/app_constants.dart';

/// A standardized loading indicator widget.
///
/// This widget provides a consistent loading experience across the app.
/// It can display a simple CircularProgressIndicator or a more advanced
/// shimmer/skeleton loader that mimics the shape of the content being loaded.
///
/// Example usage:
/// ```dart
/// // Simple loading
/// LoadingStateWidget()
///
/// // Loading with custom message
/// LoadingStateWidget(message: 'Loading users...')
///
/// // Shimmer loading
/// ShimmerLoadingWidget(
///   child: ListTile(), // Placeholder shape
/// )
/// ```
class LoadingStateWidget extends StatelessWidget {
  /// Creates a loading state widget.
  const LoadingStateWidget({
    super.key,
    this.message,
    this.size,
    this.color,
  });

  /// Optional message to display below the loading indicator.
  final String? message;

  /// Size of the loading indicator.
  final double? size;

  /// Color of the loading indicator.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: size ?? 40,
            height: size ?? 40,
            child: CircularProgressIndicator(
              color: color ?? AppColors.primary,
              strokeWidth: 3.0,
            ),
          ),
          if (message != null) ...[
            const SizedBox(height: AppSizes.spacingMd),
            Text(
              message!,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

/// A shimmer/skeleton loading widget that mimics content structure.
///
/// This provides a better user experience by showing the approximate
/// shape and structure of the content that will be loaded.
///
/// Example usage:
/// ```dart
/// ShimmerLoadingWidget(
///   child: Column(
///     children: [
///       Container(height: 20, color: Colors.grey[300]), // Title placeholder
///       SizedBox(height: 8),
///       Container(height: 14, color: Colors.grey[300]), // Subtitle placeholder
///     ],
///   ),
/// )
/// ```
class ShimmerLoadingWidget extends StatefulWidget {
  /// Creates a shimmer loading widget.
  const ShimmerLoadingWidget({
    super.key,
    required this.child,
    this.baseColor,
    this.highlightColor,
    this.direction = ShimmerDirection.ltr,
    this.period = const Duration(milliseconds: 1500),
  });

  /// The widget structure to show as a placeholder.
  final Widget child;

  /// Base color of the shimmer effect.
  final Color? baseColor;

  /// Highlight color of the shimmer effect.
  final Color? highlightColor;

  /// Direction of the shimmer animation.
  final ShimmerDirection direction;

  /// Duration of one shimmer cycle.
  final Duration period;

  @override
  State<ShimmerLoadingWidget> createState() => _ShimmerLoadingWidgetState();
}

class _ShimmerLoadingWidgetState extends State<ShimmerLoadingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.period,
      vsync: this,
    );
    _animation = Tween<double>(
      begin: -1.0,
      end: 2.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _animationController.repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final baseColor = widget.baseColor ??
        (theme.brightness == Brightness.light
            ? Colors.grey[300]!
            : Colors.grey[700]!);
    final highlightColor = widget.highlightColor ??
        (theme.brightness == Brightness.light
            ? Colors.grey[100]!
            : Colors.grey[500]!);

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) {
            return LinearGradient(
              colors: [
                baseColor,
                highlightColor,
                baseColor,
              ],
              stops: const [0.0, 0.5, 1.0],
              begin: _getGradientBegin(),
              end: _getGradientEnd(),
              transform:
                  _SlidingGradientTransform(slidePercent: _animation.value),
            ).createShader(bounds);
          },
          child: widget.child,
        );
      },
    );
  }

  AlignmentGeometry _getGradientBegin() {
    switch (widget.direction) {
      case ShimmerDirection.ltr:
        return Alignment.centerLeft;
      case ShimmerDirection.rtl:
        return Alignment.centerRight;
      case ShimmerDirection.ttb:
        return Alignment.topCenter;
      case ShimmerDirection.btt:
        return Alignment.bottomCenter;
    }
  }

  AlignmentGeometry _getGradientEnd() {
    switch (widget.direction) {
      case ShimmerDirection.ltr:
        return Alignment.centerRight;
      case ShimmerDirection.rtl:
        return Alignment.centerLeft;
      case ShimmerDirection.ttb:
        return Alignment.bottomCenter;
      case ShimmerDirection.btt:
        return Alignment.topCenter;
    }
  }
}

/// Direction of the shimmer animation.
enum ShimmerDirection {
  /// Left to right
  ltr,

  /// Right to left
  rtl,

  /// Top to bottom
  ttb,

  /// Bottom to top
  btt,
}

class _SlidingGradientTransform extends GradientTransform {
  const _SlidingGradientTransform({required this.slidePercent});

  final double slidePercent;

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(bounds.width * slidePercent, 0.0, 0.0);
  }
}

/// A simple shimmer placeholder for common UI elements.
class ShimmerPlaceholder extends StatelessWidget {
  /// Creates a shimmer placeholder.
  const ShimmerPlaceholder({
    super.key,
    this.width,
    this.height = 16,
    this.borderRadius,
  });

  /// Width of the placeholder. If null, takes available width.
  final double? width;

  /// Height of the placeholder.
  final double height;

  /// Border radius of the placeholder.
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: borderRadius ?? BorderRadius.circular(4),
      ),
    );
  }
}
