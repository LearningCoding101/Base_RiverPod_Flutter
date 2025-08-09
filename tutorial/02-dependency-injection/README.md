# 🔧 Dependency Injection Guide

## What is Dependency Injection?

Dependency Injection (DI) is a design pattern that implements Inversion of Control (IoC). Instead of a class creating its dependencies, they are provided from the outside. This makes code more modular, testable, and maintainable.

## Our DI Implementation

We use **GetIt** as our service locator combined with a custom **DependencyRegistrar** class for cleaner registration.

### Service Locator Pattern

```dart
// Instead of this (hard dependencies):
class CounterRepository {
  final dataSource = CounterLocalDataSourceImpl(); // Hard dependency!
}

// We use this (injected dependencies):
class CounterRepository {
  final CounterLocalDataSource dataSource;
  
  CounterRepository(this.dataSource); // Injected!
}

// Register and resolve through service locator:
sl.registerLazySingleton<CounterRepository>(
  () => CounterRepositoryImpl(sl<CounterLocalDataSource>()),
);
```

## Project Setup

### 1. Service Locator Configuration

File: `lib/src/core/di/service_locator.dart`

```dart
import 'package:get_it/get_it.dart';

// Global service locator instance
final sl = GetIt.instance;

void configureDependencies() {
  print('🔧 Configuring dependencies...');
  DependencyRegistrar.registerDependencies();
  print('✅ All dependencies configured successfully!');
}
```

### 2. Enhanced Registration System

Our `DependencyRegistrar` provides a cleaner way to register dependencies:

```dart
class DependencyRegistrar {
  static final Map<String, void Function()> _dependencyMap = {
    // Data Sources
    'CounterLocalDataSource': () => sl.registerLazySingleton<CounterLocalDataSource>(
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
    
    'IncrementCounterUseCase': () => sl.registerLazySingleton<IncrementCounterUseCase>(
      () => IncrementCounterUseCase(sl<CounterRepository>()),
    ),
  };

  static void registerDependencies() {
    for (final entry in _dependencyMap.entries) {
      try {
        entry.value();
        print('✅ Registered: ${entry.key}');
      } catch (e) {
        print('❌ Failed to register ${entry.key}: $e');
        rethrow;
      }
    }
  }
}
```

## Registration Types

### 1. Lazy Singleton
Creates instance only when first requested:

```dart
sl.registerLazySingleton<ApiService>(
  () => ApiServiceImpl(), // Created only when first needed
);
```

### 2. Singleton
Creates instance immediately:

```dart
sl.registerSingleton<ConfigService>(
  ConfigService(), // Created right now
);
```

### 3. Factory
Creates new instance every time:

```dart
sl.registerFactory<TemporaryService>(
  () => TemporaryService(), // New instance each time
);
```

## Dependency Resolution

### Basic Usage

```dart
// Get a dependency anywhere in your app
final repository = sl<CounterRepository>();
final useCase = sl<GetCounterUseCase>();
```

### Constructor Injection

```dart
class CounterRepositoryImpl implements CounterRepository {
  final CounterLocalDataSource dataSource;
  
  // Dependency injected through constructor
  CounterRepositoryImpl(this.dataSource);
}

// Register with dependency injection
sl.registerLazySingleton<CounterRepository>(
  () => CounterRepositoryImpl(sl<CounterLocalDataSource>()), // sl() injects dependency
);
```

### Riverpod Integration

Combine with Riverpod for reactive state management:

```dart
// Provider automatically gets dependencies from service locator
final getCounterUseCaseProvider = Provider<GetCounterUseCase>(
  (ref) => sl<GetCounterUseCase>(), // Injected from service locator
);

final incrementCounterUseCaseProvider = Provider<IncrementCounterUseCase>(
  (ref) => sl<IncrementCounterUseCase>(),
);

// Use in state notifiers
final counterProvider = StateNotifierProvider<CounterNotifier, AsyncValue<Counter>>(
  (ref) => CounterNotifier(
    ref.read(getCounterUseCaseProvider),     // Auto-injected
    ref.read(incrementCounterUseCaseProvider), // Auto-injected
  ),
);
```

## Layer-by-Layer Registration

### Data Layer

```dart
// Data Sources
'CounterLocalDataSource': () => sl.registerLazySingleton<CounterLocalDataSource>(
  CounterLocalDataSourceImpl.new,
),

'ApiClient': () => sl.registerLazySingleton<ApiClient>(
  () => ApiClientImpl(baseUrl: 'https://api.example.com'),
),

// Repositories (depend on data sources)
'CounterRepository': () => sl.registerLazySingleton<CounterRepository>(
  () => CounterRepositoryImpl(sl<CounterLocalDataSource>()),
),
```

### Domain Layer

```dart
// Use Cases (depend on repositories)
'GetCounterUseCase': () => sl.registerLazySingleton<GetCounterUseCase>(
  () => GetCounterUseCase(sl<CounterRepository>()),
),

'IncrementCounterUseCase': () => sl.registerLazySingleton<IncrementCounterUseCase>(
  () => IncrementCounterUseCase(sl<CounterRepository>()),
),
```

### Presentation Layer

```dart
// Providers use service locator to get use cases
final counterProvider = StateNotifierProvider<CounterNotifier, AsyncValue<Counter>>(
  (ref) => CounterNotifier(
    sl<GetCounterUseCase>(),      // Resolved from service locator
    sl<IncrementCounterUseCase>(), // Resolved from service locator
  ),
);
```

## Runtime Dependency Management

### Adding Dependencies at Runtime

```dart
// Register new dependencies dynamically
DependencyRegistrar.registerLazySingleton<NewService>(
  'NewService',
  () => NewServiceImpl(),
);
```

### Checking Registration Status

```dart
// Check if dependency is registered
bool isRegistered = DependencyRegistrar.isDependencyRegistered('CounterRepository');

// Get all registered dependencies
List<String> deps = DependencyRegistrar.getRegisteredDependencies();
print('Registered: $deps');
```

### Debugging Dependencies

```dart
void configureDependencies() {
  print('🔧 Configuring dependencies...');
  
  try {
    DependencyRegistrar.registerDependencies();
    print('✅ All dependencies configured successfully!');
    
    // Debug: List all registered dependencies
    final registered = DependencyRegistrar.getRegisteredDependencies();
    print('📋 Registered dependencies: ${registered.length}');
    for (final dep in registered) {
      print('  ✓ $dep');
    }
  } catch (e) {
    print('❌ Dependency configuration failed: $e');
    rethrow;
  }
}
```

## Testing with DI

### Mock Dependencies

```dart
// Create mocks for testing
class MockCounterRepository extends Mock implements CounterRepository {}

void main() {
  late MockCounterRepository mockRepository;
  late GetCounterUseCase useCase;

  setUp(() {
    mockRepository = MockCounterRepository();
    useCase = GetCounterUseCase(mockRepository); // Inject mock
  });

  test('should get counter from repository', () async {
    // Arrange
    const expectedCounter = Counter(value: 5);
    when(() => mockRepository.getCounter())
        .thenAnswer((_) async => expectedCounter);

    // Act
    final result = await useCase();

    // Assert
    expect(result, expectedCounter);
    verify(() => mockRepository.getCounter()).called(1);
  });
}
```

### Test Service Locator

```dart
void main() {
  setUp(() {
    // Reset service locator for each test
    sl.reset();
    
    // Register test dependencies
    sl.registerLazySingleton<CounterRepository>(
      () => MockCounterRepository(),
    );
  });

  tearDown(() {
    sl.reset();
  });
}
```

## Best Practices

### 1. Register Dependencies by Layer
Register from bottom up (data → domain → presentation):

```dart
void configureDependencies() {
  _registerDataSources();
  _registerRepositories();
  _registerUseCases();
  _registerProviders();
}
```

### 2. Use Interfaces
Always depend on abstractions, not concretions:

```dart
// Good: Depend on interface
sl.registerLazySingleton<CounterRepository>(
  () => CounterRepositoryImpl(sl()),
);

// Bad: Depend on implementation
sl.registerLazySingleton<CounterRepositoryImpl>(
  () => CounterRepositoryImpl(sl()),
);
```

### 3. Fail Fast
Configure all dependencies at app startup:

```dart
void main() {
  configureDependencies(); // Fail fast if dependencies are wrong
  runApp(MyApp());
}
```

### 4. Clear Dependencies Map
Organize dependencies by category:

```dart
static final Map<String, void Function()> _dependencyMap = {
  // === DATA SOURCES ===
  'CounterLocalDataSource': () => ...,
  'ApiClient': () => ...,
  
  // === REPOSITORIES ===
  'CounterRepository': () => ...,
  'UserRepository': () => ...,
  
  // === USE CASES ===
  'GetCounterUseCase': () => ...,
  'IncrementCounterUseCase': () => ...,
};
```

## Common Issues & Solutions

### 1. Circular Dependencies
```dart
// Problem: A depends on B, B depends on A
// Solution: Extract common interface or use events

// Bad
class ServiceA {
  ServiceA(this.serviceB);
  final ServiceB serviceB;
}
class ServiceB {
  ServiceB(this.serviceA);
  final ServiceA serviceA; // Circular!
}

// Good
class ServiceA {
  ServiceA(this.eventBus);
  final EventBus eventBus;
}
class ServiceB {
  ServiceB(this.eventBus);
  final EventBus eventBus; // Shared dependency
}
```

### 2. Missing Dependencies
```dart
// Error: Object/factory with type X is not registered inside GetIt
// Solution: Check registration order and spelling

// Make sure dependency is registered before being used
'CounterRepository': () => sl.registerLazySingleton<CounterRepository>(
  () => CounterRepositoryImpl(sl<CounterLocalDataSource>()), // This must be registered first
),
```

## Next Steps

- Learn about [State Management](../03-state-management/README.md)
- Understand [Feature Structure](../07-feature-structure/README.md)
- Explore [Testing Strategy](../13-testing/README.md)
