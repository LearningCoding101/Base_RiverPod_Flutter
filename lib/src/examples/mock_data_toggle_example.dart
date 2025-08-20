import 'package:flutter/material.dart';
import 'package:mobile/src/core/api/api_service.dart';

/// Example of using the mock data toggle feature
///
/// This widget demonstrates how to toggle between mock data and real API calls
/// in your application. It includes examples of API calls and shows how to
/// enable/disable mock data globally.
class MockDataToggleExample extends StatefulWidget {
  const MockDataToggleExample({Key? key}) : super(key: key);

  @override
  State<MockDataToggleExample> createState() => _MockDataToggleExampleState();
}

class _MockDataToggleExampleState extends State<MockDataToggleExample> {
  final ApiClient _apiClient = ApiClient();
  bool _isLoading = false;
  String _responseData = 'No data yet';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mock Data Toggle Example')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Mock data toggle switch
            SwitchListTile(
              title: const Text('Use Mock Data'),
              subtitle: Text(
                MockDataConfig.isUseMockData
                    ? 'Using mock data from JSON files'
                    : 'Using real API calls',
              ),
              value: MockDataConfig.isUseMockData,
              onChanged: (value) {
                setState(() {
                  // Toggle the global mock data flag
                  MockDataConfig.isUseMockData = value;
                });
              },
            ),

            const Divider(),

            // API call buttons
            ElevatedButton(
              onPressed: _fetchUserProfile,
              child: const Text('Fetch User Profile'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _fetchUserList,
              child: const Text('Fetch User List'),
            ),

            const SizedBox(height: 16),

            // Loading indicator
            if (_isLoading)
              const Center(child: CircularProgressIndicator())
            else
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Response:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(_responseData),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Example of fetching user profile data
  Future<void> _fetchUserProfile() async {
    setState(() {
      _isLoading = true;
      _responseData = 'Loading...';
    });

    try {
      // Make API call using the client
      final response = await _apiClient.get<Map<String, dynamic>>(
        ApiConstants.userProfileEndpoint,
        fromJson: (json) => json,
      );

      // Update UI with response
      setState(() {
        _isLoading = false;
        if (response.success) {
          _responseData = 'SUCCESS: ${response.data}';
        } else {
          _responseData = 'ERROR: ${response.error?.message}';
        }
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _responseData = 'EXCEPTION: $e';
      });
    }
  }

  /// Example of fetching user list data
  Future<void> _fetchUserList() async {
    setState(() {
      _isLoading = true;
      _responseData = 'Loading...';
    });

    try {
      // Make API call using the client
      final response = await _apiClient.get<Map<String, dynamic>>(
        '/user/list',
        fromJson: (json) => json,
      );

      // Update UI with response
      setState(() {
        _isLoading = false;
        if (response.success) {
          _responseData = 'SUCCESS: ${response.data}';
        } else {
          _responseData = 'ERROR: ${response.error?.message}';
        }
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _responseData = 'EXCEPTION: $e';
      });
    }
  }
}
