/// API service exports for easy imports
///
/// This file provides a centralized export point for all API-related classes,
/// making it easy to import API functionality throughout the application.
///
/// Usage:
/// ```dart
/// import 'package:mobile/src/core/api/api_service.dart';
///
/// // All API classes are now available:
/// final client = ApiClient();
/// final utils = ApiUtils();
/// final response = BaseResponse.success(data: userData);
/// ```

// Export core API classes
export 'api_client.dart';
export 'api_utils.dart';
export 'mock_data_handler.dart';

// Export API models
export 'models/base_request.dart';
export 'models/base_response.dart';

// Export mock data configuration
export '../constants/mock_data_config.dart';

// Export Dio types for convenience
export 'package:dio/dio.dart' show CancelToken, ProgressCallback, DioException;
