import 'package:flutter/material.dart';

import 'package:mobile/src/core/constants/app_constants.dart';

/// A widget shown when a data fetch is successful but the result is empty.
///
/// This widget provides a better user experience than just showing a blank screen
/// when operations work but return no data. It informs the user that the operation
/// was successful but there's nothing to display.
///
/// Example usage:
/// ```dart
/// EmptyStateWidget(
///   message: 'No messages yet',
///   description: 'Start a conversation to see messages here',
///   icon: Icons.message_outlined,
///   actionButton: ElevatedButton(
///     onPressed: () => _startConversation(),
///     child: Text('Start Conversation'),
///   ),
/// )
/// ```
class EmptyStateWidget extends StatelessWidget {
  /// Creates an empty state widget.
  const EmptyStateWidget({
    super.key,
    required this.message,
    this.description,
    this.icon = Icons.inbox_outlined,
    this.actionButton,
    this.illustration,
  });

  /// The main message to display.
  final String message;

  /// Optional description providing more context.
  final String? description;

  /// Icon to display above the message.
  final IconData icon;

  /// Optional action button (e.g., "Add Item", "Refresh", etc.).
  final Widget? actionButton;

  /// Optional custom illustration widget to replace the icon.
  final Widget? illustration;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingLg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Illustration or icon
            illustration ??
                Icon(
                  icon,
                  size: 80,
                  color: AppColors.onSurfaceVariant.withOpacity(0.6),
                ),
            const SizedBox(height: AppSizes.spacingLg),

            // Main message
            Text(
              message,
              style: AppTextStyles.headlineSmall.copyWith(
                color: AppColors.onSurface,
                fontWeight: AppTextStyles.medium,
              ),
              textAlign: TextAlign.center,
            ),

            // Description
            if (description != null) ...[
              const SizedBox(height: AppSizes.spacingSm),
              Text(
                description!,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],

            // Action button
            if (actionButton != null) ...[
              const SizedBox(height: AppSizes.spacingLg),
              actionButton!,
            ],
          ],
        ),
      ),
    );
  }
}

/// Predefined empty state widgets for common scenarios.
class EmptyStates {
  EmptyStates._();

  /// Empty state for search results.
  static Widget search({
    String query = '',
    VoidCallback? onClearSearch,
  }) {
    return EmptyStateWidget(
      message: 'No results found',
      description: query.isNotEmpty
          ? 'No results found for "$query"'
          : 'Try adjusting your search criteria',
      icon: Icons.search_off,
      actionButton: onClearSearch != null
          ? TextButton.icon(
              onPressed: onClearSearch,
              icon: const Icon(Icons.clear),
              label: const Text('Clear Search'),
            )
          : null,
    );
  }

  /// Empty state for lists (e.g., no items, no users).
  static Widget list({
    required String itemName,
    String? description,
    IconData? icon,
    VoidCallback? onAdd,
    String? addButtonText,
  }) {
    return EmptyStateWidget(
      message: 'No $itemName yet',
      description: description ?? 'Start by adding your first $itemName',
      icon: icon ?? Icons.inbox_outlined,
      actionButton: onAdd != null
          ? ElevatedButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: Text(addButtonText ?? 'Add $itemName'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.onPrimary,
              ),
            )
          : null,
    );
  }

  /// Empty state for network/connectivity issues.
  static Widget network({
    VoidCallback? onRetry,
  }) {
    return EmptyStateWidget(
      message: 'No connection',
      description: 'Check your internet connection and try again',
      icon: Icons.wifi_off,
      actionButton: onRetry != null
          ? ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
            )
          : null,
    );
  }

  /// Empty state for favorites/bookmarks.
  static Widget favorites({
    String itemName = 'favorites',
    VoidCallback? onBrowse,
  }) {
    return EmptyStateWidget(
      message: 'No $itemName yet',
      description: 'Items you favorite will appear here',
      icon: Icons.favorite_border,
      actionButton: onBrowse != null
          ? TextButton(
              onPressed: onBrowse,
              child: const Text('Browse Items'),
            )
          : null,
    );
  }

  /// Empty state for notifications.
  static Widget notifications() {
    return const EmptyStateWidget(
      message: 'No notifications',
      description: 'You\'re all caught up!',
      icon: Icons.notifications_none,
    );
  }

  /// Empty state for messages/chat.
  static Widget messages({
    VoidCallback? onStartConversation,
  }) {
    return EmptyStateWidget(
      message: 'No messages yet',
      description: 'Start a conversation to see messages here',
      icon: Icons.message_outlined,
      actionButton: onStartConversation != null
          ? ElevatedButton.icon(
              onPressed: onStartConversation,
              icon: const Icon(Icons.add_comment),
              label: const Text('Start Conversation'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.onPrimary,
              ),
            )
          : null,
    );
  }

  /// Empty state for history/recent items.
  static Widget history({
    String itemName = 'history',
  }) {
    return EmptyStateWidget(
      message: 'No $itemName',
      description: 'Your recent activity will appear here',
      icon: Icons.history,
    );
  }

  /// Empty state for cart/shopping.
  static Widget cart({
    VoidCallback? onBrowse,
  }) {
    return EmptyStateWidget(
      message: 'Your cart is empty',
      description: 'Add some items to get started',
      icon: Icons.shopping_cart_outlined,
      actionButton: onBrowse != null
          ? ElevatedButton.icon(
              onPressed: onBrowse,
              icon: const Icon(Icons.shopping_bag),
              label: const Text('Browse Products'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.onPrimary,
              ),
            )
          : null,
    );
  }
}
