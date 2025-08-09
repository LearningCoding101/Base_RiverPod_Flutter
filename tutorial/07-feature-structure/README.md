# 🏢 Feature Structure Guide

## Feature-Based Architecture

Our project organizes code by features rather than by technical layers. Each feature is a self-contained module that implements a specific business capability using Clean Architecture principles.

## Feature Structure

```
lib/src/features/feature_name/
├── data/                           # Data Access Layer
│   ├── datasources/               # External data sources
│   │   ├── feature_local_datasource.dart
│   │   ├── feature_remote_datasource.dart
│   │   └── feature_datasource_impl.dart
│   ├── models/                    # Data Transfer Objects
│   │   ├── feature_model.dart
│   │   └── feature_response_model.dart
│   └── repositories/              # Repository Implementations
│       └── feature_repository_impl.dart
│
├── domain/                        # Business Logic Layer
│   ├── entities/                  # Business Objects
│   │   └── feature_entity.dart
│   ├── repositories/              # Repository Contracts
│   │   └── feature_repository.dart
│   └── usecases/                  # Business Operations
│       ├── get_feature_usecase.dart
│       ├── create_feature_usecase.dart
│       └── update_feature_usecase.dart
│
└── presentation/                  # UI Layer
    ├── providers/                 # State Management
    │   ├── feature_provider.dart
    │   └── feature_providers.dart
    ├── view/                      # Screens/Pages
    │   ├── feature_screen.dart
    │   └── feature_detail_screen.dart
    └── widgets/                   # Feature-specific Widgets
        ├── feature_card.dart
        ├── feature_list.dart
        └── feature_form.dart
```

## Layer Responsibilities

### 1. Data Layer (`data/`)

Handles all external data sources and implements repository contracts.

#### DataSources (`datasources/`)
- **Local DataSource**: Local storage, cache, database
- **Remote DataSource**: API calls, network requests
- **Implementation**: Concrete implementations of data access

```dart
// Local DataSource Interface
abstract class CounterLocalDataSource {
  Future<CounterModel> getCounter();
  Future<void> saveCounter(CounterModel counter);
}

// Local DataSource Implementation
class CounterLocalDataSourceImpl implements CounterLocalDataSource {
  final SharedPreferences prefs;
  
  CounterLocalDataSourceImpl(this.prefs);

  @override
  Future<CounterModel> getCounter() async {
    final value = prefs.getInt('counter') ?? 0;
    return CounterModel(value: value);
  }

  @override
  Future<void> saveCounter(CounterModel counter) async {
    await prefs.setInt('counter', counter.value);
  }
}
```

#### Models (`models/`)
- **Data Transfer Objects**: JSON serializable classes
- **API Response Models**: Match external API structure
- **Conversion Methods**: To/from domain entities

```dart
import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/counter.dart';

part 'counter_model.g.dart';

@JsonSerializable()
class CounterModel {
  final int value;
  final DateTime? lastUpdated;

  const CounterModel({
    required this.value,
    this.lastUpdated,
  });

  // JSON serialization
  factory CounterModel.fromJson(Map<String, dynamic> json) =>
      _$CounterModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$CounterModelToJson(this);

  // Convert to domain entity
  Counter toEntity() => Counter(value: value);

  // Create from domain entity
  factory CounterModel.fromEntity(Counter entity) => CounterModel(
    value: entity.value,
    lastUpdated: DateTime.now(),
  );
}
```

#### Repositories (`repositories/`)
- **Repository Implementation**: Implements domain repository contracts
- **Data Source Coordination**: Combines local and remote data sources
- **Error Handling**: Converts data layer errors to domain failures

```dart
class CounterRepositoryImpl implements CounterRepository {
  final CounterLocalDataSource localDataSource;
  final CounterRemoteDataSource remoteDataSource;

  CounterRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Counter> getCounter() async {
    try {
      // Try local first
      final localCounter = await localDataSource.getCounter();
      return localCounter.toEntity();
    } catch (e) {
      // Fallback to remote
      final remoteCounter = await remoteDataSource.getCounter();
      // Cache locally
      await localDataSource.saveCounter(remoteCounter);
      return remoteCounter.toEntity();
    }
  }

  @override
  Future<void> incrementCounter() async {
    final current = await getCounter();
    final incremented = Counter(value: current.value + 1);
    final model = CounterModel.fromEntity(incremented);
    
    // Save locally
    await localDataSource.saveCounter(model);
    
    // Sync with remote
    try {
      await remoteDataSource.updateCounter(model);
    } catch (e) {
      // Handle sync failure (queue for later, etc.)
      print('Sync failed: $e');
    }
  }
}
```

### 2. Domain Layer (`domain/`)

Contains pure business logic, independent of external dependencies.

#### Entities (`entities/`)
- **Business Objects**: Core data structures
- **Domain Rules**: Business validation and logic
- **Immutable**: Using const constructors and copyWith

```dart
class Counter {
  final int value;

  const Counter({required this.value});

  // Business rules
  bool get isEven => value % 2 == 0;
  bool get isPositive => value > 0;
  
  // Validation
  bool get isValid => value >= 0;

  // Immutable updates
  Counter copyWith({int? value}) {
    return Counter(value: value ?? this.value);
  }

  Counter increment() => Counter(value: value + 1);
  Counter decrement() => Counter(value: value - 1);
  Counter reset() => const Counter(value: 0);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Counter && runtimeType == other.runtimeType && value == other.value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'Counter(value: $value)';
}
```

#### Repositories (`repositories/`)
- **Contracts**: Abstract interfaces for data access
- **No Implementation**: Only method signatures
- **Domain-Focused**: Return domain entities, not models

```dart
abstract class CounterRepository {
  Future<Counter> getCounter();
  Future<void> incrementCounter();
  Future<void> decrementCounter();
  Future<void> resetCounter();
  Stream<Counter> watchCounter();
}
```

#### UseCases (`usecases/`)
- **Single Responsibility**: One business operation per use case
- **Business Logic**: Orchestrates entities and repositories
- **Input Validation**: Validates business rules

```dart
class IncrementCounterUseCase {
  final CounterRepository repository;

  IncrementCounterUseCase(this.repository);

  Future<void> call() async {
    final current = await repository.getCounter();
    
    // Business validation
    if (current.value >= 1000) {
      throw CounterLimitExceededException('Counter cannot exceed 1000');
    }
    
    await repository.incrementCounter();
  }
}

class GetCounterUseCase {
  final CounterRepository repository;

  GetCounterUseCase(this.repository);

  Future<Counter> call() async {
    final counter = await repository.getCounter();
    
    // Business validation
    if (!counter.isValid) {
      throw InvalidCounterException('Counter value is invalid');
    }
    
    return counter;
  }
}

// Complex use case with multiple operations
class ResetCounterWithBackupUseCase {
  final CounterRepository repository;
  final BackupRepository backupRepository;

  ResetCounterWithBackupUseCase({
    required this.repository,
    required this.backupRepository,
  });

  Future<void> call() async {
    // Get current value
    final current = await repository.getCounter();
    
    // Create backup
    await backupRepository.saveBackup(current);
    
    // Reset counter
    await repository.resetCounter();
  }
}
```

### 3. Presentation Layer (`presentation/`)

Handles UI, user interactions, and state management.

#### Providers (`providers/`)
- **State Management**: Riverpod providers for state
- **Use Case Integration**: Inject use cases from service locator
- **UI State**: Loading, error, and success states

```dart
// Use case providers
final getCounterUseCaseProvider = Provider<GetCounterUseCase>(
  (ref) => sl<GetCounterUseCase>(),
);

final incrementCounterUseCaseProvider = Provider<IncrementCounterUseCase>(
  (ref) => sl<IncrementCounterUseCase>(),
);

// State notifier for complex state
class CounterNotifier extends StateNotifier<AsyncValue<Counter>> {
  final GetCounterUseCase _getCounterUseCase;
  final IncrementCounterUseCase _incrementCounterUseCase;

  CounterNotifier(
    this._getCounterUseCase,
    this._incrementCounterUseCase,
  ) : super(const AsyncValue.loading()) {
    _loadCounter();
  }

  Future<void> _loadCounter() async {
    try {
      final counter = await _getCounterUseCase();
      state = AsyncValue.data(counter);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> increment() async {
    state = const AsyncValue.loading();
    try {
      await _incrementCounterUseCase();
      await _loadCounter();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  void refresh() => _loadCounter();
}

// Main provider
final counterProvider = StateNotifierProvider<CounterNotifier, AsyncValue<Counter>>(
  (ref) => CounterNotifier(
    ref.read(getCounterUseCaseProvider),
    ref.read(incrementCounterUseCaseProvider),
  ),
);
```

#### Views (`view/`)
- **Screens**: Full-page widgets
- **Navigation**: Handle routing and navigation
- **Layout**: Overall page structure

```dart
class CounterScreen extends ConsumerWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncCounter = ref.watch(counterProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter'),
        actions: [
          IconButton(
            onPressed: () => ref.refresh(counterProvider),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: asyncCounter.when(
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error,
                size: AppSizes.iconXl,
                color: AppColors.error,
              ),
              SizedBox(height: AppSizes.spacing16),
              Text(
                'Error: $error',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.error,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppSizes.spacing16),
              AppButton(
                text: 'Retry',
                onPressed: () => ref.refresh(counterProvider),
              ),
            ],
          ),
        ),
        data: (counter) => _buildCounterContent(context, ref, counter),
      ),
    );
  }

  Widget _buildCounterContent(BuildContext context, WidgetRef ref, Counter counter) {
    return Padding(
      padding: EdgeInsets.all(AppSizes.paddingLg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CounterDisplay(counter: counter),
          SizedBox(height: AppSizes.spacing32),
          CounterControls(
            onIncrement: () => ref.read(counterProvider.notifier).increment(),
            onReset: () => ref.read(counterProvider.notifier).reset(),
          ),
        ],
      ),
    );
  }
}
```

#### Widgets (`widgets/`)
- **Feature Components**: Reusable widgets specific to the feature
- **Composition**: Combine smaller widgets into larger components
- **Props**: Accept data through constructor parameters

```dart
class CounterDisplay extends StatelessWidget {
  final Counter counter;

  const CounterDisplay({
    super.key,
    required this.counter,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          Text(
            'Current Count',
            style: AppTextStyles.titleMedium.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: AppSizes.spacing8),
          Text(
            '${counter.value}',
            style: AppTextStyles.displayLarge.copyWith(
              color: AppColors.primary,
              fontWeight: AppTextStyles.bold,
            ),
          ),
          SizedBox(height: AppSizes.spacing8),
          _buildCounterInfo(counter),
        ],
      ),
    );
  }

  Widget _buildCounterInfo(Counter counter) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _InfoChip(
          label: 'Even',
          value: counter.isEven,
          icon: Icons.looks_two,
        ),
        _InfoChip(
          label: 'Positive',
          value: counter.isPositive,
          icon: Icons.trending_up,
        ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final bool value;
  final IconData icon;

  const _InfoChip({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSizes.paddingSm,
        vertical: AppSizes.paddingXs,
      ),
      decoration: BoxDecoration(
        color: value ? AppColors.success : AppColors.neutral90,
        borderRadius: BorderRadius.circular(AppSizes.radiusSm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: AppSizes.iconSm,
            color: value ? AppColors.onPrimary : AppColors.neutral20,
          ),
          SizedBox(width: AppSizes.spacing4),
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: value ? AppColors.onPrimary : AppColors.neutral20,
            ),
          ),
        ],
      ),
    );
  }
}
```

## Creating New Features

### Step 1: Create Directory Structure

```bash
# Create feature directories
mkdir -p lib/src/features/my_feature/{data/{datasources,models,repositories},domain/{entities,repositories,usecases},presentation/{providers,view,widgets}}
```

### Step 2: Implement Domain Layer (Start Here)

1. **Define Entity**:
```dart
// lib/src/features/my_feature/domain/entities/my_entity.dart
class MyEntity {
  final String id;
  final String name;
  final DateTime createdAt;

  const MyEntity({
    required this.id,
    required this.name,
    required this.createdAt,
  });

  // Add business logic, validation, copyWith, etc.
}
```

2. **Define Repository Contract**:
```dart
// lib/src/features/my_feature/domain/repositories/my_repository.dart
abstract class MyRepository {
  Future<List<MyEntity>> getItems();
  Future<MyEntity> getItemById(String id);
  Future<void> createItem(MyEntity item);
  Future<void> updateItem(MyEntity item);
  Future<void> deleteItem(String id);
}
```

3. **Create Use Cases**:
```dart
// lib/src/features/my_feature/domain/usecases/get_items_usecase.dart
class GetItemsUseCase {
  final MyRepository repository;

  GetItemsUseCase(this.repository);

  Future<List<MyEntity>> call() {
    return repository.getItems();
  }
}
```

### Step 3: Implement Data Layer

1. **Create Models**:
```dart
// lib/src/features/my_feature/data/models/my_model.dart
@JsonSerializable()
class MyModel {
  final String id;
  final String name;
  final String createdAt;

  const MyModel({
    required this.id,
    required this.name,
    required this.createdAt,
  });

  factory MyModel.fromJson(Map<String, dynamic> json) =>
      _$MyModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$MyModelToJson(this);

  MyEntity toEntity() => MyEntity(
    id: id,
    name: name,
    createdAt: DateTime.parse(createdAt),
  );

  factory MyModel.fromEntity(MyEntity entity) => MyModel(
    id: entity.id,
    name: entity.name,
    createdAt: entity.createdAt.toIso8601String(),
  );
}
```

2. **Create Data Sources**:
```dart
// lib/src/features/my_feature/data/datasources/my_remote_datasource.dart
abstract class MyRemoteDataSource {
  Future<List<MyModel>> getItems();
  Future<MyModel> getItemById(String id);
  Future<void> createItem(MyModel item);
}

class MyRemoteDataSourceImpl implements MyRemoteDataSource {
  final Dio dio;

  MyRemoteDataSourceImpl(this.dio);

  @override
  Future<List<MyModel>> getItems() async {
    final response = await dio.get('/api/items');
    final List<dynamic> data = response.data;
    return data.map((json) => MyModel.fromJson(json)).toList();
  }

  // Implement other methods...
}
```

3. **Implement Repository**:
```dart
// lib/src/features/my_feature/data/repositories/my_repository_impl.dart
class MyRepositoryImpl implements MyRepository {
  final MyRemoteDataSource remoteDataSource;
  final MyLocalDataSource localDataSource;

  MyRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<MyEntity>> getItems() async {
    try {
      final models = await remoteDataSource.getItems();
      await localDataSource.cacheItems(models);
      return models.map((model) => model.toEntity()).toList();
    } catch (e) {
      // Fallback to cached data
      final cachedModels = await localDataSource.getCachedItems();
      return cachedModels.map((model) => model.toEntity()).toList();
    }
  }

  // Implement other methods...
}
```

### Step 4: Register Dependencies

Add to `service_locator.dart`:

```dart
static final Map<String, void Function()> _dependencyMap = {
  // Existing dependencies...
  
  // My Feature Data Sources
  'MyRemoteDataSource': () => sl.registerLazySingleton<MyRemoteDataSource>(
    () => MyRemoteDataSourceImpl(sl<Dio>()),
  ),
  
  'MyLocalDataSource': () => sl.registerLazySingleton<MyLocalDataSource>(
    () => MyLocalDataSourceImpl(sl<Database>()),
  ),

  // My Feature Repository
  'MyRepository': () => sl.registerLazySingleton<MyRepository>(
    () => MyRepositoryImpl(
      remoteDataSource: sl<MyRemoteDataSource>(),
      localDataSource: sl<MyLocalDataSource>(),
    ),
  ),

  // My Feature Use Cases
  'GetItemsUseCase': () => sl.registerLazySingleton<GetItemsUseCase>(
    () => GetItemsUseCase(sl<MyRepository>()),
  ),
  
  'CreateItemUseCase': () => sl.registerLazySingleton<CreateItemUseCase>(
    () => CreateItemUseCase(sl<MyRepository>()),
  ),
};
```

### Step 5: Implement Presentation Layer

1. **Create Providers**:
```dart
// lib/src/features/my_feature/presentation/providers/my_providers.dart
final getItemsUseCaseProvider = Provider<GetItemsUseCase>(
  (ref) => sl<GetItemsUseCase>(),
);

final createItemUseCaseProvider = Provider<CreateItemUseCase>(
  (ref) => sl<CreateItemUseCase>(),
);

// lib/src/features/my_feature/presentation/providers/my_provider.dart
final myItemsProvider = StateNotifierProvider<MyItemsNotifier, AsyncValue<List<MyEntity>>>(
  (ref) => MyItemsNotifier(
    ref.read(getItemsUseCaseProvider),
    ref.read(createItemUseCaseProvider),
  ),
);

class MyItemsNotifier extends StateNotifier<AsyncValue<List<MyEntity>>> {
  final GetItemsUseCase _getItemsUseCase;
  final CreateItemUseCase _createItemUseCase;

  MyItemsNotifier(
    this._getItemsUseCase,
    this._createItemUseCase,
  ) : super(const AsyncValue.loading()) {
    loadItems();
  }

  Future<void> loadItems() async {
    state = const AsyncValue.loading();
    try {
      final items = await _getItemsUseCase();
      state = AsyncValue.data(items);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> createItem(MyEntity item) async {
    try {
      await _createItemUseCase(item);
      await loadItems(); // Refresh list
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}
```

2. **Create Screens and Widgets**:
```dart
// lib/src/features/my_feature/presentation/view/my_screen.dart
class MyScreen extends ConsumerWidget {
  const MyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncItems = ref.watch(myItemsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My Feature')),
      body: asyncItems.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => ErrorWidget(error: error),
        data: (items) => MyItemsList(items: items),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  // Implementation details...
}
```

### Step 6: Add Navigation

Update `app_routes.dart`:

```dart
class AppRoutes {
  // Existing routes...
  static const String myFeature = '/my-feature';

  static void navigateToMyFeature(BuildContext context) {
    Navigator.pushNamed(context, myFeature);
  }

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Existing routes...
      case myFeature:
        return MaterialPageRoute(
          builder: (_) => const MyScreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const NotFoundScreen(),
          settings: settings,
        );
    }
  }
}
```

## Best Practices

### 1. Feature Independence
- Each feature should be self-contained
- Minimize dependencies between features
- Share common code through the `core` module

### 2. Consistent Naming
- Use feature name as prefix: `CounterEntity`, `CounterRepository`, etc.
- Follow established patterns across all features
- Use descriptive names for use cases: `GetUserProfileUseCase`

### 3. Error Handling
- Handle errors at each layer appropriately
- Use custom exceptions for business logic errors
- Provide meaningful error messages to users

### 4. Testing Strategy
- Test each layer independently
- Mock dependencies for unit tests
- Use integration tests for complete feature flows

## Next Steps

- Learn about [Data Layer](../08-data-layer/README.md) patterns
- Understand [Domain Layer](../09-domain-layer/README.md) best practices
- Master [Presentation Layer](../10-presentation-layer/README.md) techniques
- Review [Testing Strategy](../13-testing/README.md) for features
