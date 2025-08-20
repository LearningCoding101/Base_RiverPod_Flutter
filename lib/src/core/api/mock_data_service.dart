import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:mobile/src/core/constants/mock_data_config.dart';

/// Service for loading and parsing mock data from JSON files
///
/// This service handles reading mock data files from the assets and converting
/// them to the appropriate format for use in the application.
class MockDataService {
  /// Load mock data for a specific API endpoint
  ///
  /// This method loads the appropriate mock data file for the given endpoint
  /// and returns the parsed JSON data.
  ///
  /// Parameters:
  /// - [endpoint]: The API endpoint path (e.g., '/user/profile')
  ///
  /// Returns:
  /// - A `Future<Map<String, dynamic>>` containing the parsed JSON data
  /// - If no mock data exists for the endpoint, returns an empty map
  static Future<Map<String, dynamic>> loadMockData(String endpoint) async {
    try {
      // Get the mock data file path for the endpoint
      final mockFilePath = MockDataConfig.getMockDataPath(endpoint);

      // If no mock data exists for this endpoint, return an empty map
      if (mockFilePath == null) {
        print('⚠️ [MockData] No mock data found for endpoint: $endpoint');
        return {};
      }

      // Load the mock data file from assets
      final mockDataString = await rootBundle.loadString(mockFilePath);

      // Parse the JSON data
      final mockData = json.decode(mockDataString) as Map<String, dynamic>;

      print('✅ [MockData] Loaded mock data for endpoint: $endpoint');
      return mockData;
    } catch (e) {
      print('❌ [MockData] Error loading mock data for endpoint: $endpoint');
      print('❌ [MockData] Error: $e');
      return {};
    }
  }
}
