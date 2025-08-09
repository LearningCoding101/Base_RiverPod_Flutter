import 'package:get_it/get_it.dart';

import 'package:mobile/src/features/counter/data/datasources/counter_local_datasource.dart';
import 'package:mobile/src/features/counter/data/repositories/counter_repository_impl.dart';
import 'package:mobile/src/features/counter/domain/repositories/counter_repository.dart';
import 'package:mobile/src/features/counter/domain/usecases/get_counter_usecase.dart';
import 'package:mobile/src/features/counter/domain/usecases/increment_counter_usecase.dart';
import 'package:mobile/src/core/api/api_service.dart';

final GetIt sl = GetIt.instance;

/// Simplified map-based dependency registration
/// This approach reduces boilerplate while maintaining type safety
class DependencyRegistrar {
  /// Map of all dependencies with their registration functions
  /// This makes it easy to see all dependencies at a glance and modify them
  static final Map<String, void Function()> _dependencyMap = {
    // Core API Services
    'ApiClient': () => sl.registerLazySingleton<ApiClient>(
          ApiClient.new,
        ),

    'ApiUtils': () => sl.registerLazySingleton<ApiUtils>(
          () => ApiUtils(apiClient: sl<ApiClient>()),
        ),

    // Data Sources
    'CounterLocalDataSource': () =>
        sl.registerLazySingleton<CounterLocalDataSource>(
          CounterLocalDataSourceImpl.new,
        ),

    // Repositories
    'CounterRepository': () => sl.registerLazySingleton<CounterRepository>(
          () => CounterRepositoryImpl(sl<CounterLocalDataSource>()),
        ),

    // Use Cases
    'GetCounterUseCase': () => sl.registerLazySingleton<GetCounterUseCase>(
          () => GetCounterUseCase(sl<CounterRepository>()),
        ),

    'IncrementCounterUseCase': () =>
        sl.registerLazySingleton<IncrementCounterUseCase>(
          () => IncrementCounterUseCase(sl<CounterRepository>()),
        ),
  };

  /// Register all dependencies from the configuration map
  static void registerDependencies() {
    for (final entry in _dependencyMap.entries) {
      try {
        entry.value(); // Execute the registration function
        print('✅ Registered: ${entry.key}');
      } catch (e) {
        print('❌ Failed to register ${entry.key}: $e');
        rethrow;
      }
    }
  }

  /// Add a new dependency registration at runtime
  /// Useful for feature modules or dynamic registration
  static void addDependency(String name, void Function() registrationFunc) {
    _dependencyMap[name] = registrationFunc;
    registrationFunc(); // Register immediately
    print('✅ Added and registered: $name');
  }

  /// Helper method to register a lazy singleton
  static void registerLazySingleton<T extends Object>(
    String name,
    T Function() factoryFunc,
  ) {
    addDependency(name, () => sl.registerLazySingleton<T>(factoryFunc));
  }

  /// Helper method to register a singleton
  static void registerSingleton<T extends Object>(
    String name,
    T instance,
  ) {
    addDependency(name, () => sl.registerSingleton<T>(instance));
  }

  /// Helper method to register a factory
  static void registerFactory<T extends Object>(
    String name,
    T Function() factoryFunc,
  ) {
    addDependency(name, () => sl.registerFactory<T>(factoryFunc));
  }

  /// Get list of all registered dependency names
  static List<String> getRegisteredDependencies() {
    return _dependencyMap.keys.toList();
  }

  /// Check if a dependency is registered
  static bool isDependencyRegistered(String name) {
    return _dependencyMap.containsKey(name);
  }
}

/// Central Service Locator - Now uses map-based registration
void configureDependencies() {
  print('🔧 Configuring dependencies...');
  DependencyRegistrar.registerDependencies();
  print('✅ All dependencies configured successfully!');

  // Example of adding dependencies at runtime:
  // DependencyRegistrar.registerLazySingleton<SomeService>(
  //   'SomeService',
  //   () => SomeServiceImpl(),
  // );
}
