import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mobile/src/core/widgets/base/base_widgets.dart';

/// Example demonstrating how to use the base widgets in your Flutter app.
class BaseWidgetsExampleScreen extends ConsumerWidget {
  const BaseWidgetsExampleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return BasePage(
      appBarTitle: 'Base Widgets Demo',
      padding: const EdgeInsets.all(16),
      body: ListView(
        children: [
          _buildAsyncValueSection(context),
          const SizedBox(height: 32),
          _buildButtonsSection(context),
          const SizedBox(height: 32),
          _buildStateWidgetsSection(context),
        ],
      ),
    );
  }

  Widget _buildAsyncValueSection(BuildContext context) {
    return _SectionCard(
      title: 'AsyncValueWidget Examples',
      children: [
        const Text('Success state:'),
        const SizedBox(height: 16),
        AsyncValueWidget<String>(
          value: const AsyncValue.data('Success! Data loaded.'),
          data: (data) => Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.green),
            ),
            child: Text(
              data,
              style: const TextStyle(color: Colors.green),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildButtonsSection(BuildContext context) {
    return _SectionCard(
      title: 'BaseButton Examples',
      children: [
        BaseButton(
          onPressed: () => _showSnackBar(context, 'Primary button pressed!'),
          text: 'Primary Button',
          icon: Icons.star,
        ),
        const SizedBox(height: 16),
        BaseButton.outlined(
          onPressed: () => _showSnackBar(context, 'Outlined button pressed!'),
          text: 'Outlined Button',
          icon: Icons.edit,
        ),
      ],
    );
  }

  Widget _buildStateWidgetsSection(BuildContext context) {
    return _SectionCard(
      title: 'State Widgets Examples',
      children: [
        const Text('Loading State:'),
        const SizedBox(height: 8),
        const SizedBox(
          height: 60,
          child: LoadingStateWidget(message: 'Loading data...'),
        ),
        const SizedBox(height: 16),
        const Text('Empty State:'),
        const SizedBox(height: 8),
        SizedBox(
          height: 120,
          child: EmptyStateWidget(
            message: 'No items found',
            description: 'Try adding some items to see them here',
            icon: Icons.inbox,
          ),
        ),
      ],
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }
}
