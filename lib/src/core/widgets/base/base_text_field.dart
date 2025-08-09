import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:mobile/src/core/constants/app_constants.dart';

/// A wrapper around TextFormField with consistent styling and validation.
///
/// This widget ensures all text fields in the app have consistent appearance
/// and behavior while providing common functionality like validation,
/// character limits, and different input types.
///
/// Example usage:
/// ```dart
/// BaseTextField(
///   controller: nameController,
///   labelText: 'Full Name',
///   validator: (value) => value?.isEmpty == true ? 'Name is required' : null,
/// )
///
/// BaseTextField.email(
///   controller: emailController,
///   labelText: 'Email Address',
/// )
///
/// BaseTextField.password(
///   controller: passwordController,
///   labelText: 'Password',
/// )
/// ```
class BaseTextField extends StatefulWidget {
  /// Creates a base text field.
  const BaseTextField({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.maxLength,
    this.maxLines = 1,
    this.minLines,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.textCapitalization = TextCapitalization.none,
    this.style,
    this.decoration,
  });

  /// Creates an email text field with email keyboard and validation.
  const BaseTextField.email({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.helperText,
    this.errorText,
    this.prefixIcon = Icons.email_outlined,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.textInputAction,
    this.inputFormatters,
    this.maxLength,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.style,
    this.decoration,
  })  : keyboardType = TextInputType.emailAddress,
        textCapitalization = TextCapitalization.none,
        autocorrect = false,
        enableSuggestions = false,
        obscureText = false,
        maxLines = 1,
        minLines = null;

  /// Creates a password text field with obscured text and toggle visibility.
  const BaseTextField.password({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.helperText,
    this.errorText,
    this.prefixIcon = Icons.lock_outline,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.textInputAction,
    this.inputFormatters,
    this.maxLength,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.style,
    this.decoration,
  })  : keyboardType = TextInputType.visiblePassword,
        textCapitalization = TextCapitalization.none,
        autocorrect = false,
        enableSuggestions = false,
        obscureText = true,
        maxLines = 1,
        minLines = null;

  /// Creates a phone number text field.
  const BaseTextField.phone({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.helperText,
    this.errorText,
    this.prefixIcon = Icons.phone_outlined,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.textInputAction,
    this.inputFormatters,
    this.maxLength,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.style,
    this.decoration,
  })  : keyboardType = TextInputType.phone,
        textCapitalization = TextCapitalization.none,
        autocorrect = false,
        enableSuggestions = false,
        obscureText = false,
        maxLines = 1,
        minLines = null;

  /// Creates a multiline text field for longer text input.
  const BaseTextField.multiline({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.textInputAction,
    this.inputFormatters,
    this.maxLength,
    this.maxLines = 3,
    this.minLines = 1,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.textCapitalization = TextCapitalization.sentences,
    this.style,
    this.decoration,
  })  : keyboardType = TextInputType.multiline,
        obscureText = false;

  /// Creates a number input text field.
  const BaseTextField.number({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.textInputAction,
    this.inputFormatters,
    this.maxLength,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.style,
    this.decoration,
  })  : keyboardType = TextInputType.number,
        textCapitalization = TextCapitalization.none,
        autocorrect = false,
        enableSuggestions = false,
        obscureText = false,
        maxLines = 1,
        minLines = null;

  /// Text editing controller.
  final TextEditingController? controller;

  /// Label text displayed above the field.
  final String? labelText;

  /// Hint text displayed when field is empty.
  final String? hintText;

  /// Helper text displayed below the field.
  final String? helperText;

  /// Error text to display.
  final String? errorText;

  /// Icon displayed at the beginning of the field.
  final IconData? prefixIcon;

  /// Widget displayed at the end of the field.
  final Widget? suffixIcon;

  /// Validation function.
  final String? Function(String?)? validator;

  /// Called when the text changes.
  final void Function(String)? onChanged;

  /// Called when the user submits the field.
  final void Function(String)? onSubmitted;

  /// Called when the field is tapped.
  final VoidCallback? onTap;

  /// Type of keyboard to display.
  final TextInputType? keyboardType;

  /// Action button to display on the keyboard.
  final TextInputAction? textInputAction;

  /// Input formatters to apply to the text.
  final List<TextInputFormatter>? inputFormatters;

  /// Maximum number of characters allowed.
  final int? maxLength;

  /// Maximum number of lines to display.
  final int? maxLines;

  /// Minimum number of lines to display.
  final int? minLines;

  /// Whether to obscure the text (for passwords).
  final bool obscureText;

  /// Whether the field is enabled.
  final bool enabled;

  /// Whether the field is read-only.
  final bool readOnly;

  /// Whether to autofocus this field.
  final bool autofocus;

  /// Whether to enable autocorrect.
  final bool autocorrect;

  /// Whether to enable suggestions.
  final bool enableSuggestions;

  /// How to capitalize text being entered.
  final TextCapitalization textCapitalization;

  /// Text style to apply to the field.
  final TextStyle? style;

  /// Custom input decoration. If provided, will override default styling.
  final InputDecoration? decoration;

  @override
  State<BaseTextField> createState() => _BaseTextFieldState();
}

class _BaseTextFieldState extends State<BaseTextField> {
  bool _obscureText = false;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      focusNode: _focusNode,
      validator: widget.validator,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onSubmitted,
      onTap: widget.onTap,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      inputFormatters: widget.inputFormatters,
      maxLength: widget.maxLength,
      maxLines: widget.obscureText ? 1 : widget.maxLines,
      minLines: widget.minLines,
      obscureText: _obscureText,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      autofocus: widget.autofocus,
      autocorrect: widget.autocorrect,
      enableSuggestions: widget.enableSuggestions,
      textCapitalization: widget.textCapitalization,
      style: widget.style ?? _getDefaultTextStyle(),
      decoration: widget.decoration ?? _buildInputDecoration(),
    );
  }

  TextStyle _getDefaultTextStyle() {
    return AppTextStyles.bodyLarge.copyWith(
      color: widget.enabled
          ? AppColors.onSurface
          : AppColors.onSurface.withOpacity(0.38),
    );
  }

  InputDecoration _buildInputDecoration() {
    return InputDecoration(
      labelText: widget.labelText,
      hintText: widget.hintText,
      helperText: widget.helperText,
      errorText: widget.errorText,
      prefixIcon: widget.prefixIcon != null
          ? Icon(
              widget.prefixIcon,
              color: _focusNode.hasFocus
                  ? AppColors.primary
                  : AppColors.onSurfaceVariant,
            )
          : null,
      suffixIcon: _buildSuffixIcon(),
      border: _buildBorder(),
      enabledBorder: _buildBorder(),
      focusedBorder: _buildBorder(focused: true),
      errorBorder: _buildBorder(error: true),
      focusedErrorBorder: _buildBorder(error: true, focused: true),
      disabledBorder: _buildBorder(disabled: true),
      filled: true,
      fillColor: widget.enabled
          ? AppColors.surface
          : AppColors.onSurface.withOpacity(0.04),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSizes.paddingMd,
        vertical: AppSizes.paddingMd,
      ),
      labelStyle: AppTextStyles.bodyMedium.copyWith(
        color: _focusNode.hasFocus
            ? AppColors.primary
            : AppColors.onSurfaceVariant,
      ),
      hintStyle: AppTextStyles.bodyMedium.copyWith(
        color: AppColors.onSurfaceVariant.withOpacity(0.6),
      ),
      helperStyle: AppTextStyles.bodySmall.copyWith(
        color: AppColors.onSurfaceVariant,
      ),
      errorStyle: AppTextStyles.bodySmall.copyWith(
        color: AppColors.error,
      ),
      counterStyle: AppTextStyles.bodySmall.copyWith(
        color: AppColors.onSurfaceVariant,
      ),
    );
  }

  Widget? _buildSuffixIcon() {
    // For password fields, add visibility toggle
    if (widget.obscureText) {
      return IconButton(
        icon: Icon(
          _obscureText ? Icons.visibility : Icons.visibility_off,
          color: AppColors.onSurfaceVariant,
        ),
        onPressed: () {
          setState(() {
            _obscureText = !_obscureText;
          });
        },
        tooltip: _obscureText ? 'Show password' : 'Hide password',
      );
    }

    return widget.suffixIcon;
  }

  OutlineInputBorder _buildBorder({
    bool focused = false,
    bool error = false,
    bool disabled = false,
  }) {
    Color borderColor;
    double borderWidth;

    if (error) {
      borderColor = AppColors.error;
      borderWidth = focused ? 2.0 : 1.5;
    } else if (disabled) {
      borderColor = AppColors.onSurface.withOpacity(0.12);
      borderWidth = 1.0;
    } else if (focused) {
      borderColor = AppColors.primary;
      borderWidth = 2.0;
    } else {
      borderColor = AppColors.inputBorder;
      borderWidth = 1.0;
    }

    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      borderSide: BorderSide(
        color: borderColor,
        width: borderWidth,
      ),
    );
  }
}

/// Common text field validators.
class TextFieldValidators {
  TextFieldValidators._();

  /// Validates that a field is not empty.
  static String? required(String? value, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? 'This field'} is required';
    }
    return null;
  }

  /// Validates email format.
  static String? email(String? value) {
    if (value == null || value.isEmpty) return null;

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  /// Validates password strength.
  static String? password(
    String? value, {
    int minLength = 8,
    bool requireUppercase = true,
    bool requireLowercase = true,
    bool requireNumbers = true,
    bool requireSpecialChars = false,
  }) {
    if (value == null || value.isEmpty) return null;

    if (value.length < minLength) {
      return 'Password must be at least $minLength characters long';
    }

    if (requireUppercase && !value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter';
    }

    if (requireLowercase && !value.contains(RegExp(r'[a-z]'))) {
      return 'Password must contain at least one lowercase letter';
    }

    if (requireNumbers && !value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number';
    }

    if (requireSpecialChars &&
        !value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Password must contain at least one special character';
    }

    return null;
  }

  /// Validates phone number format.
  static String? phone(String? value) {
    if (value == null || value.isEmpty) return null;

    final phoneRegex = RegExp(r'^\+?[\d\s\-\(\)]+$');

    if (!phoneRegex.hasMatch(value) ||
        value.replaceAll(RegExp(r'[\s\-\(\)]'), '').length < 10) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  /// Validates minimum length.
  static String? minLength(String? value, int minLength, [String? fieldName]) {
    if (value == null || value.isEmpty) return null;

    if (value.length < minLength) {
      return '${fieldName ?? 'This field'} must be at least $minLength characters long';
    }
    return null;
  }

  /// Validates maximum length.
  static String? maxLength(String? value, int maxLength, [String? fieldName]) {
    if (value == null || value.isEmpty) return null;

    if (value.length > maxLength) {
      return '${fieldName ?? 'This field'} must be no more than $maxLength characters long';
    }
    return null;
  }

  /// Validates that two fields match (e.g., password confirmation).
  static String? confirmPassword(String? value, String? originalPassword) {
    if (value == null || value.isEmpty) return null;

    if (value != originalPassword) {
      return 'Passwords do not match';
    }
    return null;
  }

  /// Combines multiple validators.
  static String? Function(String?) combine(
      List<String? Function(String?)> validators) {
    return (String? value) {
      for (final validator in validators) {
        final result = validator(value);
        if (result != null) return result;
      }
      return null;
    };
  }
}
