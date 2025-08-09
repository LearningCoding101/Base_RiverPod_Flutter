import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mobile/src/core/widgets/base/error_state_widget.dart';
import 'package:mobile/src/core/widgets/base/loading_state_widget.dart';

/// The most important Riverpod base widget for handling AsyncValue states.
///
/// This generic widget takes an AsyncValue<T> and builder functions for its different
/// states (data, loading, error). It completely abstracts away the asyncValue.when(...)
/// boilerplate, making your code much cleaner.
///
/// Instead of writing:
/// ```dart
/// asyncValue.when(
///   data: (data) => MyDataWidget(data),
///   loading: () => CircularProgressIndicator(),
///   error: (error, stack) => Text('Error: $error'),
/// )
/// ```
///
/// You can simply write:
/// ```dart
/// AsyncValueWidget<MyData>(
///   value: asyncValue,
///   data: (data) => MyDataWidget(data),
/// )
/// ```
///
/// Example usage:
/// ```dart
/// class UserProfileScreen extends ConsumerWidget {
///   @override
///   Widget build(BuildContext context, WidgetRef ref) {
///     final userAsync = ref.watch(userProvider);
///
///     return Scaffold(
///       body: AsyncValueWidget<User>(
///         value: userAsync,
///         data: (user) => UserProfileView(user: user),
///         loading: () => CustomLoadingWidget(),
///         error: (error, stack) => CustomErrorWidget(
///           error: error,
///           onRetry: () => ref.invalidate(userProvider),
///         ),
///       ),
///     );
///   }
/// }
/// ```
class AsyncValueWidget<T> extends StatelessWidget {
  /// Creates an AsyncValueWidget.
  const AsyncValueWidget({
    super.key,
    required this.value,
    required this.data,
    this.loading,
    this.error,
    this.skipLoadingOnRefresh = false,
    this.skipLoadingOnReload = false,
    this.skipError = false,
  });

  /// The AsyncValue to handle.
  final AsyncValue<T> value;

  /// Builder function for the data state.
  final Widget Function(T data) data;

  /// Builder function for the loading state.
  /// If null, uses the default LoadingStateWidget.
  final Widget Function()? loading;

  /// Builder function for the error state.
  /// If null, uses the default ErrorStateWidget.
  final Widget Function(Object error, StackTrace stackTrace)? error;

  /// Whether to skip showing loading state during refresh.
  /// Useful when you want to show the previous data while refreshing.
  final bool skipLoadingOnRefresh;

  /// Whether to skip showing loading state during reload.
  final bool skipLoadingOnReload;

  /// Whether to skip showing error state and rethrow the error.
  final bool skipError;

  @override
  Widget build(BuildContext context) {
    return value.when(
      data: data,
      loading: () {
        // Handle skip loading scenarios
        if (skipLoadingOnRefresh && value.isRefreshing) {
          return value.requireValue != null
              ? data(value.requireValue as T)
              : _buildLoadingWidget();
        }
        if (skipLoadingOnReload && value.isReloading) {
          return value.requireValue != null
              ? data(value.requireValue as T)
              : _buildLoadingWidget();
        }
        return _buildLoadingWidget();
      },
      error: (err, stack) {
        if (skipError) {
          throw err;
        }
        return _buildErrorWidget(err, stack);
      },
    );
  }

  Widget _buildLoadingWidget() {
    return loading?.call() ?? const LoadingStateWidget();
  }

  Widget _buildErrorWidget(Object err, StackTrace stack) {
    return error?.call(err, stack) ??
        ErrorStateWidget(
          error: err,
          stackTrace: stack,
        );
  }
}

/// A specialized version of AsyncValueWidget for lists.
///
/// This widget adds additional handling for empty lists, showing
/// an EmptyStateWidget when the data is an empty list.
///
/// Example usage:
/// ```dart
/// AsyncListWidget<User>(
///   value: usersAsync,
///   data: (users) => ListView.builder(
///     itemCount: users.length,
///     itemBuilder: (context, index) => UserTile(users[index]),
///   ),
///   empty: () => EmptyUsersWidget(),
/// )
/// ```
class AsyncListWidget<T> extends StatelessWidget {
  /// Creates an AsyncListWidget.
  const AsyncListWidget({
    super.key,
    required this.value,
    required this.data,
    this.loading,
    this.error,
    this.empty,
    this.skipLoadingOnRefresh = false,
    this.skipLoadingOnReload = false,
    this.skipError = false,
  });

  /// The AsyncValue<List<T>> to handle.
  final AsyncValue<List<T>> value;

  /// Builder function for the data state when list is not empty.
  final Widget Function(List<T> data) data;

  /// Builder function for the loading state.
  final Widget Function()? loading;

  /// Builder function for the error state.
  final Widget Function(Object error, StackTrace stackTrace)? error;

  /// Builder function for the empty list state.
  final Widget Function()? empty;

  /// Whether to skip showing loading state during refresh.
  final bool skipLoadingOnRefresh;

  /// Whether to skip showing loading state during reload.
  final bool skipLoadingOnReload;

  /// Whether to skip showing error state and rethrow the error.
  final bool skipError;

  @override
  Widget build(BuildContext context) {
    return AsyncValueWidget<List<T>>(
      value: value,
      skipLoadingOnRefresh: skipLoadingOnRefresh,
      skipLoadingOnReload: skipLoadingOnReload,
      skipError: skipError,
      data: (list) {
        if (list.isEmpty) {
          return empty?.call() ?? _buildDefaultEmptyWidget();
        }
        return data(list);
      },
      loading: loading,
      error: error,
    );
  }

  Widget _buildDefaultEmptyWidget() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inbox_outlined,
            size: 64,
            color: Colors.grey,
          ),
          SizedBox(height: 16),
          Text(
            'No items found',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
