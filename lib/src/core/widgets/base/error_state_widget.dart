import 'package:flutter/material.dart';

import 'package:mobile/src/core/constants/app_constants.dart';

/// A standardized widget to display when a provider returns an error.
///
/// This widget provides a consistent and helpful error message, often with
/// a "Retry" button. The onRetry callback can be used to call
/// `ref.invalidate(myProvider)` to retry the operation.
///
/// Example usage:
/// ```dart
/// ErrorStateWidget(
///   error: error,
///   onRetry: () => ref.invalidate(userProvider),
/// )
///
/// // Custom error message
/// ErrorStateWidget(
///   errorMessage: 'Failed to load user data',
///   onRetry: () => ref.invalidate(userProvider),
/// )
///
/// // With custom icon
/// ErrorStateWidget(
///   error: error,
///   icon: Icons.network_wifi_off,
///   onRetry: () => ref.invalidate(networkProvider),
/// )
/// ```
class ErrorStateWidget extends StatelessWidget {
  /// Creates an error state widget.
  const ErrorStateWidget({
    super.key,
    this.error,
    this.stackTrace,
    this.errorMessage,
    this.onRetry,
    this.retryText = 'Retry',
    this.icon = Icons.error_outline,
    this.showDetails = false,
  });

  /// The error object. If provided, its toString() will be used as the message.
  final Object? error;

  /// The stack trace associated with the error.
  final StackTrace? stackTrace;

  /// Custom error message to display instead of error.toString().
  final String? errorMessage;

  /// Callback function to retry the operation.
  final VoidCallback? onRetry;

  /// Text to display on the retry button.
  final String retryText;

  /// Icon to display above the error message.
  final IconData icon;

  /// Whether to show a details button that expands to show the full error.
  final bool showDetails;

  @override
  Widget build(BuildContext context) {
    final message = errorMessage ?? error?.toString() ?? 'An error occurred';

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingLg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 64,
              color: AppColors.error,
            ),
            const SizedBox(height: AppSizes.spacingMd),
            Text(
              'Oops! Something went wrong',
              style: AppTextStyles.headlineSmall.copyWith(
                color: AppColors.onSurface,
                fontWeight: AppTextStyles.medium,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSizes.spacingSm),
            Text(
              _getDisplayMessage(message),
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (showDetails && error != null) ...[
              const SizedBox(height: AppSizes.spacingMd),
              _buildDetailsButton(context, message),
            ],
            if (onRetry != null) ...[
              const SizedBox(height: AppSizes.spacingLg),
              _buildRetryButton(),
            ],
          ],
        ),
      ),
    );
  }

  String _getDisplayMessage(String message) {
    // Provide user-friendly messages for common errors
    if (message.contains('SocketException') || message.contains('Network')) {
      return 'Please check your internet connection and try again.';
    }
    if (message.contains('TimeoutException') || message.contains('timeout')) {
      return 'The request timed out. Please try again.';
    }
    if (message.contains('FormatException') || message.contains('parsing')) {
      return 'We encountered a data format issue. Please try again.';
    }
    if (message.contains('403') || message.contains('Forbidden')) {
      return 'You don\'t have permission to access this resource.';
    }
    if (message.contains('404') || message.contains('Not Found')) {
      return 'The requested resource was not found.';
    }
    if (message.contains('500') || message.contains('Internal Server')) {
      return 'Server error. Please try again later.';
    }

    // Return the original message if it's short and readable
    if (message.length < 100 && !message.contains('Exception')) {
      return message;
    }

    // Generic fallback
    return 'Something went wrong. Please try again.';
  }

  Widget _buildDetailsButton(BuildContext context, String fullMessage) {
    return TextButton.icon(
      onPressed: () => _showErrorDetails(context, fullMessage),
      icon: const Icon(Icons.info_outline),
      label: const Text('Show Details'),
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary,
      ),
    );
  }

  Widget _buildRetryButton() {
    return ElevatedButton.icon(
      onPressed: onRetry,
      icon: const Icon(Icons.refresh),
      label: Text(retryText),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.paddingLg,
          vertical: AppSizes.paddingMd,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusMd),
        ),
      ),
    );
  }

  void _showErrorDetails(BuildContext context, String fullMessage) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error Details'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Error:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              SelectableText(fullMessage),
              if (stackTrace != null) ...[
                const SizedBox(height: 16),
                const Text(
                  'Stack Trace:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                SelectableText(
                  stackTrace.toString(),
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 12,
                  ),
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

/// A specialized error widget for network-related errors.
class NetworkErrorWidget extends StatelessWidget {
  /// Creates a network error widget.
  const NetworkErrorWidget({
    super.key,
    this.onRetry,
    this.message = 'No internet connection',
  });

  /// Callback function to retry the operation.
  final VoidCallback? onRetry;

  /// Custom message to display.
  final String message;

  @override
  Widget build(BuildContext context) {
    return ErrorStateWidget(
      icon: Icons.wifi_off,
      errorMessage: message,
      onRetry: onRetry,
    );
  }
}

/// A specialized error widget for server-related errors.
class ServerErrorWidget extends StatelessWidget {
  /// Creates a server error widget.
  const ServerErrorWidget({
    super.key,
    this.onRetry,
    this.message = 'Server error. Please try again later.',
  });

  /// Callback function to retry the operation.
  final VoidCallback? onRetry;

  /// Custom message to display.
  final String message;

  @override
  Widget build(BuildContext context) {
    return ErrorStateWidget(
      icon: Icons.cloud_off,
      errorMessage: message,
      onRetry: onRetry,
    );
  }
}
