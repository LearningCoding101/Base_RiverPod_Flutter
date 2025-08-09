import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mobile/src/core/constants/app_constants.dart';

/// A base page widget that provides consistent layout structure for all screens.
///
/// This widget extends ConsumerWidget to allow any part of your page to easily
/// react to provider changes. It provides a standardized Scaffold with predefined
/// AppBar styling, background color, and body structure.
///
/// Example usage:
/// ```dart
/// class MyScreen extends StatelessWidget {
///   @override
///   Widget build(BuildContext context) {
///     return BasePage(
///       appBarTitle: 'My Screen',
///       body: Center(child: Text('Hello World')),
///       floatingActionButton: FloatingActionButton(
///         onPressed: () {},
///         child: Icon(Icons.add),
///       ),
///     );
///   }
/// }
/// ```
class BasePage extends ConsumerWidget {
  /// Creates a base page with consistent styling.
  const BasePage({
    super.key,
    this.appBarTitle,
    this.appBar,
    required this.body,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.backgroundColor,
    this.resizeToAvoidBottomInset,
    this.drawer,
    this.endDrawer,
    this.bottomNavigationBar,
    this.appBarActions,
    this.automaticallyImplyLeading = true,
    this.extendBodyBehindAppBar = false,
    this.padding,
    this.safeAreaTop = true,
    this.safeAreaBottom = true,
    this.safeAreaLeft = true,
    this.safeAreaRight = true,
  });

  /// The title to display in the app bar.
  /// If null, no app bar will be shown unless [appBar] is provided.
  final String? appBarTitle;

  /// Custom app bar. If provided, [appBarTitle] will be ignored.
  final PreferredSizeWidget? appBar;

  /// The primary content of the page.
  final Widget body;

  /// Optional floating action button.
  final Widget? floatingActionButton;

  /// Position of the floating action button.
  final FloatingActionButtonLocation? floatingActionButtonLocation;

  /// Background color of the scaffold. Defaults to theme background color.
  final Color? backgroundColor;

  /// Whether the body should resize when the keyboard appears.
  final bool? resizeToAvoidBottomInset;

  /// Optional drawer widget.
  final Widget? drawer;

  /// Optional end drawer widget.
  final Widget? endDrawer;

  /// Optional bottom navigation bar.
  final Widget? bottomNavigationBar;

  /// Actions to display in the app bar.
  final List<Widget>? appBarActions;

  /// Whether to automatically imply leading widget in app bar.
  final bool automaticallyImplyLeading;

  /// Whether the body should extend behind the app bar.
  final bool extendBodyBehindAppBar;

  /// Padding around the body content.
  final EdgeInsets? padding;

  /// Whether to include safe area padding on top.
  final bool safeAreaTop;

  /// Whether to include safe area padding on bottom.
  final bool safeAreaBottom;

  /// Whether to include safe area padding on left.
  final bool safeAreaLeft;

  /// Whether to include safe area padding on right.
  final bool safeAreaRight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Build the app bar if title is provided and no custom app bar is given
    PreferredSizeWidget? resolvedAppBar;
    if (appBar != null) {
      resolvedAppBar = appBar;
    } else if (appBarTitle != null) {
      resolvedAppBar = AppBar(
        title: Text(
          appBarTitle!,
          style: AppTextStyles.titleLarge.copyWith(
            color: AppColors.onPrimary,
            fontWeight: AppTextStyles.medium,
          ),
        ),
        backgroundColor: AppColors.primary,
        elevation: AppSizes.elevationMd,
        actions: appBarActions,
        automaticallyImplyLeading: automaticallyImplyLeading,
      );
    }

    // Wrap body with padding if provided
    Widget resolvedBody = body;
    if (padding != null) {
      resolvedBody = Padding(
        padding: padding!,
        child: body,
      );
    }

    // Wrap with SafeArea if needed
    resolvedBody = SafeArea(
      top: safeAreaTop,
      bottom: safeAreaBottom,
      left: safeAreaLeft,
      right: safeAreaRight,
      child: resolvedBody,
    );

    return Scaffold(
      appBar: resolvedAppBar,
      body: resolvedBody,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
      backgroundColor: backgroundColor ?? AppColors.background,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      drawer: drawer,
      endDrawer: endDrawer,
      bottomNavigationBar: bottomNavigationBar,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
    );
  }
}
