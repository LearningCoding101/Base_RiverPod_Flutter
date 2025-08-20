// Standard library imports
import 'package:intl/intl.dart';

/// Utility class for date and time formatting and parsing.
class DateTimeUtil {
  /// Formats a [DateTime] to a string with the given [pattern].
  /// Example: pattern = 'yyyy-MM-dd HH:mm:ss'
  static String format(DateTime dateTime,
      {String pattern = 'yyyy-MM-dd HH:mm:ss'}) {
    return DateFormat(pattern).format(dateTime);
  }

  /// Parses a date string to [DateTime] with the given [pattern].
  /// Returns null if parsing fails.
  static DateTime? parse(String dateString,
      {String pattern = 'yyyy-MM-dd HH:mm:ss'}) {
    try {
      return DateFormat(pattern).parse(dateString);
    } catch (_) {
      return null;
    }
  }

  /// Returns a human-readable difference between [from] and [to].
  static String timeAgo(DateTime from, {DateTime? to}) {
    final now = to ?? DateTime.now();
    final diff = now.difference(from);
    if (diff.inSeconds < 60) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
    if (diff.inHours < 24)
      return '${diff.inHours} hour${diff.inHours > 1 ? 's' : ''} ago';
    if (diff.inDays < 7)
      return '${diff.inDays} day${diff.inDays > 1 ? 's' : ''} ago';
    if (diff.inDays < 30)
      return '${(diff.inDays / 7).floor()} week${(diff.inDays / 7).floor() > 1 ? 's' : ''} ago';
    if (diff.inDays < 365)
      return '${(diff.inDays / 30).floor()} month${(diff.inDays / 30).floor() > 1 ? 's' : ''} ago';
    return '${(diff.inDays / 365).floor()} year${(diff.inDays / 365).floor() > 1 ? 's' : ''} ago';
  }

  /// Returns the current date as a string in the given [pattern].
  static String now({String pattern = 'yyyy-MM-dd HH:mm:ss'}) {
    return format(DateTime.now(), pattern: pattern);
  }
}
