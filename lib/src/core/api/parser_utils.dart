/// Comprehensive parser utilities for safe API response parsing
///
/// This utility class provides safe parsing methods for JSON responses
/// with default values and null safety to prevent runtime errors.
///
/// Usage:
/// ```dart
/// import 'package:mobile/src/core/api/parser_utils.dart';
///
/// // Parse basic types safely
/// final name = ParserUtils.parseString(json['name'], defaultValue: 'Unknown');
/// final age = ParserUtils.parseInt(json['age'], defaultValue: 0);
/// final isActive = ParserUtils.parseBool(json['is_active'], defaultValue: false);
///
/// // Parse objects and lists
/// final user = ParserUtils.parseObject<User>(
///   json['user'],
///   fromJson: User.fromJson,
///   defaultValue: User.empty(),
/// );
///
/// final users = ParserUtils.parseList<User>(
///   json['users'],
///   fromJson: User.fromJson,
///   defaultValue: [],
/// );
///
/// // Parse with validation
/// final email = ParserUtils.parseStringWithValidation(
///   json['email'],
///   validator: (value) => value.contains('@') ? value : null,
///   defaultValue: '',
/// );
/// ```
class ParserUtils {
  // Prevent instantiation
  ParserUtils._();

  /// Parse a string value safely with optional default
  ///
  /// Returns the parsed string or [defaultValue] if parsing fails
  static String parseString(
    dynamic value, {
    String defaultValue = '',
  }) {
    if (value == null) return defaultValue;

    try {
      if (value is String) {
        return value;
      } else {
        return value.toString();
      }
    } catch (e) {
      return defaultValue;
    }
  }

  /// Parse a string value with validation
  ///
  /// Applies [validator] function and returns [defaultValue] if validation fails
  static String parseStringWithValidation(
    dynamic value, {
    required String? Function(String) validator,
    String defaultValue = '',
  }) {
    final parsedString = parseString(value, defaultValue: defaultValue);
    final validatedResult = validator(parsedString);
    return validatedResult ?? defaultValue;
  }

  /// Parse a non-empty string or return default
  ///
  /// Returns [defaultValue] if the string is null, empty, or only whitespace
  static String parseNonEmptyString(
    dynamic value, {
    String defaultValue = '',
  }) {
    final parsed = parseString(value, defaultValue: defaultValue);
    return parsed.trim().isEmpty ? defaultValue : parsed;
  }

  /// Parse an integer value safely with optional default
  ///
  /// Returns the parsed integer or [defaultValue] if parsing fails
  static int parseInt(
    dynamic value, {
    int defaultValue = 0,
  }) {
    if (value == null) return defaultValue;

    try {
      if (value is int) {
        return value;
      } else if (value is double) {
        return value.toInt();
      } else if (value is num) {
        return value.toInt();
      } else if (value is String) {
        return int.parse(value);
      } else {
        return int.parse(value.toString());
      }
    } catch (e) {
      return defaultValue;
    }
  }

  /// Parse an integer with range validation
  ///
  /// Returns the parsed integer if it's within [min] and [max] range,
  /// otherwise returns [defaultValue]
  static int parseIntInRange(
    dynamic value, {
    required int min,
    required int max,
    int defaultValue = 0,
  }) {
    final parsed = parseInt(value, defaultValue: defaultValue);
    if (parsed >= min && parsed <= max) {
      return parsed;
    }
    return defaultValue;
  }

  /// Parse a double value safely with optional default
  ///
  /// Returns the parsed double or [defaultValue] if parsing fails
  static double parseDouble(
    dynamic value, {
    double defaultValue = 0.0,
  }) {
    if (value == null) return defaultValue;

    try {
      if (value is double) {
        return value;
      } else if (value is int) {
        return value.toDouble();
      } else if (value is num) {
        return value.toDouble();
      } else if (value is String) {
        return double.parse(value);
      } else {
        return double.parse(value.toString());
      }
    } catch (e) {
      return defaultValue;
    }
  }

  /// Parse a double with range validation
  ///
  /// Returns the parsed double if it's within [min] and [max] range,
  /// otherwise returns [defaultValue]
  static double parseDoubleInRange(
    dynamic value, {
    required double min,
    required double max,
    double defaultValue = 0.0,
  }) {
    final parsed = parseDouble(value, defaultValue: defaultValue);
    if (parsed >= min && parsed <= max) {
      return parsed;
    }
    return defaultValue;
  }

  /// Parse a boolean value safely with optional default
  ///
  /// Returns the parsed boolean or [defaultValue] if parsing fails
  /// Supports various truthy/falsy representations
  static bool parseBool(
    dynamic value, {
    bool defaultValue = false,
  }) {
    if (value == null) return defaultValue;

    try {
      if (value is bool) {
        return value;
      } else if (value is int) {
        return value != 0;
      } else if (value is String) {
        final lowerValue = value.toLowerCase().trim();
        return lowerValue == 'true' ||
            lowerValue == '1' ||
            lowerValue == 'yes' ||
            lowerValue == 'on';
      } else {
        return value.toString().toLowerCase() == 'true';
      }
    } catch (e) {
      return defaultValue;
    }
  }

  /// Parse a DateTime value safely with optional default
  ///
  /// Returns the parsed DateTime or [defaultValue] if parsing fails
  /// Supports ISO 8601 strings and milliseconds since epoch
  static DateTime parseDateTime(
    dynamic value, {
    DateTime? defaultValue,
  }) {
    final fallback = defaultValue ?? DateTime.now();

    if (value == null) return fallback;

    try {
      if (value is DateTime) {
        return value;
      } else if (value is String) {
        return DateTime.parse(value);
      } else if (value is int) {
        return DateTime.fromMillisecondsSinceEpoch(value);
      } else if (value is double) {
        return DateTime.fromMillisecondsSinceEpoch(value.toInt());
      } else {
        return DateTime.parse(value.toString());
      }
    } catch (e) {
      return fallback;
    }
  }

  /// Parse a DateTime with validation
  ///
  /// Returns null if the parsed date doesn't meet the validation criteria
  static DateTime? parseDateTimeWithValidation(
    dynamic value, {
    DateTime? earliestAllowed,
    DateTime? latestAllowed,
  }) {
    try {
      final parsed = parseDateTime(value);

      if (earliestAllowed != null && parsed.isBefore(earliestAllowed)) {
        return null;
      }

      if (latestAllowed != null && parsed.isAfter(latestAllowed)) {
        return null;
      }

      return parsed;
    } catch (e) {
      return null;
    }
  }

  /// Parse a list safely with optional default
  ///
  /// Returns the parsed list or [defaultValue] if parsing fails
  static List<T> parseList<T>(
    dynamic value, {
    required T Function(Map<String, dynamic>) fromJson,
    List<T> defaultValue = const [],
  }) {
    if (value == null) return defaultValue;

    try {
      if (value is List) {
        return value.where((item) => item != null).map((item) {
          if (item is Map<String, dynamic>) {
            return fromJson(item);
          } else if (item is Map) {
            // Convert Map<dynamic, dynamic> to Map<String, dynamic>
            final convertedMap = Map<String, dynamic>.from(item);
            return fromJson(convertedMap);
          } else {
            throw FormatException('Expected Map but got ${item.runtimeType}');
          }
        }).toList();
      } else {
        return defaultValue;
      }
    } catch (e) {
      return defaultValue;
    }
  }

  /// Parse a list of primitive types
  ///
  /// Returns a list of parsed primitive values
  static List<T> parsePrimitiveList<T>(
    dynamic value, {
    required T Function(dynamic) parser,
    List<T> defaultValue = const [],
  }) {
    if (value == null) return defaultValue;

    try {
      if (value is List) {
        return value
            .where((item) => item != null)
            .map((item) => parser(item))
            .toList();
      } else {
        return defaultValue;
      }
    } catch (e) {
      return defaultValue;
    }
  }

  /// Parse a list of strings
  static List<String> parseStringList(
    dynamic value, {
    List<String> defaultValue = const [],
    String itemDefaultValue = '',
  }) {
    return parsePrimitiveList<String>(
      value,
      parser: (item) => parseString(item, defaultValue: itemDefaultValue),
      defaultValue: defaultValue,
    );
  }

  /// Parse a list of integers
  static List<int> parseIntList(
    dynamic value, {
    List<int> defaultValue = const [],
    int itemDefaultValue = 0,
  }) {
    return parsePrimitiveList<int>(
      value,
      parser: (item) => parseInt(item, defaultValue: itemDefaultValue),
      defaultValue: defaultValue,
    );
  }

  /// Parse an object safely with optional default
  ///
  /// Returns the parsed object or [defaultValue] if parsing fails
  static T parseObject<T>(
    dynamic value, {
    required T Function(Map<String, dynamic>) fromJson,
    required T defaultValue,
  }) {
    if (value == null) return defaultValue;

    try {
      if (value is Map<String, dynamic>) {
        return fromJson(value);
      } else if (value is Map) {
        // Convert Map<dynamic, dynamic> to Map<String, dynamic>
        final convertedMap = Map<String, dynamic>.from(value);
        return fromJson(convertedMap);
      } else {
        return defaultValue;
      }
    } catch (e) {
      return defaultValue;
    }
  }

  /// Parse an optional object (returns null if parsing fails)
  ///
  /// Returns the parsed object or null if parsing fails
  static T? parseOptionalObject<T>(
    dynamic value, {
    required T Function(Map<String, dynamic>) fromJson,
  }) {
    if (value == null) return null;

    try {
      if (value is Map<String, dynamic>) {
        return fromJson(value);
      } else if (value is Map) {
        // Convert Map<dynamic, dynamic> to Map<String, dynamic>
        final convertedMap = Map<String, dynamic>.from(value);
        return fromJson(convertedMap);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  /// Parse a Map<String, dynamic> safely
  ///
  /// Returns the parsed map or [defaultValue] if parsing fails
  static Map<String, dynamic> parseMap(
    dynamic value, {
    Map<String, dynamic> defaultValue = const {},
  }) {
    if (value == null) return defaultValue;

    try {
      if (value is Map<String, dynamic>) {
        return value;
      } else if (value is Map) {
        return Map<String, dynamic>.from(value);
      } else {
        return defaultValue;
      }
    } catch (e) {
      return defaultValue;
    }
  }

  /// Parse a Map with specific value type
  ///
  /// Returns a map with parsed values of type T
  static Map<String, T> parseTypedMap<T>(
    dynamic value, {
    required T Function(dynamic) valueParser,
    Map<String, T> defaultValue = const {},
  }) {
    if (value == null) return defaultValue;

    try {
      if (value is Map) {
        final result = <String, T>{};
        for (final entry in value.entries) {
          final key = entry.key.toString();
          final parsedValue = valueParser(entry.value);
          result[key] = parsedValue;
        }
        return result;
      } else {
        return defaultValue;
      }
    } catch (e) {
      return defaultValue;
    }
  }

  /// Parse an enum value safely
  ///
  /// Returns the parsed enum value or [defaultValue] if parsing fails
  static T parseEnum<T extends Enum>(
    dynamic value, {
    required List<T> enumValues,
    required T defaultValue,
  }) {
    if (value == null) return defaultValue;

    try {
      if (value is T) {
        return value;
      }

      final stringValue = parseString(value).toLowerCase();

      for (final enumValue in enumValues) {
        if (enumValue.name.toLowerCase() == stringValue ||
            enumValue.toString().split('.').last.toLowerCase() == stringValue) {
          return enumValue;
        }
      }

      return defaultValue;
    } catch (e) {
      return defaultValue;
    }
  }

  /// Parse a URI/URL safely
  ///
  /// Returns the parsed URI or null if parsing fails
  static Uri? parseUri(dynamic value) {
    if (value == null) return null;

    try {
      final uriString = parseString(value);
      if (uriString.isEmpty) return null;

      return Uri.parse(uriString);
    } catch (e) {
      return null;
    }
  }

  /// Parse a Duration from milliseconds
  ///
  /// Returns the parsed Duration or [defaultValue] if parsing fails
  static Duration parseDuration(
    dynamic value, {
    Duration defaultValue = Duration.zero,
  }) {
    if (value == null) return defaultValue;

    try {
      final milliseconds = parseInt(value, defaultValue: 0);
      return Duration(milliseconds: milliseconds);
    } catch (e) {
      return defaultValue;
    }
  }

  /// Parse a Color from hex string or integer
  ///
  /// Returns the parsed color value or [defaultValue] if parsing fails
  static int parseColor(
    dynamic value, {
    int defaultValue = 0xFF000000, // Black
  }) {
    if (value == null) return defaultValue;

    try {
      if (value is int) {
        return value;
      } else if (value is String) {
        String colorString = value.trim();

        // Remove # if present
        if (colorString.startsWith('#')) {
          colorString = colorString.substring(1);
        }

        // Add alpha channel if not present
        if (colorString.length == 6) {
          colorString = 'FF$colorString';
        }

        return int.parse(colorString, radix: 16);
      } else {
        return parseInt(value, defaultValue: defaultValue);
      }
    } catch (e) {
      return defaultValue;
    }
  }

  /// Batch parse multiple fields from a JSON object
  ///
  /// Returns a map of field names to parsed values
  static Map<String, dynamic> batchParse(
    Map<String, dynamic> json,
    Map<String, dynamic Function(dynamic)> parsers,
  ) {
    final result = <String, dynamic>{};

    for (final entry in parsers.entries) {
      final fieldName = entry.key;
      final parser = entry.value;
      result[fieldName] = parser(json[fieldName]);
    }

    return result;
  }

  /// Validate and parse a nested object path
  ///
  /// Safely navigates through nested JSON structure
  /// Example: parseNestedPath(json, ['user', 'profile', 'name'])
  static dynamic parseNestedPath(
    Map<String, dynamic> json,
    List<String> path, {
    dynamic defaultValue,
  }) {
    dynamic current = json;

    try {
      for (final segment in path) {
        if (current is Map<String, dynamic>) {
          current = current[segment];
        } else {
          return defaultValue;
        }
      }
      return current ?? defaultValue;
    } catch (e) {
      return defaultValue;
    }
  }

  /// Parse with multiple fallback values
  ///
  /// Tries to parse from multiple possible field names
  static T parseWithFallbacks<T>(
    Map<String, dynamic> json,
    List<String> fieldNames, {
    required T Function(dynamic) parser,
    required T defaultValue,
  }) {
    for (final fieldName in fieldNames) {
      if (json.containsKey(fieldName) && json[fieldName] != null) {
        try {
          return parser(json[fieldName]);
        } catch (e) {
          continue;
        }
      }
    }
    return defaultValue;
  }

  /// Check if a value can be safely parsed to a specific type
  ///
  /// Returns true if parsing would succeed, false otherwise
  static bool canParse<T>(
    dynamic value,
    T Function(dynamic) parser,
  ) {
    try {
      parser(value);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Get parsing statistics for debugging
  ///
  /// Returns information about parsing success/failure rates
  static Map<String, dynamic> getParsingStats(
    Map<String, dynamic> json,
    Map<String, dynamic Function(dynamic)> parsers,
  ) {
    int successful = 0;
    int failed = 0;
    final failures = <String>[];

    for (final entry in parsers.entries) {
      final fieldName = entry.key;
      final parser = entry.value;

      try {
        parser(json[fieldName]);
        successful++;
      } catch (e) {
        failed++;
        failures.add(fieldName);
      }
    }

    return {
      'total_fields': parsers.length,
      'successful': successful,
      'failed': failed,
      'success_rate': successful / parsers.length,
      'failed_fields': failures,
    };
  }
}
