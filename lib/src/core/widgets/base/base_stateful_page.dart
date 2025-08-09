import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mobile/src/core/constants/app_constants.dart';

/// A base stateful page widget that provides consistent layout structure for screens
/// that need to manage local state.
///
/// This widget extends ConsumerStatefulWidget for pages that need to manage local state
/// that doesn't belong in a provider, such as AnimationController, TextEditingController,
/// or TabController.
///
/// Example usage:
/// ```dart
/// class MyStatefulScreen extends BaseStatefulPage {
///   @override
///   String? get appBarTitle => 'My Screen';
///
///   @override
///   Widget buildBody(BuildContext context, WidgetRef ref) {
///     return Center(child: Text('Hello World'));
///   }
/// }
/// ```
abstract class BaseStatefulPage extends ConsumerStatefulWidget {
  /// Creates a base stateful page with consistent styling.
  const BaseStatefulPage({super.key});

  /// The title to display in the app bar.
  /// If null, no app bar will be shown unless [buildAppBar] returns a widget.
  String? get appBarTitle => null;

  /// Custom app bar builder. If this returns a widget, [appBarTitle] will be ignored.
  PreferredSizeWidget? buildAppBar(BuildContext context, WidgetRef ref) => null;

  /// Build the primary content of the page.
  Widget buildBody(BuildContext context, WidgetRef ref);

  /// Optional floating action button builder.
  Widget? buildFloatingActionButton(BuildContext context, WidgetRef ref) =>
      null;

  /// Position of the floating action button.
  FloatingActionButtonLocation? get floatingActionButtonLocation => null;

  /// Background color of the scaffold. Defaults to theme background color.
  Color? backgroundColor(BuildContext context) => null;

  /// Whether the body should resize when the keyboard appears.
  bool? get resizeToAvoidBottomInset => null;

  /// Optional drawer builder.
  Widget? buildDrawer(BuildContext context, WidgetRef ref) => null;

  /// Optional end drawer builder.
  Widget? buildEndDrawer(BuildContext context, WidgetRef ref) => null;

  /// Optional bottom navigation bar builder.
  Widget? buildBottomNavigationBar(BuildContext context, WidgetRef ref) => null;

  /// Actions to display in the app bar.
  List<Widget>? buildAppBarActions(BuildContext context, WidgetRef ref) => null;

  /// Whether to automatically imply leading widget in app bar.
  bool get automaticallyImplyLeading => true;

  /// Whether the body should extend behind the app bar.
  bool get extendBodyBehindAppBar => false;

  /// Padding around the body content.
  EdgeInsets? get padding => null;

  /// Whether to include safe area padding on top.
  bool get safeAreaTop => true;

  /// Whether to include safe area padding on bottom.
  bool get safeAreaBottom => true;

  /// Whether to include safe area padding on left.
  bool get safeAreaLeft => true;

  /// Whether to include safe area padding on right.
  bool get safeAreaRight => true;

  @override
  BaseStatefulPageState createState() => BaseStatefulPageState();
}

/// The state class for BaseStatefulPage.
///
/// Override [initState], [dispose], and other lifecycle methods as needed
/// in your concrete implementations.
class BaseStatefulPageState extends ConsumerState<BaseStatefulPage> {
  @override
  Widget build(BuildContext context) {
    // Build the app bar
    PreferredSizeWidget? resolvedAppBar = widget.buildAppBar(context, ref);

    if (resolvedAppBar == null && widget.appBarTitle != null) {
      resolvedAppBar = AppBar(
        title: Text(
          widget.appBarTitle!,
          style: AppTextStyles.titleLarge.copyWith(
            color: AppColors.onPrimary,
            fontWeight: AppTextStyles.medium,
          ),
        ),
        backgroundColor: AppColors.primary,
        elevation: AppSizes.elevationMd,
        actions: widget.buildAppBarActions(context, ref),
        automaticallyImplyLeading: widget.automaticallyImplyLeading,
      );
    }

    // Build body with padding if provided
    Widget resolvedBody = widget.buildBody(context, ref);
    if (widget.padding != null) {
      resolvedBody = Padding(
        padding: widget.padding!,
        child: resolvedBody,
      );
    }

    // Wrap with SafeArea if needed
    resolvedBody = SafeArea(
      top: widget.safeAreaTop,
      bottom: widget.safeAreaBottom,
      left: widget.safeAreaLeft,
      right: widget.safeAreaRight,
      child: resolvedBody,
    );

    return Scaffold(
      appBar: resolvedAppBar,
      body: resolvedBody,
      floatingActionButton: widget.buildFloatingActionButton(context, ref),
      floatingActionButtonLocation: widget.floatingActionButtonLocation,
      backgroundColor: widget.backgroundColor(context) ?? AppColors.background,
      resizeToAvoidBottomInset: widget.resizeToAvoidBottomInset,
      drawer: widget.buildDrawer(context, ref),
      endDrawer: widget.buildEndDrawer(context, ref),
      bottomNavigationBar: widget.buildBottomNavigationBar(context, ref),
      extendBodyBehindAppBar: widget.extendBodyBehindAppBar,
    );
  }
}
