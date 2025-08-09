import 'package:json_annotation/json_annotation.dart';

part 'base_response.g.dart';

/// Base response model for all API responses
///
/// This class provides a common structure for all API responses in the application.
/// It includes standard fields like success status, message, error details,
/// and can be extended by specific response models.
///
/// Usage:
/// ```dart
/// // For a successful response with data
/// final response = BaseResponse<UserData>(
///   success: true,
///   message: 'User retrieved successfully',
///   data: userData,
/// );
///
/// // For an error response
/// final errorResponse = BaseResponse<dynamic>(
///   success: false,
///   message: 'User not found',
///   error: ErrorDetails(code: 'USER_NOT_FOUND', details: 'No user with this ID'),
/// );
/// ```
@JsonSerializable(genericArgumentFactories: true)
class BaseResponse<T> {
  /// Indicates whether the request was successful
  @JsonKey(name: 'success')
  final bool success;

  /// Human-readable message describing the result
  @JsonKey(name: 'message')
  final String? message;

  /// The actual response data (generic type T)
  @JsonKey(name: 'data')
  final T? data;

  /// Error details if the request failed
  @JsonKey(name: 'error')
  final ErrorDetails? error;

  /// Timestamp when the response was generated on the server
  @JsonKey(name: 'timestamp')
  final DateTime? timestamp;

  /// Unique identifier linking this response to the original request
  @JsonKey(name: 'request_id')
  final String? requestId;

  /// Pagination information for list responses
  @JsonKey(name: 'pagination')
  final PaginationInfo? pagination;

  /// Additional metadata from the server
  @JsonKey(name: 'metadata')
  final Map<String, dynamic>? metadata;

  const BaseResponse({
    required this.success,
    this.message,
    this.data,
    this.error,
    this.timestamp,
    this.requestId,
    this.pagination,
    this.metadata,
  });

  /// Creates a BaseResponse instance from a JSON map
  factory BaseResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$BaseResponseFromJson(json, fromJsonT);

  /// Converts the BaseResponse instance to a JSON map
  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$BaseResponseToJson(this, toJsonT);

  /// Creates a successful response with data
  factory BaseResponse.success({
    required T data,
    String? message,
    DateTime? timestamp,
    String? requestId,
    PaginationInfo? pagination,
    Map<String, dynamic>? metadata,
  }) {
    return BaseResponse<T>(
      success: true,
      data: data,
      message: message,
      timestamp: timestamp ?? DateTime.now(),
      requestId: requestId,
      pagination: pagination,
      metadata: metadata,
    );
  }

  /// Creates an error response
  factory BaseResponse.error({
    required ErrorDetails error,
    String? message,
    DateTime? timestamp,
    String? requestId,
    Map<String, dynamic>? metadata,
  }) {
    return BaseResponse<T>(
      success: false,
      error: error,
      message: message,
      timestamp: timestamp ?? DateTime.now(),
      requestId: requestId,
      metadata: metadata,
    );
  }

  /// Creates a copy of this BaseResponse with optional new values
  BaseResponse<T> copyWith({
    bool? success,
    String? message,
    T? data,
    ErrorDetails? error,
    DateTime? timestamp,
    String? requestId,
    PaginationInfo? pagination,
    Map<String, dynamic>? metadata,
  }) {
    return BaseResponse<T>(
      success: success ?? this.success,
      message: message ?? this.message,
      data: data ?? this.data,
      error: error ?? this.error,
      timestamp: timestamp ?? this.timestamp,
      requestId: requestId ?? this.requestId,
      pagination: pagination ?? this.pagination,
      metadata: metadata ?? this.metadata,
    );
  }

  /// Returns true if the response indicates success and has data
  bool get hasData => success && data != null;

  /// Returns true if the response indicates an error
  bool get hasError => !success || error != null;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BaseResponse<T> &&
          runtimeType == other.runtimeType &&
          success == other.success &&
          message == other.message &&
          data == other.data &&
          error == other.error &&
          timestamp == other.timestamp &&
          requestId == other.requestId &&
          pagination == other.pagination &&
          metadata == other.metadata;

  @override
  int get hashCode =>
      success.hashCode ^
      message.hashCode ^
      data.hashCode ^
      error.hashCode ^
      timestamp.hashCode ^
      requestId.hashCode ^
      pagination.hashCode ^
      metadata.hashCode;

  @override
  String toString() {
    return 'BaseResponse<$T>{'
        'success: $success, '
        'message: $message, '
        'data: $data, '
        'error: $error, '
        'timestamp: $timestamp, '
        'requestId: $requestId, '
        'pagination: $pagination, '
        'metadata: $metadata'
        '}';
  }
}

/// Error details for API responses
@JsonSerializable()
class ErrorDetails {
  /// Error code for programmatic handling
  @JsonKey(name: 'code')
  final String code;

  /// Human-readable error message
  @JsonKey(name: 'message')
  final String message;

  /// Additional error details or context
  @JsonKey(name: 'details')
  final Map<String, dynamic>? details;

  /// Field-specific validation errors
  @JsonKey(name: 'field_errors')
  final Map<String, List<String>>? fieldErrors;

  const ErrorDetails({
    required this.code,
    required this.message,
    this.details,
    this.fieldErrors,
  });

  /// Creates an ErrorDetails instance from a JSON map
  factory ErrorDetails.fromJson(Map<String, dynamic> json) =>
      _$ErrorDetailsFromJson(json);

  /// Converts the ErrorDetails instance to a JSON map
  Map<String, dynamic> toJson() => _$ErrorDetailsToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ErrorDetails &&
          runtimeType == other.runtimeType &&
          code == other.code &&
          message == other.message &&
          details == other.details &&
          fieldErrors == other.fieldErrors;

  @override
  int get hashCode =>
      code.hashCode ^
      message.hashCode ^
      details.hashCode ^
      fieldErrors.hashCode;

  @override
  String toString() {
    return 'ErrorDetails{'
        'code: $code, '
        'message: $message, '
        'details: $details, '
        'fieldErrors: $fieldErrors'
        '}';
  }
}

/// Pagination information for list responses
@JsonSerializable()
class PaginationInfo {
  /// Current page number (1-based)
  @JsonKey(name: 'current_page')
  final int currentPage;

  /// Number of items per page
  @JsonKey(name: 'per_page')
  final int perPage;

  /// Total number of items
  @JsonKey(name: 'total_items')
  final int totalItems;

  /// Total number of pages
  @JsonKey(name: 'total_pages')
  final int totalPages;

  /// Whether there are more items after the current page
  @JsonKey(name: 'has_next')
  final bool hasNext;

  /// Whether there are items before the current page
  @JsonKey(name: 'has_previous')
  final bool hasPrevious;

  const PaginationInfo({
    required this.currentPage,
    required this.perPage,
    required this.totalItems,
    required this.totalPages,
    required this.hasNext,
    required this.hasPrevious,
  });

  /// Creates a PaginationInfo instance from a JSON map
  factory PaginationInfo.fromJson(Map<String, dynamic> json) =>
      _$PaginationInfoFromJson(json);

  /// Converts the PaginationInfo instance to a JSON map
  Map<String, dynamic> toJson() => _$PaginationInfoToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PaginationInfo &&
          runtimeType == other.runtimeType &&
          currentPage == other.currentPage &&
          perPage == other.perPage &&
          totalItems == other.totalItems &&
          totalPages == other.totalPages &&
          hasNext == other.hasNext &&
          hasPrevious == other.hasPrevious;

  @override
  int get hashCode =>
      currentPage.hashCode ^
      perPage.hashCode ^
      totalItems.hashCode ^
      totalPages.hashCode ^
      hasNext.hashCode ^
      hasPrevious.hashCode;

  @override
  String toString() {
    return 'PaginationInfo{'
        'currentPage: $currentPage, '
        'perPage: $perPage, '
        'totalItems: $totalItems, '
        'totalPages: $totalPages, '
        'hasNext: $hasNext, '
        'hasPrevious: $hasPrevious'
        '}';
  }
}
