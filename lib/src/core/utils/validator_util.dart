// Standard library imports

/// Utility class for common input validation.
class ValidatorUtil {
  /// Validates if the string is not empty.
  static String? notEmpty(String? value,
      {String message = 'This field cannot be empty'}) {
    if (value == null || value.trim().isEmpty) return message;
    return null;
  }

  /// Validates if the string is a valid email address.
  static String? email(String? value,
      {String message = 'Invalid email address'}) {
    if (value == null || value.trim().isEmpty) return 'Email is required';
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) return message;
    return null;
  }

  /// Validates if the string is a valid phone number (basic check).
  static String? phone(String? value,
      {String message = 'Invalid phone number'}) {
    if (value == null || value.trim().isEmpty)
      return 'Phone number is required';
    final phoneRegex = RegExp(r'^[+]?\d{7,15}$');
    if (!phoneRegex.hasMatch(value.trim())) return message;
    return null;
  }

  /// Validates if the string is a valid password (min 6 chars, at least 1 letter and 1 number).
  static String? password(String? value,
      {String message =
          'Password must be at least 6 characters and contain a letter and a number'}) {
    if (value == null || value.isEmpty) return 'Password is required';
    final passwordRegex = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{6,}$');
    if (!passwordRegex.hasMatch(value)) return message;
    return null;
  }

  /// Validates if two values are equal.
  static String? match(String? value, String? other,
      {String message = 'Values do not match'}) {
    if (value != other) return message;
    return null;
  }
}
