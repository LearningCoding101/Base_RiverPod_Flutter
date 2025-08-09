import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mobile/src/core/constants/app_constants.dart';
import 'package:mobile/src/core/widgets/base/base_widgets.dart';
import 'package:mobile/src/features/counter/presentation/providers/counter_provider.dart';

class CounterScreen extends ConsumerWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counterState = ref.watch(counterProvider);

    return BasePage(
      appBarTitle: 'Clean Architecture Counter',
      padding: const EdgeInsets.all(AppSizes.paddingMd),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Clean Architecture Demo',
              style: AppTextStyles.headlineMedium.copyWith(
                color: AppColors.primary,
                fontWeight: AppTextStyles.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSizes.spacingLg),
            Text(
              'You have pushed the button this many times:',
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSizes.spacingXl),
            // Using AsyncValueWidget instead of manual .when()
            AsyncValueWidget(
              value: counterState,
              data: (counter) => Text(
                '${counter.value}',
                style: AppTextStyles.displayLarge.copyWith(
                  color: AppColors.primary,
                  fontWeight: AppTextStyles.bold,
                ),
              ),
            ),
            const SizedBox(height: AppSizes.spacingXxl),
            _buildArchitectureInfo(),
            const SizedBox(height: AppSizes.spacingLg),
            _buildStylingDemo(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ref.read(counterProvider.notifier).incrementCounter(),
        tooltip: 'Increment Counter',
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        elevation: AppSizes.elevationMd,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildArchitectureInfo() {
    return Container(
      padding: const EdgeInsets.all(AppSizes.paddingMd),
      margin: const EdgeInsets.symmetric(horizontal: AppSizes.marginSm),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.2),
          width: AppSizes.borderThin,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '🏗️ Architecture Layers',
            style: AppTextStyles.titleMedium.copyWith(
              color: AppColors.primary,
              fontWeight: AppTextStyles.bold,
            ),
          ),
          const SizedBox(height: AppSizes.spacingSm),
          _buildLayerInfo('📊 Presentation', 'Riverpod providers & widgets'),
          _buildLayerInfo('💼 Domain', 'Business logic & use cases'),
          _buildLayerInfo('💾 Data', 'Repository & data sources'),
          const SizedBox(height: AppSizes.spacingSm),
          Text(
            '✨ Features: Clean Architecture, Dependency Injection, Centralized Routing',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.onSurfaceVariant,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLayerInfo(String title, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: RichText(
        text: TextSpan(
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
          children: [
            TextSpan(
              text: '$title: ',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            TextSpan(text: description),
          ],
        ),
      ),
    );
  }

  Widget _buildStylingDemo() {
    return Container(
      padding: const EdgeInsets.all(AppSizes.paddingMd),
      margin: const EdgeInsets.symmetric(horizontal: AppSizes.marginSm),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withOpacity(0.1),
            AppColors.secondary.withOpacity(0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
          width: AppSizes.borderThin,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: AppSizes.elevationSm,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '🎨 Centralized Styling',
            style: AppTextStyles.titleMedium.copyWith(
              color: AppColors.primary,
              fontWeight: AppTextStyles.bold,
            ),
          ),
          const SizedBox(height: AppSizes.spacingSm),
          Text(
            'This demo uses centralized constants for colors, typography, spacing, and sizing. All styling is consistent and easily maintainable through the AppConstants system.',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSizes.spacingSm),
          Row(
            children: [
              _buildColorBox(AppColors.primary, 'Primary'),
              const SizedBox(width: AppSizes.spacingSm),
              _buildColorBox(AppColors.secondary, 'Secondary'),
              const SizedBox(width: AppSizes.spacingSm),
              _buildColorBox(AppColors.success, 'Success'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildColorBox(Color color, String label) {
    return Column(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(AppSizes.radiusSm),
            border: Border.all(
              color: AppColors.onSurface.withOpacity(0.2),
              width: 0.5,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTextStyles.labelSmall.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
