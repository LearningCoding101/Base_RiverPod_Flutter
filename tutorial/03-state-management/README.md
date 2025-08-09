# 🎯 State Management with Riverpod

## What is Riverpod?

Riverpod is a reactive caching and data-binding framework for Flutter. It's a complete rewrite of the Provider package to make it more robust and developer-friendly.

### Key Benefits:
- **Compile-time safety** - Catch errors at compile time, not runtime
- **No BuildContext dependency** - Can be used anywhere
- **Testability** - Easy to test and mock
- **Developer experience** - Great DevTools integration

## Our State Management Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│    Widgets      │───▶│   Providers     │───▶│   Use Cases     │
│                 │    │                 │    │                 │
│ - Screens       │    │ - State Notif.  │    │ - Business      │
│ - Components    │    │ - Async States  │    │   Logic         │
│ - UI Logic      │    │ - Caching       │    │ - Domain Layer  │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

## Provider Types

### 1. Provider
For simple, immutable values:

```dart
// Use case providers - inject from service locator
final getCounterUseCaseProvider = Provider<GetCounterUseCase>(
  (ref) => sl<GetCounterUseCase>(),
);

final incrementCounterUseCaseProvider = Provider<IncrementCounterUseCase>(
  (ref) => sl<IncrementCounterUseCase>(),
);
```

### 2. StateNotifierProvider
For complex state with mutations:

```dart
final counterProvider = StateNotifierProvider<CounterNotifier, AsyncValue<Counter>>(
  (ref) => CounterNotifier(
    ref.read(getCounterUseCaseProvider),
    ref.read(incrementCounterUseCaseProvider),
  ),
);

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
      final counter = await _getCounterUseCase();
      state = AsyncValue.data(counter);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}
```

### 3. FutureProvider
For simple async operations:

```dart
final userProvider = FutureProvider<User>((ref) async {
  final userRepository = ref.read(userRepositoryProvider);
  return userRepository.getCurrentUser();
});
```

### 4. StreamProvider
For reactive data streams:

```dart
final messagesProvider = StreamProvider<List<Message>>((ref) {
  final messageRepository = ref.read(messageRepositoryProvider);
  return messageRepository.getMessagesStream();
});
```

## AsyncValue Pattern

Handle loading, data, and error states elegantly:

```dart
// In the provider
class CounterNotifier extends StateNotifier<AsyncValue<Counter>> {
  CounterNotifier() : super(const AsyncValue.loading());

  Future<void> loadCounter() async {
    state = const AsyncValue.loading();
    try {
      final counter = await _getCounterUseCase();
      state = AsyncValue.data(counter);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}

// In the widget
Consumer(
  builder: (context, ref, child) {
    final asyncCounter = ref.watch(counterProvider);
    
    return asyncCounter.when(
      loading: () => const CircularProgressIndicator(),
      error: (error, stack) => Text('Error: $error'),
      data: (counter) => Text('Count: ${counter.value}'),
    );
  },
)
```

## Widget Integration

### 1. Consumer Widget
Rebuild when providers change:

```dart
class CounterScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter')),
      body: Consumer(
        builder: (context, ref, child) {
          final asyncCounter = ref.watch(counterProvider);
          
          return Center(
            child: asyncCounter.when(
              loading: () => const CircularProgressIndicator(),
              error: (error, stack) => Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: $error'),
                  ElevatedButton(
                    onPressed: () => ref.refresh(counterProvider),
                    child: const Text('Retry'),
                  ),
                ],
              ),
              data: (counter) => Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Counter: ${counter.value}'),
                  ElevatedButton(
                    onPressed: () => ref.read(counterProvider.notifier).increment(),
                    child: const Text('Increment'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
```

### 2. ConsumerWidget
Cleaner alternative to Consumer:

```dart
class CounterScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncCounter = ref.watch(counterProvider);
    
    return Scaffold(
      appBar: AppBar(title: const Text('Counter')),
      body: asyncCounter.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
        data: (counter) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Counter: ${counter.value}'),
              ElevatedButton(
                onPressed: () => ref.read(counterProvider.notifier).increment(),
                child: const Text('Increment'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

### 3. ConsumerStatefulWidget
For stateful widgets with Riverpod:

```dart
class CounterScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends ConsumerState<CounterScreen> {
  @override
  void initState() {
    super.initState();
    // Access ref in initState using ref.read()
    ref.read(counterProvider.notifier);
  }

  @override
  Widget build(BuildContext context) {
    final asyncCounter = ref.watch(counterProvider);
    
    return Scaffold(
      // Widget implementation
    );
  }
}
```

## Provider Dependencies

### Reading Other Providers

```dart
final userIdProvider = StateProvider<String?>((ref) => null);

final userProfileProvider = FutureProvider<UserProfile>((ref) async {
  final userId = ref.watch(userIdProvider);
  if (userId == null) throw Exception('No user ID');
  
  final userRepository = ref.read(userRepositoryProvider);
  return userRepository.getProfile(userId);
});

// Automatic refresh when userId changes
final userSettingsProvider = FutureProvider<UserSettings>((ref) async {
  final profile = await ref.watch(userProfileProvider.future);
  final settingsRepository = ref.read(settingsRepositoryProvider);
  return settingsRepository.getSettings(profile.id);
});
```

### Family Providers
Providers with parameters:

```dart
final todoProvider = FutureProvider.family<Todo, String>((ref, todoId) async {
  final todoRepository = ref.read(todoRepositoryProvider);
  return todoRepository.getTodo(todoId);
});

// Usage
Widget build(BuildContext context, WidgetRef ref) {
  final asyncTodo = ref.watch(todoProvider('todo-123'));
  return asyncTodo.when(
    loading: () => const CircularProgressIndicator(),
    error: (error, stack) => Text('Error: $error'),
    data: (todo) => TodoWidget(todo: todo),
  );
}
```

## Advanced Patterns

### 1. Combining Multiple Providers

```dart
final dashboardDataProvider = FutureProvider<DashboardData>((ref) async {
  // Wait for multiple providers
  final user = await ref.watch(userProvider.future);
  final notifications = await ref.watch(notificationsProvider.future);
  final tasks = await ref.watch(tasksProvider.future);
  
  return DashboardData(
    user: user,
    notifications: notifications,
    tasks: tasks,
  );
});
```

### 2. Provider Disposal

```dart
final apiClientProvider = Provider<ApiClient>((ref) {
  final client = ApiClient();
  
  // Dispose when provider is no longer used
  ref.onDispose(() {
    client.dispose();
  });
  
  return client;
});
```

### 3. Provider Overrides for Testing

```dart
void main() {
  testWidgets('counter increments', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          // Override provider for testing
          counterProvider.overrideWith(
            (ref) => MockCounterNotifier(),
          ),
        ],
        child: MyApp(),
      ),
    );
    
    // Test implementation
  });
}
```

## Error Handling

### 1. Global Error Handling

```dart
final errorLoggerProvider = Provider<ErrorLogger>((ref) => ErrorLogger());

class CounterNotifier extends StateNotifier<AsyncValue<Counter>> {
  final ErrorLogger _errorLogger;
  
  CounterNotifier(this._errorLogger) : super(const AsyncValue.loading());

  Future<void> increment() async {
    try {
      await _incrementCounterUseCase();
      final counter = await _getCounterUseCase();
      state = AsyncValue.data(counter);
    } catch (error, stackTrace) {
      _errorLogger.logError(error, stackTrace);
      state = AsyncValue.error(error, stackTrace);
    }
  }
}
```

### 2. Error Recovery

```dart
// In widget
asyncCounter.when(
  loading: () => const CircularProgressIndicator(),
  error: (error, stack) => ErrorWidget(
    error: error,
    onRetry: () => ref.refresh(counterProvider),
  ),
  data: (counter) => CounterDisplay(counter: counter),
)
```

## Provider Organization

### File Structure

```
lib/src/features/counter/presentation/providers/
├── counter_provider.dart        # Main state provider
├── counter_providers.dart       # Use case providers
└── counter_state.dart          # State classes (if needed)
```

### Provider Naming Conventions

```dart
// Use case providers (end with UseCaseProvider)
final getCounterUseCaseProvider = Provider<GetCounterUseCase>(...);
final incrementCounterUseCaseProvider = Provider<IncrementCounterUseCase>(...);

// State providers (end with Provider)
final counterProvider = StateNotifierProvider<CounterNotifier, AsyncValue<Counter>>(...);

// Simple state providers (end with StateProvider)
final selectedTabProvider = StateProvider<int>((ref) => 0);
```

## Best Practices

### 1. Keep Providers Focused
One provider per responsibility:

```dart
// Good: Focused providers
final userProvider = FutureProvider<User>(...);
final userPreferencesProvider = FutureProvider<Preferences>(...);
final userNotificationsProvider = StreamProvider<List<Notification>>(...);

// Bad: God provider
final userEverythingProvider = FutureProvider<UserEverything>(...);
```

### 2. Use AsyncValue for Async Operations
Always wrap async data in AsyncValue:

```dart
// Good
StateNotifierProvider<UserNotifier, AsyncValue<User>>

// Bad (no error/loading states)
StateNotifierProvider<UserNotifier, User?>
```

### 3. Separate Read and Watch
- Use `ref.read()` for one-time actions
- Use `ref.watch()` for reactive updates

```dart
// In event handlers (one-time)
onPressed: () => ref.read(counterProvider.notifier).increment(),

// In build method (reactive)
final asyncCounter = ref.watch(counterProvider);
```

### 4. Handle All AsyncValue States

```dart
// Always handle all states
asyncValue.when(
  loading: () => const LoadingWidget(),
  error: (error, stack) => ErrorWidget(error: error),
  data: (data) => DataWidget(data: data),
)

// Or use maybeWhen for default handling
asyncValue.maybeWhen(
  data: (data) => DataWidget(data: data),
  orElse: () => const LoadingWidget(),
)
```

## Testing State Management

### Testing Providers

```dart
void main() {
  late ProviderContainer container;
  late MockGetCounterUseCase mockGetCounterUseCase;
  late MockIncrementCounterUseCase mockIncrementCounterUseCase;

  setUp(() {
    mockGetCounterUseCase = MockGetCounterUseCase();
    mockIncrementCounterUseCase = MockIncrementCounterUseCase();
    
    container = ProviderContainer(
      overrides: [
        getCounterUseCaseProvider.overrideWithValue(mockGetCounterUseCase),
        incrementCounterUseCaseProvider.overrideWithValue(mockIncrementCounterUseCase),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  test('should load counter on initialization', () async {
    const expectedCounter = Counter(value: 5);
    when(() => mockGetCounterUseCase()).thenAnswer((_) async => expectedCounter);

    final notifier = container.read(counterProvider.notifier);
    await container.read(counterProvider.future);

    final state = container.read(counterProvider);
    expect(state.asData?.value, expectedCounter);
  });
}
```

## Next Steps

- Learn about [Design System](../04-design-system/README.md)
- Understand [Widget Architecture](../06-widget-architecture/README.md)
- Explore [Testing Strategy](../13-testing/README.md)
