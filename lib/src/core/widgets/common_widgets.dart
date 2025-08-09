import 'package:flutter/material.dart';

// Export the new base widgets for backward compatibility
export 'base/base_widgets.dart';

/// Legacy loading widget - use LoadingStateWidget from base widgets instead
@Deprecated('Use LoadingStateWidget from base_widgets.dart instead')
class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}

/// Legacy error widget - use ErrorStateWidget from base widgets instead
@Deprecated('Use ErrorStateWidget from base_widgets.dart instead')
class ErrorWidget extends StatelessWidget {
  const ErrorWidget({
    required this.message,
    this.onRetry,
    super.key,
  });

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Error: $message',
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ],
        ],
      ),
    );
  }
}
