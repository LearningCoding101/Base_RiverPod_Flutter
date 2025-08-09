import 'package:flutter/material.dart';

import 'package:mobile/src/core/constants/app_constants.dart';

/// A custom button that encapsulates the app's styling and behavior.
///
/// This ensures all buttons in the app look and feel the same while providing
/// built-in loading state handling and consistent styling.
///
/// Example usage:
/// ```dart
/// BaseButton(
///   onPressed: () => _handleSubmit(),
///   text: 'Submit',
///   isLoading: isSubmitting,
/// )
///
/// BaseButton.secondary(
///   onPressed: () => _handleCancel(),
///   text: 'Cancel',
/// )
///
/// BaseButton.outlined(
///   onPressed: () => _handleEdit(),
///   text: 'Edit',
///   icon: Icons.edit,
/// )
/// ```
class BaseButton extends StatelessWidget {
  /// Creates a primary base button.
  const BaseButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.icon,
    this.isLoading = false,
    this.variant = ButtonVariant.primary,
    this.size = ButtonSize.medium,
    this.fullWidth = false,
    this.loadingText,
  });

  /// Creates a secondary base button.
  const BaseButton.secondary({
    super.key,
    required this.onPressed,
    required this.text,
    this.icon,
    this.isLoading = false,
    this.size = ButtonSize.medium,
    this.fullWidth = false,
    this.loadingText,
  }) : variant = ButtonVariant.secondary;

  /// Creates an outlined base button.
  const BaseButton.outlined({
    super.key,
    required this.onPressed,
    required this.text,
    this.icon,
    this.isLoading = false,
    this.size = ButtonSize.medium,
    this.fullWidth = false,
    this.loadingText,
  }) : variant = ButtonVariant.outlined;

  /// Creates a text base button.
  const BaseButton.text({
    super.key,
    required this.onPressed,
    required this.text,
    this.icon,
    this.isLoading = false,
    this.size = ButtonSize.medium,
    this.fullWidth = false,
    this.loadingText,
  }) : variant = ButtonVariant.text;

  /// Creates a destructive base button (for delete, remove actions).
  const BaseButton.destructive({
    super.key,
    required this.onPressed,
    required this.text,
    this.icon,
    this.isLoading = false,
    this.size = ButtonSize.medium,
    this.fullWidth = false,
    this.loadingText,
  }) : variant = ButtonVariant.destructive;

  /// Callback function when button is pressed.
  final VoidCallback? onPressed;

  /// Text to display on the button.
  final String text;

  /// Optional icon to display before the text.
  final IconData? icon;

  /// Whether the button is in loading state.
  final bool isLoading;

  /// Visual variant of the button.
  final ButtonVariant variant;

  /// Size of the button.
  final ButtonSize size;

  /// Whether the button should take the full width.
  final bool fullWidth;

  /// Text to display when loading. If null, uses the original text.
  final String? loadingText;

  @override
  Widget build(BuildContext context) {
    final buttonSize = _getButtonSize();
    final isEnabled = onPressed != null && !isLoading;

    Widget child = _buildButtonContent();

    if (fullWidth) {
      child = SizedBox(
        width: double.infinity,
        height: buttonSize.height,
        child: child,
      );
    }

    switch (variant) {
      case ButtonVariant.primary:
        return ElevatedButton(
          onPressed: isEnabled ? onPressed : null,
          style: _getPrimaryButtonStyle(buttonSize),
          child: child,
        );
      case ButtonVariant.secondary:
        return ElevatedButton(
          onPressed: isEnabled ? onPressed : null,
          style: _getSecondaryButtonStyle(buttonSize),
          child: child,
        );
      case ButtonVariant.outlined:
        return OutlinedButton(
          onPressed: isEnabled ? onPressed : null,
          style: _getOutlinedButtonStyle(buttonSize),
          child: child,
        );
      case ButtonVariant.text:
        return TextButton(
          onPressed: isEnabled ? onPressed : null,
          style: _getTextButtonStyle(buttonSize),
          child: child,
        );
      case ButtonVariant.destructive:
        return ElevatedButton(
          onPressed: isEnabled ? onPressed : null,
          style: _getDestructiveButtonStyle(buttonSize),
          child: child,
        );
    }
  }

  Widget _buildButtonContent() {
    if (isLoading) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: _getButtonSize().iconSize,
            height: _getButtonSize().iconSize,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                _getLoadingIndicatorColor(),
              ),
            ),
          ),
          const SizedBox(width: AppSizes.spacingSm),
          Text(
            loadingText ?? text,
            style: _getTextStyle(),
          ),
        ],
      );
    }

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: _getButtonSize().iconSize,
          ),
          const SizedBox(width: AppSizes.spacingSm),
          Text(
            text,
            style: _getTextStyle(),
          ),
        ],
      );
    }

    return Text(
      text,
      style: _getTextStyle(),
    );
  }

  _ButtonSize _getButtonSize() {
    switch (size) {
      case ButtonSize.small:
        return const _ButtonSize(
          height: 32,
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          iconSize: 16,
          fontSize: 14,
        );
      case ButtonSize.medium:
        return const _ButtonSize(
          height: 40,
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          iconSize: 18,
          fontSize: 16,
        );
      case ButtonSize.large:
        return const _ButtonSize(
          height: 48,
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          iconSize: 20,
          fontSize: 18,
        );
    }
  }

  ButtonStyle _getPrimaryButtonStyle(_ButtonSize buttonSize) {
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.onPrimary,
      disabledBackgroundColor: AppColors.onSurface.withOpacity(0.12),
      disabledForegroundColor: AppColors.onSurface.withOpacity(0.38),
      padding: buttonSize.padding,
      minimumSize: Size(0, buttonSize.height),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      ),
      elevation: AppSizes.elevationSm,
    );
  }

  ButtonStyle _getSecondaryButtonStyle(_ButtonSize buttonSize) {
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.secondary,
      foregroundColor: AppColors.onSecondary,
      disabledBackgroundColor: AppColors.onSurface.withOpacity(0.12),
      disabledForegroundColor: AppColors.onSurface.withOpacity(0.38),
      padding: buttonSize.padding,
      minimumSize: Size(0, buttonSize.height),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      ),
      elevation: AppSizes.elevationSm,
    );
  }

  ButtonStyle _getOutlinedButtonStyle(_ButtonSize buttonSize) {
    return OutlinedButton.styleFrom(
      foregroundColor: AppColors.primary,
      disabledForegroundColor: AppColors.onSurface.withOpacity(0.38),
      padding: buttonSize.padding,
      minimumSize: Size(0, buttonSize.height),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      ),
      side: BorderSide(
        color: AppColors.primary,
        width: 1.5,
      ),
    );
  }

  ButtonStyle _getTextButtonStyle(_ButtonSize buttonSize) {
    return TextButton.styleFrom(
      foregroundColor: AppColors.primary,
      disabledForegroundColor: AppColors.onSurface.withOpacity(0.38),
      padding: buttonSize.padding,
      minimumSize: Size(0, buttonSize.height),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      ),
    );
  }

  ButtonStyle _getDestructiveButtonStyle(_ButtonSize buttonSize) {
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.error,
      foregroundColor: AppColors.onError,
      disabledBackgroundColor: AppColors.onSurface.withOpacity(0.12),
      disabledForegroundColor: AppColors.onSurface.withOpacity(0.38),
      padding: buttonSize.padding,
      minimumSize: Size(0, buttonSize.height),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      ),
      elevation: AppSizes.elevationSm,
    );
  }

  TextStyle _getTextStyle() {
    final buttonSize = _getButtonSize();
    return TextStyle(
      fontSize: buttonSize.fontSize,
      fontWeight: FontWeight.w600,
    );
  }

  Color _getLoadingIndicatorColor() {
    switch (variant) {
      case ButtonVariant.primary:
        return AppColors.onPrimary;
      case ButtonVariant.secondary:
        return AppColors.onSecondary;
      case ButtonVariant.outlined:
      case ButtonVariant.text:
        return AppColors.primary;
      case ButtonVariant.destructive:
        return AppColors.onError;
    }
  }
}

/// Button variants available.
enum ButtonVariant {
  primary,
  secondary,
  outlined,
  text,
  destructive,
}

/// Button sizes available.
enum ButtonSize {
  small,
  medium,
  large,
}

class _ButtonSize {
  const _ButtonSize({
    required this.height,
    required this.padding,
    required this.iconSize,
    required this.fontSize,
  });

  final double height;
  final EdgeInsets padding;
  final double iconSize;
  final double fontSize;
}

/// A specialized button for icon-only actions.
class IconButton extends StatelessWidget {
  /// Creates an icon button.
  const IconButton({
    super.key,
    required this.onPressed,
    required this.icon,
    this.tooltip,
    this.isLoading = false,
    this.variant = IconButtonVariant.standard,
    this.size = IconButtonSize.medium,
  });

  /// Creates a filled icon button.
  const IconButton.filled({
    super.key,
    required this.onPressed,
    required this.icon,
    this.tooltip,
    this.isLoading = false,
    this.size = IconButtonSize.medium,
  }) : variant = IconButtonVariant.filled;

  /// Creates an outlined icon button.
  const IconButton.outlined({
    super.key,
    required this.onPressed,
    required this.icon,
    this.tooltip,
    this.isLoading = false,
    this.size = IconButtonSize.medium,
  }) : variant = IconButtonVariant.outlined;

  /// Callback function when button is pressed.
  final VoidCallback? onPressed;

  /// Icon to display.
  final IconData icon;

  /// Tooltip text for accessibility.
  final String? tooltip;

  /// Whether the button is in loading state.
  final bool isLoading;

  /// Visual variant of the icon button.
  final IconButtonVariant variant;

  /// Size of the icon button.
  final IconButtonSize size;

  @override
  Widget build(BuildContext context) {
    final buttonSize = _getIconButtonSize();
    final isEnabled = onPressed != null && !isLoading;

    Widget iconWidget = isLoading
        ? SizedBox(
            width: buttonSize.iconSize,
            height: buttonSize.iconSize,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                _getIconColor(),
              ),
            ),
          )
        : Icon(
            icon,
            size: buttonSize.iconSize,
            color: _getIconColor(),
          );

    Widget button;
    switch (variant) {
      case IconButtonVariant.standard:
        button = Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: isEnabled ? onPressed : null,
            borderRadius: BorderRadius.circular(buttonSize.size / 2),
            child: Container(
              width: buttonSize.size,
              height: buttonSize.size,
              alignment: Alignment.center,
              child: iconWidget,
            ),
          ),
        );
        break;
      case IconButtonVariant.filled:
        button = Material(
          color: isEnabled
              ? AppColors.primary
              : AppColors.onSurface.withOpacity(0.12),
          borderRadius: BorderRadius.circular(buttonSize.size / 2),
          child: InkWell(
            onTap: isEnabled ? onPressed : null,
            borderRadius: BorderRadius.circular(buttonSize.size / 2),
            child: Container(
              width: buttonSize.size,
              height: buttonSize.size,
              alignment: Alignment.center,
              child: iconWidget,
            ),
          ),
        );
        break;
      case IconButtonVariant.outlined:
        button = Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: isEnabled ? onPressed : null,
            borderRadius: BorderRadius.circular(buttonSize.size / 2),
            child: Container(
              width: buttonSize.size,
              height: buttonSize.size,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border.all(
                  color: isEnabled
                      ? AppColors.primary
                      : AppColors.onSurface.withOpacity(0.38),
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(buttonSize.size / 2),
              ),
              child: iconWidget,
            ),
          ),
        );
        break;
    }

    if (tooltip != null) {
      return Tooltip(
        message: tooltip!,
        child: button,
      );
    }

    return button;
  }

  _IconButtonSize _getIconButtonSize() {
    switch (size) {
      case IconButtonSize.small:
        return const _IconButtonSize(size: 32, iconSize: 16);
      case IconButtonSize.medium:
        return const _IconButtonSize(size: 40, iconSize: 20);
      case IconButtonSize.large:
        return const _IconButtonSize(size: 48, iconSize: 24);
    }
  }

  Color _getIconColor() {
    final isEnabled = onPressed != null && !isLoading;

    switch (variant) {
      case IconButtonVariant.standard:
      case IconButtonVariant.outlined:
        return isEnabled
            ? AppColors.onSurface
            : AppColors.onSurface.withOpacity(0.38);
      case IconButtonVariant.filled:
        return isEnabled
            ? AppColors.onPrimary
            : AppColors.onSurface.withOpacity(0.38);
    }
  }
}

/// Icon button variants available.
enum IconButtonVariant {
  standard,
  filled,
  outlined,
}

/// Icon button sizes available.
enum IconButtonSize {
  small,
  medium,
  large,
}

class _IconButtonSize {
  const _IconButtonSize({
    required this.size,
    required this.iconSize,
  });

  final double size;
  final double iconSize;
}
