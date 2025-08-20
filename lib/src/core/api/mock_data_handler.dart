import 'package:dio/dio.dart';
import 'package:mobile/src/core/api/models/base_response.dart';
import 'package:mobile/src/core/api/mock_data_service.dart';
import 'package:mobile/src/core/constants/mock_data_config.dart';

/// Helper class for handling mock data in API calls
///
/// This class provides utility methods for determining when to use mock data
/// and for loading and formatting mock responses.
class MockDataHandler {
  /// Checks if mock data should be used for a given endpoint
  ///
  /// This method returns true if:
  /// 1. Mock data usage is enabled globally
  /// 2. A mock data file exists for the endpoint
  static bool shouldUseMockData(String endpoint) {
    if (!MockDataConfig.isUseMockData) {
      return false;
    }

    final mockFilePath = MockDataConfig.getMockDataPath(endpoint);
    return mockFilePath != null;
  }

  /// Handles a request with mock data
  ///
  /// This method loads the appropriate mock data for the endpoint and
  /// converts it to the expected response type.
  ///
  /// Parameters:
  /// - [endpoint]: The API endpoint path
  /// - [fromJson]: Function to convert JSON data to the expected response type
  ///
  /// Returns:
  /// - A `Future<BaseResponse<T>>` with the mock data
  static Future<BaseResponse<T>> handleMockRequest<T>(
    String endpoint,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    try {
      // Load mock data for the endpoint
      final mockData = await MockDataService.loadMockData(endpoint);

      // Check if mock data was loaded successfully
      if (mockData.isEmpty) {
        return BaseResponse.error(
          error: ErrorDetails(
            code: 'MOCK_DATA_NOT_FOUND',
            message: 'Mock data not found for endpoint: $endpoint',
            details: {'error': 'No mock data file available for this endpoint'},
          ),
          message: 'Mock data not found',
        );
      }

      // Check if the mock data has a 'data' field
      final responseData = mockData['data'];
      if (responseData == null) {
        // If there's no data field, treat the entire response as the data
        final convertedData = fromJson(mockData);
        return BaseResponse.success(
          data: convertedData,
          message: 'Mock data loaded successfully',
          timestamp: DateTime.now(),
          requestId: 'mock-${DateTime.now().millisecondsSinceEpoch}',
        );
      } else {
        // If there is a data field, use that for conversion
        final convertedData = fromJson(responseData as Map<String, dynamic>);
        return BaseResponse<T>.fromJson(
          mockData,
          (_) => convertedData,
        );
      }
    } catch (e) {
      return BaseResponse.error(
        error: ErrorDetails(
          code: 'MOCK_DATA_ERROR',
          message: 'Error processing mock data',
          details: {'error': e.toString()},
        ),
        message: 'Mock data processing error',
      );
    }
  }

  /// Creates a simulated mock response object
  ///
  /// This method creates a Dio Response object from mock data for consistent handling.
  static Response<Map<String, dynamic>> createMockResponse(
    Map<String, dynamic> mockData,
    String path,
  ) {
    return Response<Map<String, dynamic>>(
      data: mockData,
      statusCode: 200,
      requestOptions: RequestOptions(path: path),
    );
  }
}
