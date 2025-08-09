/// API configuration constants for the application
///
/// This file contains all API-related constants including base URLs,
/// endpoints, timeout durations, and other API configuration parameters.
///
/// Usage:
/// ```dart
/// import 'package:mobile/src/core/constants/api_constants.dart';
///
/// // Access API configuration
/// final baseUrl = ApiConstants.baseUrl;
/// final timeout = ApiConstants.connectionTimeout;
/// ```

class ApiConstants {
  // Prevent instantiation
  ApiConstants._();

  /// Base API URL for the application
  ///
  /// Update this to point to your actual API server
  static const String baseUrl = 'https://api.example.com';

  /// API version path
  static const String apiVersion = '/api/v1';

  /// Complete base URL with version
  static String get fullBaseUrl => '$baseUrl$apiVersion';

  // Timeout configurations
  /// Connection timeout in milliseconds
  static const int connectionTimeout = 30000; // 30 seconds

  /// Receive timeout in milliseconds
  static const int receiveTimeout = 30000; // 30 seconds

  /// Send timeout in milliseconds
  static const int sendTimeout = 30000; // 30 seconds

  // Common API endpoints
  /// Authentication endpoints
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String refreshTokenEndpoint = '/auth/refresh';
  static const String logoutEndpoint = '/auth/logout';

  /// User endpoints
  static const String userProfileEndpoint = '/user/profile';
  static const String updateProfileEndpoint = '/user/profile';

  // Content-Type headers
  /// JSON content type
  static const String contentTypeJson = 'application/json';

  /// Form data content type
  static const String contentTypeFormData = 'multipart/form-data';

  /// URL encoded content type
  static const String contentTypeUrlEncoded =
      'application/x-www-form-urlencoded';

  // Common headers
  /// Accept header for JSON responses
  static const String acceptJson = 'application/json';

  /// User agent header
  static const String userAgent = 'FlutterApp/1.0.0';

  // API response constants
  /// Success status codes
  static const List<int> successStatusCodes = [200, 201, 202, 204];

  /// Client error status codes
  static const List<int> clientErrorStatusCodes = [400, 401, 403, 404, 422];

  /// Server error status codes
  static const List<int> serverErrorStatusCodes = [500, 502, 503, 504];

  // Retry configuration
  /// Maximum number of retry attempts
  static const int maxRetryAttempts = 3;

  /// Retry delay in milliseconds
  static const int retryDelay = 1000; // 1 second

  // Cache configuration
  /// Default cache duration in seconds
  static const int defaultCacheDuration = 300; // 5 minutes

  /// Maximum cache size in bytes
  static const int maxCacheSize = 10 * 1024 * 1024; // 10 MB

  // Environment-specific configurations
  /// Development environment identifier
  static const String devEnvironment = 'development';

  /// Staging environment identifier
  static const String stagingEnvironment = 'staging';

  /// Production environment identifier
  static const String productionEnvironment = 'production';

  /// Current environment (update based on your build configuration)
  static const String currentEnvironment = devEnvironment;

  /// Whether to enable debug logging
  static bool get isDebugMode => currentEnvironment != productionEnvironment;

  /// Whether to enable curl logging
  static bool get enableCurlLogging => isDebugMode;
}
