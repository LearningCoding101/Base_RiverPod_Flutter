import 'package:json_annotation/json_annotation.dart';

part 'base_request.g.dart';

/// Base request model for all API requests
///
/// This class provides a common structure for all API requests in the application.
/// It includes standard fields that might be needed across different requests
/// and can be extended by specific request models.
///
/// Usage:
/// ```dart
/// // For a simple request that extends BaseRequest
/// class LoginRequest extends BaseRequest {
///   final String email;
///   final String password;
///
///   LoginRequest({
///     required this.email,
///     required this.password,
///     super.timestamp,
///     super.requestId,
///   });
/// }
///
/// // For using BaseRequest directly
/// final request = BaseRequest(
///   timestamp: DateTime.now(),
///   requestId: 'req_123',
/// );
/// ```
@JsonSerializable()
class BaseRequest {
  /// Unique identifier for this request
  /// Used for tracking and debugging purposes
  @JsonKey(name: 'request_id')
  final String? requestId;

  /// Timestamp when the request was created
  /// Automatically set to current time if not provided
  @JsonKey(name: 'timestamp')
  final DateTime? timestamp;

  /// Client version making the request
  /// Useful for API versioning and compatibility checks
  @JsonKey(name: 'client_version')
  final String? clientVersion;

  /// Platform identifier (iOS, Android, Web)
  /// Helps with platform-specific handling on the server
  @JsonKey(name: 'platform')
  final String? platform;

  /// Additional metadata that can be included with requests
  /// Useful for analytics, debugging, or custom business logic
  @JsonKey(name: 'metadata')
  final Map<String, dynamic>? metadata;

  const BaseRequest({
    this.requestId,
    this.timestamp,
    this.clientVersion,
    this.platform,
    this.metadata,
  });

  /// Creates a BaseRequest instance from a JSON map
  factory BaseRequest.fromJson(Map<String, dynamic> json) =>
      _$BaseRequestFromJson(json);

  /// Converts the BaseRequest instance to a JSON map
  Map<String, dynamic> toJson() => _$BaseRequestToJson(this);

  /// Creates a copy of this BaseRequest with optional new values
  BaseRequest copyWith({
    String? requestId,
    DateTime? timestamp,
    String? clientVersion,
    String? platform,
    Map<String, dynamic>? metadata,
  }) {
    return BaseRequest(
      requestId: requestId ?? this.requestId,
      timestamp: timestamp ?? this.timestamp,
      clientVersion: clientVersion ?? this.clientVersion,
      platform: platform ?? this.platform,
      metadata: metadata ?? this.metadata,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BaseRequest &&
          runtimeType == other.runtimeType &&
          requestId == other.requestId &&
          timestamp == other.timestamp &&
          clientVersion == other.clientVersion &&
          platform == other.platform &&
          metadata == other.metadata;

  @override
  int get hashCode =>
      requestId.hashCode ^
      timestamp.hashCode ^
      clientVersion.hashCode ^
      platform.hashCode ^
      metadata.hashCode;

  @override
  String toString() {
    return 'BaseRequest{'
        'requestId: $requestId, '
        'timestamp: $timestamp, '
        'clientVersion: $clientVersion, '
        'platform: $platform, '
        'metadata: $metadata'
        '}';
  }
}

/// Abstract base class for all request models
///
/// This provides a common interface that all request models should implement.
/// It ensures consistency across different request types and provides
/// type safety for request handling.
abstract class ApiRequest {
  /// Converts the request to a JSON map for API transmission
  Map<String, dynamic> toJson();

  /// Validates the request data before sending
  /// Returns null if valid, or a validation error message if invalid
  String? validate() => null;

  /// Gets the HTTP method for this request
  /// Override in subclasses to specify GET, POST, PUT, DELETE, etc.
  String get httpMethod => 'POST';

  /// Gets the API endpoint path for this request
  /// Override in subclasses to specify the endpoint
  String get endpoint;

  /// Gets additional headers specific to this request
  /// Override in subclasses to add request-specific headers
  Map<String, String> get headers => {};

  /// Gets query parameters for GET requests
  /// Override in subclasses for requests that need query parameters
  Map<String, dynamic> get queryParameters => {};
}
