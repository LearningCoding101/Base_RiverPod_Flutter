// Clean Architecture Demo - Entry Point

// CENTRAL SERVICE LOCATOR SYSTEM
//
// All dependencies are registered in one place: lib/src/core/di/service_locator.dart
//
// How it works:
// 1. Register all dependencies in configureDependencies()
// 2. Use sl<Type>() to get dependencies anywhere in the app
// 3. Riverpod providers automatically inject dependencies from service locator
//
// Example:
// final repository = sl<CounterRepository>(); // Gets pre-configured instance

// CENTRAL ROUTE MANAGEMENT
//
// All routes are managed in: lib/src/core/navigation/app_routes.dart
//
// Features:
// 1. Define route constants in one place
// 2. Type-safe navigation methods
// 3. Centralized route configuration
//
// Example:
// AppRoutes.navigateToCounter(context); // Type-safe navigation

// CLEAN ARCHITECTURE LAYERS
//
// Domain Layer (Business Logic):
// - entities/: Core business objects (Counter)
// - repositories/: Abstract interfaces (CounterRepository)
// - usecases/: Business operations (GetCounterUseCase, IncrementCounterUseCase)
//
// Data Layer (Data Access):
// - datasources/: Data access logic (CounterLocalDataSource)
// - repositories/: Implementation of domain interfaces (CounterRepositoryImpl)
//
// Presentation Layer (UI):
// - providers/: State management with Riverpod (CounterNotifier)
// - view/: Screen widgets (CounterScreen)
// - widgets/: Reusable UI components (CounterDisplayWidget)

// DEPENDENCY INJECTION FLOW
//
// 1. main.dart calls configureDependencies()
// 2. Service locator registers all dependencies
// 3. Riverpod providers get dependencies via sl<Type>()
// 4. UI widgets consume providers
//
// Auto-injection through constructors:
// - Use cases get repositories via constructor: GetCounterUseCase(repository)
// - Repository gets data sources via constructor: CounterRepositoryImpl(dataSource)
// - Providers get use cases via constructor: CounterNotifier(getUseCase, incrementUseCase)

export 'app.dart';
export 'core/di/service_locator.dart';
export 'core/navigation/app_routes.dart';
