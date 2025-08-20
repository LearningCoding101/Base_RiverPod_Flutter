/// Configuration for API mock data
///
/// This file contains settings related to mock data usage in the app.
/// Toggle the [isUseMockData] flag to control whether the app uses mock data or real API calls.

class MockDataConfig {
  // Prevent instantiation
  MockDataConfig._();

  /// Flag to control whether the app uses mock data or real API calls
  ///
  /// Set to true to use mock data, false to make real API calls
  static bool isUseMockData = false;

  /// Map of API endpoints to their corresponding mock data file paths
  ///
  /// This map associates API endpoints with the appropriate mock data files.
  /// The keys should match the endpoint paths used in API calls.
  static const Map<String, String> mockDataPaths = {
    // Authentication endpoints
    '/auth/login': 'assets/mock_data/login.json',
    '/auth/register': 'assets/mock_data/register.json',

    // User endpoints
    '/user/profile': 'assets/mock_data/user_profile.json',
    '/user/list': 'assets/mock_data/user_list.json',
  };

  /// Get the mock data file path for a given endpoint
  ///
  /// Returns the path to the mock data file for the endpoint, or null if no mock data exists.
  static String? getMockDataPath(String endpoint) {
    // Check if the endpoint is exactly in the map
    if (mockDataPaths.containsKey(endpoint)) {
      return mockDataPaths[endpoint];
    }

    // Check if endpoint contains any of the keys (for endpoints with IDs)
    final matchingKey = mockDataPaths.keys.firstWhere(
      (key) => endpoint.contains(key),
      orElse: () => '',
    );

    return matchingKey.isNotEmpty ? mockDataPaths[matchingKey] : null;
  }
}
