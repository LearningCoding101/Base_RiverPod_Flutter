import 'package:flutter/material.dart';

import 'package:mobile/src/core/constants/app_constants.dart';
import 'package:mobile/src/core/widgets/base/base_button.dart';

/// Utility functions for showing standardized dialogs with consistent styling.
///
/// This ensures all dialogs in the app match the theme and simplifies the
/// calling code by providing common dialog patterns.
///
/// Example usage:
/// ```dart
/// // Simple alert
/// BaseDialog.showAlert(
///   context: context,
///   title: 'Success',
///   message: 'Your data has been saved successfully.',
/// );
///
/// // Confirmation dialog
/// final result = await BaseDialog.showConfirmation(
///   context: context,
///   title: 'Delete Item',
///   message: 'Are you sure you want to delete this item? This action cannot be undone.',
///   destructive: true,
/// );
///
/// // Custom dialog
/// BaseDialog.show(
///   context: context,
///   child: CustomDialogContent(),
/// );
/// ```
class BaseDialog {
  BaseDialog._();

  /// Shows a basic dialog with custom content.
  static Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
    bool barrierDismissible = true,
    Color? barrierColor,
    String? barrierLabel,
    bool useSafeArea = true,
    RouteSettings? routeSettings,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
      barrierLabel: barrierLabel,
      useSafeArea: useSafeArea,
      routeSettings: routeSettings,
      builder: (context) => child,
    );
  }

  /// Shows a simple alert dialog with a title, message, and OK button.
  static Future<void> showAlert({
    required BuildContext context,
    required String title,
    required String message,
    String okText = 'OK',
    IconData? icon,
    Color? iconColor,
    VoidCallback? onOk,
  }) {
    return show<void>(
      context: context,
      child: _AlertDialog(
        title: title,
        message: message,
        okText: okText,
        icon: icon,
        iconColor: iconColor,
        onOk: onOk,
      ),
    );
  }

  /// Shows a confirmation dialog with cancel and confirm buttons.
  /// Returns true if confirmed, false if cancelled, null if dismissed.
  static Future<bool?> showConfirmation({
    required BuildContext context,
    required String title,
    required String message,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
    bool destructive = false,
    IconData? icon,
    Color? iconColor,
  }) {
    return show<bool>(
      context: context,
      child: _ConfirmationDialog(
        title: title,
        message: message,
        confirmText: confirmText,
        cancelText: cancelText,
        destructive: destructive,
        icon: icon,
        iconColor: iconColor,
      ),
    );
  }

  /// Shows an error dialog with retry and cancel options.
  static Future<bool?> showError({
    required BuildContext context,
    required String title,
    required String message,
    String retryText = 'Retry',
    String cancelText = 'Cancel',
    bool showRetry = true,
  }) {
    return show<bool>(
      context: context,
      child: _ErrorDialog(
        title: title,
        message: message,
        retryText: retryText,
        cancelText: cancelText,
        showRetry: showRetry,
      ),
    );
  }

  /// Shows a loading dialog that can be dismissed programmatically.
  static Future<T?> showLoading<T>({
    required BuildContext context,
    String message = 'Loading...',
    bool barrierDismissible = false,
  }) {
    return show<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      child: _LoadingDialog(message: message),
    );
  }

  /// Shows an input dialog for text input.
  static Future<String?> showInput({
    required BuildContext context,
    required String title,
    String? message,
    String? initialValue,
    String? hintText,
    String confirmText = 'OK',
    String cancelText = 'Cancel',
    TextInputType? keyboardType,
    int maxLines = 1,
    int? maxLength,
    String? Function(String?)? validator,
  }) {
    return show<String>(
      context: context,
      child: _InputDialog(
        title: title,
        message: message,
        initialValue: initialValue,
        hintText: hintText,
        confirmText: confirmText,
        cancelText: cancelText,
        keyboardType: keyboardType,
        maxLines: maxLines,
        maxLength: maxLength,
        validator: validator,
      ),
    );
  }

  /// Shows a list selection dialog.
  static Future<T?> showSelection<T>({
    required BuildContext context,
    required String title,
    required List<T> items,
    required String Function(T) itemBuilder,
    T? selectedItem,
    bool allowMultiple = false,
  }) {
    return show<T>(
      context: context,
      child: _SelectionDialog<T>(
        title: title,
        items: items,
        itemBuilder: itemBuilder,
        selectedItem: selectedItem,
        allowMultiple: allowMultiple,
      ),
    );
  }
}

/// Base dialog widget with consistent styling.
class _BaseDialogWidget extends StatelessWidget {
  const _BaseDialogWidget({
    this.title,
    this.icon,
    this.iconColor,
    required this.content,
    this.actions,
  });

  final String? title;
  final IconData? icon;
  final Color? iconColor;
  final Widget content;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
      ),
      elevation: AppSizes.elevationLg,
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title != null) ...[
              Row(
                children: [
                  if (icon != null) ...[
                    Icon(
                      icon,
                      color: iconColor ?? AppColors.primary,
                      size: 24,
                    ),
                    const SizedBox(width: AppSizes.spacingMd),
                  ],
                  Expanded(
                    child: Text(
                      title!,
                      style: AppTextStyles.titleLarge.copyWith(
                        color: AppColors.onSurface,
                        fontWeight: AppTextStyles.medium,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.spacingMd),
            ],
            content,
            if (actions != null && actions!.isNotEmpty) ...[
              const SizedBox(height: AppSizes.spacingLg),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: actions!
                    .map((action) => [action])
                    .expand((x) => x)
                    .toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _AlertDialog extends StatelessWidget {
  const _AlertDialog({
    required this.title,
    required this.message,
    required this.okText,
    this.icon,
    this.iconColor,
    this.onOk,
  });

  final String title;
  final String message;
  final String okText;
  final IconData? icon;
  final Color? iconColor;
  final VoidCallback? onOk;

  @override
  Widget build(BuildContext context) {
    return _BaseDialogWidget(
      title: title,
      icon: icon,
      iconColor: iconColor,
      content: Text(
        message,
        style: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.onSurfaceVariant,
        ),
      ),
      actions: [
        BaseButton(
          onPressed: () {
            Navigator.of(context).pop();
            onOk?.call();
          },
          text: okText,
          size: ButtonSize.medium,
        ),
      ],
    );
  }
}

class _ConfirmationDialog extends StatelessWidget {
  const _ConfirmationDialog({
    required this.title,
    required this.message,
    required this.confirmText,
    required this.cancelText,
    required this.destructive,
    this.icon,
    this.iconColor,
  });

  final String title;
  final String message;
  final String confirmText;
  final String cancelText;
  final bool destructive;
  final IconData? icon;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return _BaseDialogWidget(
      title: title,
      icon: icon ?? (destructive ? Icons.warning_amber : Icons.help_outline),
      iconColor:
          iconColor ?? (destructive ? AppColors.warning : AppColors.info),
      content: Text(
        message,
        style: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.onSurfaceVariant,
        ),
      ),
      actions: [
        BaseButton.text(
          onPressed: () => Navigator.of(context).pop(false),
          text: cancelText,
          size: ButtonSize.medium,
        ),
        const SizedBox(width: AppSizes.spacingMd),
        destructive
            ? BaseButton.destructive(
                onPressed: () => Navigator.of(context).pop(true),
                text: confirmText,
                size: ButtonSize.medium,
              )
            : BaseButton(
                onPressed: () => Navigator.of(context).pop(true),
                text: confirmText,
                size: ButtonSize.medium,
              ),
      ],
    );
  }
}

class _ErrorDialog extends StatelessWidget {
  const _ErrorDialog({
    required this.title,
    required this.message,
    required this.retryText,
    required this.cancelText,
    required this.showRetry,
  });

  final String title;
  final String message;
  final String retryText;
  final String cancelText;
  final bool showRetry;

  @override
  Widget build(BuildContext context) {
    return _BaseDialogWidget(
      title: title,
      icon: Icons.error_outline,
      iconColor: AppColors.error,
      content: Text(
        message,
        style: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.onSurfaceVariant,
        ),
      ),
      actions: [
        if (showRetry) ...[
          BaseButton.text(
            onPressed: () => Navigator.of(context).pop(false),
            text: cancelText,
            size: ButtonSize.medium,
          ),
          const SizedBox(width: AppSizes.spacingMd),
          BaseButton(
            onPressed: () => Navigator.of(context).pop(true),
            text: retryText,
            size: ButtonSize.medium,
          ),
        ] else
          BaseButton(
            onPressed: () => Navigator.of(context).pop(false),
            text: cancelText,
            size: ButtonSize.medium,
          ),
      ],
    );
  }
}

class _LoadingDialog extends StatelessWidget {
  const _LoadingDialog({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return _BaseDialogWidget(
      content: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(width: AppSizes.spacingLg),
          Expanded(
            child: Text(
              message,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InputDialog extends StatefulWidget {
  const _InputDialog({
    required this.title,
    this.message,
    this.initialValue,
    this.hintText,
    required this.confirmText,
    required this.cancelText,
    this.keyboardType,
    required this.maxLines,
    this.maxLength,
    this.validator,
  });

  final String title;
  final String? message;
  final String? initialValue;
  final String? hintText;
  final String confirmText;
  final String cancelText;
  final TextInputType? keyboardType;
  final int maxLines;
  final int? maxLength;
  final String? Function(String?)? validator;

  @override
  State<_InputDialog> createState() => _InputDialogState();
}

class _InputDialogState extends State<_InputDialog> {
  late TextEditingController _controller;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _BaseDialogWidget(
      title: widget.title,
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.message != null) ...[
              Text(
                widget.message!,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSizes.spacingMd),
            ],
            TextFormField(
              controller: _controller,
              keyboardType: widget.keyboardType,
              maxLines: widget.maxLines,
              maxLength: widget.maxLength,
              validator: widget.validator,
              autofocus: true,
              decoration: InputDecoration(
                hintText: widget.hintText,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingMd,
                  vertical: AppSizes.paddingMd,
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        BaseButton.text(
          onPressed: () => Navigator.of(context).pop(),
          text: widget.cancelText,
          size: ButtonSize.medium,
        ),
        const SizedBox(width: AppSizes.spacingMd),
        BaseButton(
          onPressed: () {
            if (_formKey.currentState?.validate() == true) {
              Navigator.of(context).pop(_controller.text);
            }
          },
          text: widget.confirmText,
          size: ButtonSize.medium,
        ),
      ],
    );
  }
}

class _SelectionDialog<T> extends StatefulWidget {
  const _SelectionDialog({
    required this.title,
    required this.items,
    required this.itemBuilder,
    this.selectedItem,
    required this.allowMultiple,
  });

  final String title;
  final List<T> items;
  final String Function(T) itemBuilder;
  final T? selectedItem;
  final bool allowMultiple;

  @override
  State<_SelectionDialog<T>> createState() => _SelectionDialogState<T>();
}

class _SelectionDialogState<T> extends State<_SelectionDialog<T>> {
  late T? selectedItem;
  late Set<T> selectedItems;

  @override
  void initState() {
    super.initState();
    selectedItem = widget.selectedItem;
    selectedItems = widget.selectedItem != null ? {widget.selectedItem!} : {};
  }

  @override
  Widget build(BuildContext context) {
    return _BaseDialogWidget(
      title: widget.title,
      content: Container(
        constraints: const BoxConstraints(maxHeight: 300),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: widget.items.map((item) {
              final isSelected = widget.allowMultiple
                  ? selectedItems.contains(item)
                  : selectedItem == item;

              return ListTile(
                title: Text(widget.itemBuilder(item)),
                leading: widget.allowMultiple
                    ? Checkbox(
                        value: isSelected,
                        onChanged: (value) {
                          setState(() {
                            if (value == true) {
                              selectedItems.add(item);
                            } else {
                              selectedItems.remove(item);
                            }
                          });
                        },
                      )
                    : Radio<T>(
                        value: item,
                        groupValue: selectedItem,
                        onChanged: (value) {
                          setState(() {
                            selectedItem = value;
                          });
                        },
                      ),
                onTap: () {
                  if (widget.allowMultiple) {
                    setState(() {
                      if (selectedItems.contains(item)) {
                        selectedItems.remove(item);
                      } else {
                        selectedItems.add(item);
                      }
                    });
                  } else {
                    Navigator.of(context).pop(item);
                  }
                },
              );
            }).toList(),
          ),
        ),
      ),
      actions: widget.allowMultiple
          ? [
              BaseButton.text(
                onPressed: () => Navigator.of(context).pop(),
                text: 'Cancel',
                size: ButtonSize.medium,
              ),
              const SizedBox(width: AppSizes.spacingMd),
              BaseButton(
                onPressed: () =>
                    Navigator.of(context).pop(selectedItems.toList()),
                text: 'OK',
                size: ButtonSize.medium,
              ),
            ]
          : [
              BaseButton.text(
                onPressed: () => Navigator.of(context).pop(),
                text: 'Cancel',
                size: ButtonSize.medium,
              ),
            ],
    );
  }
}
