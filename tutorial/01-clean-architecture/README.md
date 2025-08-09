# 🏗️ Clean Architecture Overview

## What is Clean Architecture?

Clean Architecture is a software design philosophy created by Uncle Bob (Robert C. Martin) that emphasizes separation of concerns and dependency inversion. It creates a system that is:

- **Independent of Frameworks** - The architecture doesn't depend on the existence of some library
- **Testable** - The business rules can be tested without the UI, Database, Web Server, or any other external element
- **Independent of UI** - The UI can change easily, without changing the rest of the system
- **Independent of Database** - You can swap out Oracle or SQL Server, for MongoDB, BigTable, CouchDB, or something else
- **Independent of any external agency** - Your business rules simply don't know anything at all about the outside world

## Architecture Layers

Our Flutter implementation follows a 3-layer architecture:

```
┌─────────────────────────────────────┐
│           Presentation              │ ← UI, State Management, Navigation
├─────────────────────────────────────┤
│            Domain                   │ ← Business Logic, Use Cases, Entities
├─────────────────────────────────────┤
│             Data                    │ ← Repositories, Data Sources, APIs
└─────────────────────────────────────┘
```

### 1. Presentation Layer
- **Widgets**: UI components and screens
- **Providers**: State management using Riverpod
- **View Logic**: Formatting data for display

### 2. Domain Layer
- **Entities**: Core business objects
- **Use Cases**: Business operations and rules
- **Repository Interfaces**: Contracts for data access

### 3. Data Layer
- **Repository Implementations**: Concrete implementations of domain contracts
- **Data Sources**: APIs, local storage, network calls
- **Models**: Data transfer objects

## Project Structure

```
lib/
├── main.dart                         # Entry point
├── src/
│   ├── app.dart                     # Main app widget
│   ├── core/                        # Shared utilities
│   │   ├── di/                      # Dependency injection
│   │   │   └── service_locator.dart # Central service registry
│   │   ├── navigation/              # Route management
│   │   │   └── app_routes.dart      # Central route registry
│   │   ├── constants/               # App constants
│   │   ├── theme/                   # Theming system
│   │   ├── error/                   # Error handling
│   │   └── widgets/                 # Shared widgets
│   │
│   └── features/                    # Feature modules
│       ├── counter/                 # Example feature
│       │   ├── data/               # Data layer
│       │   │   ├── datasources/    # Data sources
│       │   │   │   └── counter_local_datasource.dart
│       │   │   ├── models/         # Data models
│       │   │   │   └── counter_model.dart
│       │   │   └── repositories/   # Repository implementations
│       │   │       └── counter_repository_impl.dart
│       │   │
│       │   ├── domain/             # Domain layer
│       │   │   ├── entities/       # Business entities
│       │   │   │   └── counter.dart
│       │   │   ├── repositories/   # Repository contracts
│       │   │   │   └── counter_repository.dart
│       │   │   └── usecases/       # Business operations
│       │   │       ├── get_counter_usecase.dart
│       │   │       └── increment_counter_usecase.dart
│       │   │
│       │   └── presentation/       # Presentation layer
│       │       ├── providers/      # State management
│       │       │   ├── counter_provider.dart
│       │       │   └── counter_providers.dart
│       │       ├── view/           # Screens
│       │       │   └── counter_screen.dart
│       │       └── widgets/        # Feature widgets
│       │           └── counter_display.dart
│       │
│       └── authentication/         # Another feature example
│           ├── data/
│           ├── domain/
│           └── presentation/
```

## Dependency Flow

The dependency rule states that source code dependencies can only point inwards. Here's how it works in our app:

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Presentation  │───▶│     Domain      │◀───│      Data       │
│                 │    │                 │    │                 │
│  - Widgets      │    │  - Entities     │    │ - Repositories  │
│  - Providers    │    │  - Use Cases    │    │ - Data Sources  │
│  - Screens      │    │  - Contracts    │    │ - APIs          │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

### Key Principles:

1. **Presentation** depends on **Domain**
2. **Data** depends on **Domain** (implements domain contracts)
3. **Domain** depends on nothing (pure business logic)

## Benefits

### 1. Testability
Each layer can be tested independently:
```dart
// Test use case without UI or database
test('should increment counter', () {
  final repository = MockCounterRepository();
  final useCase = IncrementCounterUseCase(repository);
  
  // Test business logic in isolation
});
```

### 2. Maintainability
Changes in one layer don't affect others:
- Change UI framework → Only presentation layer changes
- Change database → Only data layer changes
- Change business rules → Only domain layer changes

### 3. Scalability
Easy to add new features following the same pattern:
```bash
features/
├── counter/          # Existing feature
├── authentication/   # Another feature
└── profile/         # New feature (same structure)
```

## Common Patterns

### 1. Repository Pattern
Abstracts data access behind interfaces:

```dart
// Domain layer contract
abstract class CounterRepository {
  Future<Counter> getCounter();
  Future<void> incrementCounter();
}

// Data layer implementation
class CounterRepositoryImpl implements CounterRepository {
  final CounterLocalDataSource dataSource;
  
  CounterRepositoryImpl(this.dataSource);
  
  @override
  Future<Counter> getCounter() async {
    final model = await dataSource.getCounter();
    return model.toEntity();
  }
}
```

### 2. Use Case Pattern
Encapsulates business operations:

```dart
class GetCounterUseCase {
  final CounterRepository repository;
  
  GetCounterUseCase(this.repository);
  
  Future<Counter> call() {
    return repository.getCounter();
  }
}
```

### 3. Entity Pattern
Pure business objects:

```dart
class Counter {
  final int value;
  
  const Counter({required this.value});
  
  Counter copyWith({int? value}) {
    return Counter(value: value ?? this.value);
  }
}
```

## Next Steps

- Learn about [Dependency Injection](../02-dependency-injection/README.md)
- Understand [State Management](../03-state-management/README.md)
- Explore [Feature Structure](../07-feature-structure/README.md)

## Examples in This Project

Study these files to see Clean Architecture in action:
- Counter feature: `lib/src/features/counter/`
- Service locator: `lib/src/core/di/service_locator.dart`
- App structure: `lib/src/app.dart`
