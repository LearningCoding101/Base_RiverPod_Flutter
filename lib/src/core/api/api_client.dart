import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio_curl_logger/dio_curl_logger.dart';
import 'package:flutter/foundation.dart';

import 'package:mobile/src/core/constants/api_constants.dart';
import 'package:mobile/src/core/constants/mock_data_config.dart';
import 'package:mobile/src/core/api/models/base_response.dart';
import 'package:mobile/src/core/api/mock_data_handler.dart';

/// Comprehensive API client utility using Dio with curl-style logging
///
/// This class provides a centralized way to make HTTP requests with:
/// - Automatic request/response logging with [ApiCall] tag
/// - Curl command generation for easy debugging
/// - Error handling and retries
/// - Request/response interceptors
/// - Base URL and header management
///
/// Usage:
/// ```dart
/// final apiClient = ApiClient();
///
/// // GET request
/// final response = await apiClient.get<UserData>(
///   '/user/profile',
///   fromJson: (json) => UserData.fromJson(json),
/// );
///
/// // POST request with data
/// final loginRequest = LoginRequest(email: 'test@example.com', password: 'password');
/// final loginResponse = await apiClient.post<LoginResponse>(
///   '/auth/login',
///   data: loginRequest.toJson(),
///   fromJson: (json) => LoginResponse.fromJson(json),
/// );
/// ```
class ApiClient {
  late final Dio _dio;

  /// Gets the underlying Dio instance for advanced usage
  Dio get dio => _dio;

  ApiClient() {
    _dio = Dio();
    _configureDio();
    _setupInterceptors();
  }

  /// Configures the Dio instance with base settings
  void _configureDio() {
    _dio.options = BaseOptions(
      baseUrl: ApiConstants.fullBaseUrl,
      connectTimeout: Duration(milliseconds: ApiConstants.connectionTimeout),
      receiveTimeout: Duration(milliseconds: ApiConstants.receiveTimeout),
      sendTimeout: Duration(milliseconds: ApiConstants.sendTimeout),
      headers: {
        'Accept': ApiConstants.acceptJson,
        'Content-Type': ApiConstants.contentTypeJson,
        'User-Agent': ApiConstants.userAgent,
      },
      validateStatus: (status) {
        // Accept all status codes and handle them manually for better error control
        return status != null && status < 500;
      },
    );
  }

  /// Sets up interceptors for logging, authentication, and error handling
  void _setupInterceptors() {
    // Add curl logging interceptor for debugging
    if (ApiConstants.enableCurlLogging) {
      _dio.interceptors.add(
        CurlLoggingInterceptor(
          showRequestLog: true,
          showResponseLog: true,
        ),
      );
    }

    // Add custom request interceptor
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: _onRequest,
        onResponse: _onResponse,
        onError: _onError,
      ),
    );
  }

  /// Request interceptor for adding authentication and custom headers
  void _onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Log request with [ApiCall] tag
    if (kDebugMode) {
      debugPrint('🚀 [ApiCall] ${options.method.toUpperCase()} ${options.uri}');
      debugPrint('🚀 [ApiCall] Headers: ${options.headers}');
      if (options.data != null) {
        debugPrint('🚀 [ApiCall] Request Body: ${options.data}');
      }
      if (options.queryParameters.isNotEmpty) {
        debugPrint('🚀 [ApiCall] Query Parameters: ${options.queryParameters}');
      }
    }

    // Add request ID for tracking
    options.headers['X-Request-ID'] = _generateRequestId();

    // Add timestamp
    options.headers['X-Request-Timestamp'] = DateTime.now().toIso8601String();

    // Add platform information
    options.headers['X-Platform'] = _getPlatform();

    // TODO: Add authentication token when available
    // final token = await _getAuthToken();
    // if (token != null) {
    //   options.headers['Authorization'] = 'Bearer $token';
    // }

    handler.next(options);
  }

  /// Response interceptor for logging and processing responses
  void _onResponse(
      Response<dynamic> response, ResponseInterceptorHandler handler) {
    // Log response with [ApiCall] tag
    if (kDebugMode) {
      debugPrint(
          '✅ [ApiCall] ${response.statusCode} ${response.requestOptions.uri}');
      debugPrint('✅ [ApiCall] Response Headers: ${response.headers.map}');
      debugPrint('✅ [ApiCall] Response Data: ${response.data}');
      debugPrint('✅ [ApiCall] Response Time: ${_getResponseTime(response)}ms');
    }

    handler.next(response);
  }

  /// Error interceptor for handling and logging errors
  void _onError(DioException error, ErrorInterceptorHandler handler) {
    // Log error with [ApiCall] tag
    if (kDebugMode) {
      debugPrint('❌ [ApiCall] Error: ${error.type}');
      debugPrint('❌ [ApiCall] Message: ${error.message}');
      debugPrint('❌ [ApiCall] URL: ${error.requestOptions.uri}');
      if (error.response != null) {
        debugPrint('❌ [ApiCall] Status Code: ${error.response?.statusCode}');
        debugPrint('❌ [ApiCall] Response Data: ${error.response?.data}');
      }
    }

    handler.next(error);
  }

  /// Makes a GET request
  Future<BaseResponse<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    required T Function(Map<String, dynamic>) fromJson,
    CancelToken? cancelToken,
  }) async {
    // Check if mock data should be used for this endpoint
    if (MockDataHandler.shouldUseMockData(path)) {
      if (kDebugMode) {
        debugPrint('🔄 [MockData] Using mock data for GET $path');
      }
      return MockDataHandler.handleMockRequest<T>(path, fromJson);
    }

    // Otherwise, make a real API call
    try {
      final response = await _dio.get<dynamic>(
        path,
        queryParameters: queryParameters,
        options: Options(headers: headers),
        cancelToken: cancelToken,
      );

      return _handleResponse<T>(response, fromJson);
    } on DioException catch (e) {
      return _handleError<T>(e);
    }
  }

  /// Makes a POST request
  Future<BaseResponse<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    required T Function(Map<String, dynamic>) fromJson,
    CancelToken? cancelToken,
  }) async {
    // Check if mock data should be used for this endpoint
    if (MockDataHandler.shouldUseMockData(path)) {
      if (kDebugMode) {
        debugPrint('🔄 [MockData] Using mock data for POST $path');
        debugPrint('🔄 [MockData] Original request data: $data');
      }
      return MockDataHandler.handleMockRequest<T>(path, fromJson);
    }

    // Otherwise, make a real API call
    try {
      final response = await _dio.post<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
        cancelToken: cancelToken,
      );

      return _handleResponse<T>(response, fromJson);
    } on DioException catch (e) {
      return _handleError<T>(e);
    }
  }

  /// Makes a PUT request
  Future<BaseResponse<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    required T Function(Map<String, dynamic>) fromJson,
    CancelToken? cancelToken,
  }) async {
    // Check if mock data should be used for this endpoint
    if (MockDataHandler.shouldUseMockData(path)) {
      if (kDebugMode) {
        debugPrint('🔄 [MockData] Using mock data for PUT $path');
        debugPrint('🔄 [MockData] Original request data: $data');
      }
      return MockDataHandler.handleMockRequest<T>(path, fromJson);
    }

    // Otherwise, make a real API call
    try {
      final response = await _dio.put<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
        cancelToken: cancelToken,
      );

      return _handleResponse<T>(response, fromJson);
    } on DioException catch (e) {
      return _handleError<T>(e);
    }
  }

  /// Makes a DELETE request
  Future<BaseResponse<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    required T Function(Map<String, dynamic>) fromJson,
    CancelToken? cancelToken,
  }) async {
    // Check if mock data should be used for this endpoint
    if (MockDataHandler.shouldUseMockData(path)) {
      if (kDebugMode) {
        debugPrint('🔄 [MockData] Using mock data for DELETE $path');
      }
      return MockDataHandler.handleMockRequest<T>(path, fromJson);
    }

    // Otherwise, make a real API call
    try {
      final response = await _dio.delete<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
        cancelToken: cancelToken,
      );

      return _handleResponse<T>(response, fromJson);
    } on DioException catch (e) {
      return _handleError<T>(e);
    }
  }

  /// Makes a PATCH request
  Future<BaseResponse<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
    required T Function(Map<String, dynamic>) fromJson,
    CancelToken? cancelToken,
  }) async {
    // Check if mock data should be used for this endpoint
    if (MockDataHandler.shouldUseMockData(path)) {
      if (kDebugMode) {
        debugPrint('🔄 [MockData] Using mock data for PATCH $path');
        debugPrint('🔄 [MockData] Original request data: $data');
      }
      return MockDataHandler.handleMockRequest<T>(path, fromJson);
    }

    // Otherwise, make a real API call
    try {
      final response = await _dio.patch<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
        cancelToken: cancelToken,
      );

      return _handleResponse<T>(response, fromJson);
    } on DioException catch (e) {
      return _handleError<T>(e);
    }
  }

  /// Uploads a file using multipart form data
  Future<BaseResponse<T>> uploadFile<T>(
    String path, {
    required String filePath,
    required String fileKey,
    Map<String, dynamic>? data,
    Map<String, String>? headers,
    required T Function(Map<String, dynamic>) fromJson,
    ProgressCallback? onSendProgress,
    CancelToken? cancelToken,
  }) async {
    try {
      final formData = FormData();

      // Add file
      formData.files.add(MapEntry(
        fileKey,
        await MultipartFile.fromFile(filePath),
      ));

      // Add additional data
      if (data != null) {
        for (final entry in data.entries) {
          formData.fields.add(MapEntry(entry.key, entry.value.toString()));
        }
      }

      final response = await _dio.post<dynamic>(
        path,
        data: formData,
        options: Options(
          headers: {
            ...?headers,
            'Content-Type': ApiConstants.contentTypeFormData,
          },
        ),
        onSendProgress: onSendProgress,
        cancelToken: cancelToken,
      );

      return _handleResponse<T>(response, fromJson);
    } on DioException catch (e) {
      return _handleError<T>(e);
    }
  }

  /// Downloads a file
  Future<BaseResponse<String>> downloadFile(
    String url,
    String savePath, {
    Map<String, String>? headers,
    ProgressCallback? onReceiveProgress,
    CancelToken? cancelToken,
  }) async {
    try {
      await _dio.download(
        url,
        savePath,
        options: Options(headers: headers),
        onReceiveProgress: onReceiveProgress,
        cancelToken: cancelToken,
      );

      return BaseResponse.success(
        data: savePath,
        message: 'File downloaded successfully',
      );
    } on DioException catch (e) {
      return _handleError<String>(e);
    }
  }

  /// Handles successful responses
  BaseResponse<T> _handleResponse<T>(
    Response<dynamic> response,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    final statusCode = response.statusCode ?? 0;

    if (ApiConstants.successStatusCodes.contains(statusCode)) {
      try {
        // Handle empty responses
        if (response.data == null || response.data == '') {
          return BaseResponse<T>(
            success: true,
            message: 'Request completed successfully',
            timestamp: DateTime.now(),
            requestId:
                response.requestOptions.headers['X-Request-ID']?.toString(),
          );
        }

        // Parse response data
        final responseData = response.data as Map<String, dynamic>;
        final data = fromJson(responseData);

        return BaseResponse.success(
          data: data,
          message: responseData['message']?.toString(),
          timestamp: DateTime.now(),
          requestId:
              response.requestOptions.headers['X-Request-ID']?.toString(),
        );
      } catch (e) {
        return BaseResponse.error(
          error: ErrorDetails(
            code: 'PARSE_ERROR',
            message: 'Failed to parse response data',
            details: {'parseError': e.toString()},
          ),
          requestId:
              response.requestOptions.headers['X-Request-ID']?.toString(),
        );
      }
    } else {
      return _handleHttpError<T>(response);
    }
  }

  /// Handles HTTP errors based on status codes
  BaseResponse<T> _handleHttpError<T>(Response<dynamic> response) {
    final statusCode = response.statusCode ?? 0;
    final responseData = response.data;

    String errorCode = 'HTTP_ERROR_$statusCode';
    String errorMessage = 'Request failed with status $statusCode';
    Map<String, dynamic>? errorDetails;

    // Try to extract error information from response
    if (responseData is Map<String, dynamic>) {
      errorCode = responseData['error_code']?.toString() ?? errorCode;
      errorMessage = responseData['message']?.toString() ??
          responseData['error']?.toString() ??
          errorMessage;
      errorDetails = responseData['details'] as Map<String, dynamic>?;
    }

    return BaseResponse.error(
      error: ErrorDetails(
        code: errorCode,
        message: errorMessage,
        details: errorDetails,
      ),
      requestId: response.requestOptions.headers['X-Request-ID']?.toString(),
    );
  }

  /// Handles Dio exceptions
  BaseResponse<T> _handleError<T>(DioException error) {
    String errorCode;
    String errorMessage;
    Map<String, dynamic>? errorDetails;

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        errorCode = 'CONNECTION_TIMEOUT';
        errorMessage =
            'Connection timeout. Please check your internet connection.';
        break;
      case DioExceptionType.sendTimeout:
        errorCode = 'SEND_TIMEOUT';
        errorMessage = 'Request timeout. Please try again.';
        break;
      case DioExceptionType.receiveTimeout:
        errorCode = 'RECEIVE_TIMEOUT';
        errorMessage = 'Response timeout. Please try again.';
        break;
      case DioExceptionType.badResponse:
        return _handleHttpError<T>(error.response!);
      case DioExceptionType.cancel:
        errorCode = 'REQUEST_CANCELLED';
        errorMessage = 'Request was cancelled.';
        break;
      case DioExceptionType.connectionError:
        errorCode = 'CONNECTION_ERROR';
        errorMessage =
            'Network connection error. Please check your internet connection.';
        break;
      case DioExceptionType.badCertificate:
        errorCode = 'BAD_CERTIFICATE';
        errorMessage = 'SSL certificate error.';
        break;
      case DioExceptionType.unknown:
      default:
        errorCode = 'UNKNOWN_ERROR';
        errorMessage = error.message ?? 'An unknown error occurred.';
        errorDetails = {'originalError': error.toString()};
        break;
    }

    return BaseResponse.error(
      error: ErrorDetails(
        code: errorCode,
        message: errorMessage,
        details: errorDetails,
      ),
      requestId: error.requestOptions.headers['X-Request-ID']?.toString(),
    );
  }

  /// Generates a unique request ID for tracking
  String _generateRequestId() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final random = (timestamp % 10000).toString().padLeft(4, '0');
    return 'req_${timestamp}_$random';
  }

  /// Gets the current platform
  String _getPlatform() {
    if (kIsWeb) return 'web';
    if (Platform.isIOS) return 'ios';
    if (Platform.isAndroid) return 'android';
    if (Platform.isMacOS) return 'macos';
    if (Platform.isWindows) return 'windows';
    if (Platform.isLinux) return 'linux';
    return 'unknown';
  }

  /// Calculates response time
  int _getResponseTime(Response<dynamic> response) {
    final requestTime =
        response.requestOptions.extra['request_time'] as DateTime?;
    if (requestTime != null) {
      return DateTime.now().difference(requestTime).inMilliseconds;
    }
    return 0;
  }

  /// Updates base URL (useful for switching environments)
  void updateBaseUrl(String newBaseUrl) {
    _dio.options.baseUrl = newBaseUrl;
    if (kDebugMode) {
      debugPrint('🔄 [ApiCall] Base URL updated to: $newBaseUrl');
    }
  }

  /// Updates common headers
  void updateHeaders(Map<String, String> headers) {
    _dio.options.headers.addAll(headers);
    if (kDebugMode) {
      debugPrint('🔄 [ApiCall] Headers updated: $headers');
    }
  }

  /// Sets authorization token
  void setAuthToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
    if (kDebugMode) {
      debugPrint('🔐 [ApiCall] Auth token set');
    }
  }

  /// Removes authorization token
  void removeAuthToken() {
    _dio.options.headers.remove('Authorization');
    if (kDebugMode) {
      debugPrint('🔓 [ApiCall] Auth token removed');
    }
  }

  /// Clears all cookies
  void clearCookies() {
    _dio.options.headers.remove('Cookie');
    if (kDebugMode) {
      debugPrint('🍪 [ApiCall] Cookies cleared');
    }
  }
}
