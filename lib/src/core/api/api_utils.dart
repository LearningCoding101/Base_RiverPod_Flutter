import 'package:dio/dio.dart';
import 'package:mobile/src/core/api/api_client.dart';
import 'package:mobile/src/core/api/models/base_response.dart';

/// Utility class providing convenient methods for common API operations
///
/// This class wraps the ApiClient to provide higher-level methods for
/// common API patterns like authentication, data fetching, and CRUD operations.
///
/// Usage:
/// ```dart
/// final apiUtils = ApiUtils();
///
/// // Simple GET request
/// final users = await apiUtils.fetchList<User>(
///   '/users',
///   fromJson: (json) => User.fromJson(json),
/// );
///
/// // POST with automatic error handling
/// final result = await apiUtils.create<User>(
///   '/users',
///   data: newUser.toJson(),
///   fromJson: (json) => User.fromJson(json),
/// );
/// ```
class ApiUtils {
  final ApiClient _apiClient;

  ApiUtils({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  /// Gets the underlying API client for advanced usage
  ApiClient get client => _apiClient;

  /// Fetches a single item by ID
  Future<BaseResponse<T>> fetchById<T>(
    String endpoint,
    String id, {
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) {
    return _apiClient.get<T>(
      '$endpoint/$id',
      headers: headers,
      fromJson: fromJson,
      cancelToken: cancelToken,
    );
  }

  /// Fetches a list of items
  Future<BaseResponse<List<T>>> fetchList<T>(
    String endpoint, {
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) {
    return _apiClient.get<List<T>>(
      endpoint,
      queryParameters: queryParameters,
      headers: headers,
      fromJson: (json) {
        final data = json['data'] ?? json;
        if (data is List) {
          return data
              .map((item) => fromJson(item as Map<String, dynamic>))
              .toList();
        }
        throw Exception('Expected list but got ${data.runtimeType}');
      },
      cancelToken: cancelToken,
    );
  }

  /// Fetches paginated data
  Future<BaseResponse<PaginatedData<T>>> fetchPaginated<T>(
    String endpoint, {
    required T Function(Map<String, dynamic>) fromJson,
    int page = 1,
    int perPage = 20,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) {
    final params = {
      'page': page.toString(),
      'per_page': perPage.toString(),
      ...?queryParameters,
    };

    return _apiClient.get<PaginatedData<T>>(
      endpoint,
      queryParameters: params,
      headers: headers,
      fromJson: (json) => PaginatedData<T>.fromJson(json, fromJson),
      cancelToken: cancelToken,
    );
  }

  /// Creates a new item
  Future<BaseResponse<T>> create<T>(
    String endpoint, {
    required Map<String, dynamic> data,
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) {
    return _apiClient.post<T>(
      endpoint,
      data: data,
      headers: headers,
      fromJson: fromJson,
      cancelToken: cancelToken,
    );
  }

  /// Updates an existing item
  Future<BaseResponse<T>> update<T>(
    String endpoint,
    String id, {
    required Map<String, dynamic> data,
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) {
    return _apiClient.put<T>(
      '$endpoint/$id',
      data: data,
      headers: headers,
      fromJson: fromJson,
      cancelToken: cancelToken,
    );
  }

  /// Partially updates an existing item
  Future<BaseResponse<T>> partialUpdate<T>(
    String endpoint,
    String id, {
    required Map<String, dynamic> data,
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) {
    return _apiClient.patch<T>(
      '$endpoint/$id',
      data: data,
      headers: headers,
      fromJson: fromJson,
      cancelToken: cancelToken,
    );
  }

  /// Deletes an item by ID
  Future<BaseResponse<Map<String, dynamic>>> delete(
    String endpoint,
    String id, {
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) {
    return _apiClient.delete<Map<String, dynamic>>(
      '$endpoint/$id',
      headers: headers,
      fromJson: (json) => json,
      cancelToken: cancelToken,
    );
  }

  /// Uploads a single file
  Future<BaseResponse<T>> uploadFile<T>(
    String endpoint, {
    required String filePath,
    String fileKey = 'file',
    Map<String, dynamic>? data,
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, String>? headers,
    ProgressCallback? onProgress,
    CancelToken? cancelToken,
  }) {
    return _apiClient.uploadFile<T>(
      endpoint,
      filePath: filePath,
      fileKey: fileKey,
      data: data,
      headers: headers,
      fromJson: fromJson,
      onSendProgress: onProgress,
      cancelToken: cancelToken,
    );
  }

  /// Downloads a file
  Future<BaseResponse<String>> download(
    String url,
    String savePath, {
    Map<String, String>? headers,
    ProgressCallback? onProgress,
    CancelToken? cancelToken,
  }) {
    return _apiClient.downloadFile(
      url,
      savePath,
      headers: headers,
      onReceiveProgress: onProgress,
      cancelToken: cancelToken,
    );
  }

  /// Performs a search with query parameters
  Future<BaseResponse<List<T>>> search<T>(
    String endpoint, {
    required String query,
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, dynamic>? additionalParams,
    Map<String, String>? headers,
    CancelToken? cancelToken,
  }) {
    final params = {
      'q': query,
      ...?additionalParams,
    };

    return fetchList<T>(
      endpoint,
      fromJson: fromJson,
      queryParameters: params,
      headers: headers,
      cancelToken: cancelToken,
    );
  }

  /// Performs authentication login
  Future<BaseResponse<T>> login<T>(
    String email,
    String password, {
    required T Function(Map<String, dynamic>) fromJson,
    String endpoint = '/auth/login',
    Map<String, dynamic>? additionalData,
    CancelToken? cancelToken,
  }) {
    final data = {
      'email': email,
      'password': password,
      ...?additionalData,
    };

    return _apiClient.post<T>(
      endpoint,
      data: data,
      fromJson: fromJson,
      cancelToken: cancelToken,
    );
  }

  /// Performs logout
  Future<BaseResponse<Map<String, dynamic>>> logout({
    String endpoint = '/auth/logout',
    CancelToken? cancelToken,
  }) {
    return _apiClient.post<Map<String, dynamic>>(
      endpoint,
      fromJson: (json) => json,
      cancelToken: cancelToken,
    );
  }

  /// Refreshes authentication token
  Future<BaseResponse<T>> refreshToken<T>(
    String refreshToken, {
    required T Function(Map<String, dynamic>) fromJson,
    String endpoint = '/auth/refresh',
    CancelToken? cancelToken,
  }) {
    return _apiClient.post<T>(
      endpoint,
      data: {'refresh_token': refreshToken},
      fromJson: fromJson,
      cancelToken: cancelToken,
    );
  }

  /// Sets the authentication token for all future requests
  void setAuthToken(String token) {
    _apiClient.setAuthToken(token);
  }

  /// Removes the authentication token
  void removeAuthToken() {
    _apiClient.removeAuthToken();
  }

  /// Updates the base URL
  void updateBaseUrl(String newBaseUrl) {
    _apiClient.updateBaseUrl(newBaseUrl);
  }

  /// Executes multiple API calls concurrently
  Future<List<BaseResponse<T>>> executeParallel<T>(
    List<Future<BaseResponse<T>>> futures,
  ) async {
    return Future.wait(futures);
  }

  /// Executes API calls in sequence with optional delay
  Future<List<BaseResponse<T>>> executeSequential<T>(
    List<Future<BaseResponse<T>> Function()> futureFactories, {
    Duration delay = Duration.zero,
  }) async {
    final results = <BaseResponse<T>>[];

    for (final factory in futureFactories) {
      final result = await factory();
      results.add(result);

      if (delay > Duration.zero) {
        await Future<void>.delayed(delay);
      }
    }

    return results;
  }

  /// Creates a cancel token for request cancellation
  CancelToken createCancelToken() {
    return CancelToken();
  }

  /// Cancels all pending requests
  void cancelAllRequests() {
    // Note: This would require keeping track of all active cancel tokens
    // For now, individual requests should manage their own cancellation
  }
}

/// Model for paginated data responses
class PaginatedData<T> {
  final List<T> items;
  final PaginationInfo pagination;
  final Map<String, dynamic>? metadata;

  const PaginatedData({
    required this.items,
    required this.pagination,
    this.metadata,
  });

  factory PaginatedData.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    final data = json['data'] ?? json['items'] ?? <dynamic>[];
    final items = (data as List<dynamic>)
        .map((item) => fromJson(item as Map<String, dynamic>))
        .toList();

    final paginationData =
        json['pagination'] ?? json['meta'] ?? <String, dynamic>{};
    final pagination =
        PaginationInfo.fromJson(paginationData as Map<String, dynamic>);

    return PaginatedData<T>(
      items: items,
      pagination: pagination,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson(Map<String, dynamic> Function(T) toJson) {
    return {
      'data': items.map(toJson).toList(),
      'pagination': pagination.toJson(),
      if (metadata != null) 'metadata': metadata,
    };
  }

  bool get hasMore => pagination.hasNext;
  bool get hasPrevious => pagination.hasPrevious;
  int get totalItems => pagination.totalItems;
  int get currentPage => pagination.currentPage;
  int get totalPages => pagination.totalPages;

  @override
  String toString() {
    return 'PaginatedData{items: ${items.length}, pagination: $pagination}';
  }
}
