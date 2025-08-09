// Example: How to add a new feature with the enhanced systems

import 'package:flutter/material.dart';
import 'package:mobile/src/core/constants/app_constants.dart';
import 'package:mobile/src/core/di/service_locator.dart';

// 1. Add your new dependencies to the service locator
class ExampleFeatureRegistration {
  static void registerDependencies() {
    // Register a new API service
    DependencyRegistrar.registerLazySingleton<ApiService>(
      'ApiService',
      () => ApiServiceImpl(),
    );

    // Register a new repository
    DependencyRegistrar.registerLazySingleton<UserRepository>(
      'UserRepository',
      () => UserRepositoryImpl(sl<ApiService>()),
    );

    // Register a use case
    DependencyRegistrar.registerLazySingleton<LoginUseCase>(
      'LoginUseCase',
      () => LoginUseCase(sl<UserRepository>()),
    );
  }
}

// 2. Create a styled widget using the centralized styling
class NewFeatureWidget extends StatelessWidget {
  const NewFeatureWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.paddingMd),
      margin: const EdgeInsets.all(AppSizes.marginMd),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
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
            'New Feature',
            style: AppTextStyles.titleLarge.copyWith(
              color: AppColors.primary,
              fontWeight: AppTextStyles.bold,
            ),
          ),
          const SizedBox(height: AppSizes.spacingMd),
          Text(
            'This widget uses all the centralized styling constants for consistent design.',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSizes.spacingLg),
          ElevatedButton(
            onPressed: () {},
            child: Text(
              'Action Button',
              style: AppTextStyles.button,
            ),
          ),
        ],
      ),
    );
  }
}

// 3. Benefits of this approach:
//
// For Dependencies:
// - Easy to add: Just add to the map
// - Easy to debug: Console shows registration status
// - Easy to test: Can replace dependencies for testing
// - Easy to maintain: All dependencies in one place
//
// For Styling:
// - Consistent design: All components look cohesive
// - Easy to theme: Change colors/fonts globally
// - Responsive: Sizes scale appropriately
// - Accessible: Follows Material Design guidelines
// - Dark mode ready: Built-in theme switching

// Mock classes for the example
abstract class ApiService {
  Future<String> fetchData();
}

class ApiServiceImpl implements ApiService {
  @override
  Future<String> fetchData() async {
    return 'Data from API';
  }
}

abstract class UserRepository {
  Future<void> login(String email, String password);
}

class UserRepositoryImpl implements UserRepository {
  final ApiService _apiService;

  UserRepositoryImpl(this._apiService);

  @override
  Future<void> login(String email, String password) async {
    await _apiService.fetchData();
  }
}

class LoginUseCase {
  final UserRepository _repository;

  LoginUseCase(this._repository);

  Future<void> call(String email, String password) {
    return _repository.login(email, password);
  }
}
