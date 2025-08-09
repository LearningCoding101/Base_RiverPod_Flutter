# 🏆 Best Practices Guide

## Code Quality Standards

### 1. Dart & Flutter Best Practices

#### Naming Conventions

```dart
// Classes: PascalCase
class UserRepository {}
class CounterNotifier {}

// Variables & Functions: camelCase
final userName = 'John';
void loadUserData() {}

// Constants: camelCase with const
const maxRetryAttempts = 3;
const apiTimeout = Duration(seconds: 30);

// Private members: _prefixed
class _InternalWidget extends StatelessWidget {}
final _privateVariable = 'value';

// Files: snake_case
user_repository.dart
counter_screen.dart
app_constants.dart
```

#### Code Organization

```dart
// Good: Imports organized and grouped
// Standard library imports
import 'dart:async';
import 'dart:convert';

// Flutter imports
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Third-party imports
import 'package:riverpod/riverpod.dart';
import 'package:dio/dio.dart';

// Local imports
import 'package:mobile/src/core/constants/app_constants.dart';
import 'package:mobile/src/features/user/domain/entities/user.dart';
```

#### Constructor Conventions

```dart
// Good: Named parameters for clarity
class UserCard extends StatelessWidget {
  final User user;
  final VoidCallback? onTap;
  final bool isSelected;

  const UserCard({
    super.key,
    required this.user,
    this.onTap,
    this.isSelected = false,
  });
}

// Good: Short constructor with this.
class UserRepository {
  final ApiClient apiClient;
  final Database database;

  const UserRepository(this.apiClient, this.database);
}
```

#### Immutability & Equality

```dart
class User {
  final String id;
  final String name;
  final String email;

  const User({
    required this.id,
    required this.name,
    required this.email,
  });

  // Immutable updates
  User copyWith({
    String? id,
    String? name,
    String? email,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
    );
  }

  // Equality & hashCode
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          email == other.email;

  @override
  int get hashCode => Object.hash(id, name, email);

  @override
  String toString() => 'User(id: $id, name: $name, email: $email)';
}
```

### 2. Architecture Best Practices

#### Clean Architecture Principles

```dart
// ✅ Good: Domain depends on nothing
class GetUserUseCase {
  final UserRepository repository; // Depends on abstraction

  GetUserUseCase(this.repository);

  Future<User> call(String userId) {
    return repository.getUser(userId);
  }
}

// ❌ Bad: Domain depends on infrastructure
class GetUserUseCase {
  final ApiClient apiClient; // Direct dependency on infrastructure

  GetUserUseCase(this.apiClient);
}
```

#### Dependency Injection

```dart
// ✅ Good: Register dependencies by layer
void configureDependencies() {
  _registerDataSources();
  _registerRepositories();
  _registerUseCases();
}

void _registerDataSources() {
  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(sl<ApiClient>()),
  );
}

void _registerRepositories() {
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(
      remoteDataSource: sl<UserRemoteDataSource>(),
      localDataSource: sl<UserLocalDataSource>(),
    ),
  );
}

// ❌ Bad: Circular dependencies
sl.registerLazySingleton<ServiceA>(() => ServiceA(sl<ServiceB>()));
sl.registerLazySingleton<ServiceB>(() => ServiceB(sl<ServiceA>())); // Circular!
```

#### State Management

```dart
// ✅ Good: Handle all AsyncValue states
Widget build(BuildContext context, WidgetRef ref) {
  final asyncUser = ref.watch(userProvider);
  
  return asyncUser.when(
    loading: () => const LoadingWidget(),
    error: (error, stack) => ErrorWidget(
      error: error,
      onRetry: () => ref.refresh(userProvider),
    ),
    data: (user) => UserDisplayWidget(user: user),
  );
}

// ✅ Good: Separate concerns in providers
final userProvider = StateNotifierProvider<UserNotifier, AsyncValue<User>>(
  (ref) => UserNotifier(ref.read(getUserUseCaseProvider)),
);

// ❌ Bad: Business logic in widgets
class UserWidget extends StatelessWidget {
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () async {
        // ❌ Don't put business logic in widgets
        final response = await http.get('api/users');
        final user = User.fromJson(response.data);
        // More business logic...
      },
      child: Text('Load User'),
    );
  }
}
```

### 3. Error Handling

#### Custom Exceptions

```dart
// Domain layer exceptions
abstract class Failure {
  final String message;
  const Failure(this.message);
}

class UserNotFoundFailure extends Failure {
  const UserNotFoundFailure() : super('User not found');
}

class NetworkFailure extends Failure {
  const NetworkFailure() : super('Network connection failed');
}

// Use case error handling
class GetUserUseCase {
  final UserRepository repository;

  GetUserUseCase(this.repository);

  Future<User> call(String userId) async {
    if (userId.isEmpty) {
      throw const InvalidInputFailure('User ID cannot be empty');
    }

    try {
      return await repository.getUser(userId);
    } on NetworkException {
      throw const NetworkFailure();
    } on UserNotFoundException {
      throw const UserNotFoundFailure();
    }
  }
}
```

#### Error Recovery

```dart
// Repository layer error handling with fallback
class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;
  final UserLocalDataSource localDataSource;

  @override
  Future<User> getUser(String userId) async {
    try {
      final user = await remoteDataSource.getUser(userId);
      // Cache for offline access
      await localDataSource.saveUser(user);
      return user.toEntity();
    } catch (e) {
      // Fallback to cached data
      try {
        final cachedUser = await localDataSource.getUser(userId);
        return cachedUser.toEntity();
      } catch (cacheError) {
        throw UserNotFoundFailure();
      }
    }
  }
}
```

### 4. Performance Best Practices

#### Widget Performance

```dart
// ✅ Good: Use const constructors
class UserCard extends StatelessWidget {
  final User user;

  const UserCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          // ✅ Good: Const widgets
          const SizedBox(height: 8),
          Text(user.name),
          const Divider(), // Const when possible
        ],
      ),
    );
  }
}

// ✅ Good: Extract static widgets
class UserList extends StatelessWidget {
  final List<User> users;

  const UserList({super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: users.length,
      itemBuilder: (context, index) {
        return UserCard(user: users[index]);
      },
    );
  }
}

// ❌ Bad: Rebuilding expensive widgets
class UserList extends StatelessWidget {
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) {
        return Card(
          child: Column(
            children: [
              // ❌ Creates new widget every rebuild
              Container(
                height: 100,
                decoration: BoxDecoration(
                  gradient: LinearGradient(...), // Expensive!
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
```

#### State Management Performance

```dart
// ✅ Good: Selective watching
class UserScreen extends ConsumerWidget {
  Widget build(BuildContext context, WidgetRef ref) {
    // Only rebuild when user name changes
    final userName = ref.watch(userProvider.select((user) => user.name));
    
    return Text(userName);
  }
}

// ✅ Good: Separate providers for different data
final userNameProvider = Provider((ref) {
  return ref.watch(userProvider.select((user) => user.name));
});

final userEmailProvider = Provider((ref) {
  return ref.watch(userProvider.select((user) => user.email));
});

// ❌ Bad: Watching entire object when only need part
class UserScreen extends ConsumerWidget {
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider); // Rebuilds for any user change
    
    return Text(user.name); // Only need name
  }
}
```

#### Memory Management

```dart
// ✅ Good: Dispose resources
class ApiClient {
  final Dio _dio;

  ApiClient() : _dio = Dio();

  void dispose() {
    _dio.close();
  }
}

// In provider
final apiClientProvider = Provider<ApiClient>((ref) {
  final client = ApiClient();
  ref.onDispose(() => client.dispose());
  return client;
});

// ✅ Good: Use object pooling for expensive objects
class ImageCache {
  static final Map<String, Image> _cache = {};
  static const int _maxCacheSize = 100;

  static Image getImage(String url) {
    if (_cache.containsKey(url)) {
      return _cache[url]!;
    }

    if (_cache.length >= _maxCacheSize) {
      _cache.remove(_cache.keys.first);
    }

    final image = Image.network(url);
    _cache[url] = image;
    return image;
  }
}
```

### 5. Testing Best Practices

#### Unit Testing

```dart
// ✅ Good: Test structure with AAA pattern
void main() {
  group('GetUserUseCase', () {
    late MockUserRepository mockRepository;
    late GetUserUseCase useCase;

    setUp(() {
      mockRepository = MockUserRepository();
      useCase = GetUserUseCase(mockRepository);
    });

    test('should return user when repository returns user', () async {
      // Arrange
      const userId = 'user123';
      const expectedUser = User(id: userId, name: 'John', email: 'john@example.com');
      when(() => mockRepository.getUser(userId))
          .thenAnswer((_) async => expectedUser);

      // Act
      final result = await useCase(userId);

      // Assert
      expect(result, expectedUser);
      verify(() => mockRepository.getUser(userId)).called(1);
    });

    test('should throw UserNotFoundFailure when user does not exist', () async {
      // Arrange
      const userId = 'nonexistent';
      when(() => mockRepository.getUser(userId))
          .thenThrow(UserNotFoundException());

      // Act & Assert
      expect(
        () => useCase(userId),
        throwsA(isA<UserNotFoundFailure>()),
      );
    });
  });
}
```

#### Widget Testing

```dart
void main() {
  group('UserCard', () {
    testWidgets('should display user name and email', (tester) async {
      // Arrange
      const user = User(
        id: '1',
        name: 'John Doe',
        email: 'john@example.com',
      );

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UserCard(user: user),
          ),
        ),
      );

      // Assert
      expect(find.text('John Doe'), findsOneWidget);
      expect(find.text('john@example.com'), findsOneWidget);
    });

    testWidgets('should call onTap when tapped', (tester) async {
      // Arrange
      const user = User(id: '1', name: 'John', email: 'john@example.com');
      var tapped = false;

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UserCard(
              user: user,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(UserCard));
      await tester.pump();

      // Assert
      expect(tapped, isTrue);
    });
  });
}
```

#### Provider Testing

```dart
void main() {
  group('UserNotifier', () {
    late MockGetUserUseCase mockGetUserUseCase;
    late ProviderContainer container;

    setUp(() {
      mockGetUserUseCase = MockGetUserUseCase();
      container = ProviderContainer(
        overrides: [
          getUserUseCaseProvider.overrideWithValue(mockGetUserUseCase),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('should load user on initialization', () async {
      // Arrange
      const expectedUser = User(id: '1', name: 'John', email: 'john@example.com');
      when(() => mockGetUserUseCase('1'))
          .thenAnswer((_) async => expectedUser);

      // Act
      final notifier = container.read(userProvider('1').notifier);
      await container.read(userProvider('1').future);

      // Assert
      final state = container.read(userProvider('1'));
      expect(state.asData?.value, expectedUser);
    });
  });
}
```

### 6. Security Best Practices

#### API Security

```dart
// ✅ Good: Secure API client configuration
class ApiClient {
  final Dio _dio;

  ApiClient() : _dio = Dio() {
    _dio.options.connectTimeout = const Duration(seconds: 10);
    _dio.options.receiveTimeout = const Duration(seconds: 10);
    
    // Add auth interceptor
    _dio.interceptors.add(AuthInterceptor());
    
    // Add certificate pinning in production
    if (kReleaseMode) {
      (_dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate = (client) {
        client.badCertificateCallback = (cert, host, port) {
          // Implement certificate pinning
          return _validateCertificate(cert, host);
        };
        return client;
      };
    }
  }
}

// ✅ Good: Secure storage for sensitive data
class SecureStorage {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: IOSAccessibility.first_unlock_this_device,
    ),
  );

  static Future<void> storeToken(String token) async {
    await _storage.write(key: 'auth_token', value: token);
  }

  static Future<String?> getToken() async {
    return await _storage.read(key: 'auth_token');
  }
}
```

#### Input Validation

```dart
// ✅ Good: Validate inputs at domain layer
class CreateUserUseCase {
  final UserRepository repository;

  CreateUserUseCase(this.repository);

  Future<User> call(CreateUserRequest request) async {
    // Validate input
    if (request.email.isEmpty || !_isValidEmail(request.email)) {
      throw const InvalidEmailFailure('Please enter a valid email address');
    }

    if (request.password.length < 8) {
      throw const WeakPasswordFailure('Password must be at least 8 characters');
    }

    // Sanitize input
    final sanitizedRequest = request.copyWith(
      name: _sanitizeString(request.name),
      email: request.email.toLowerCase().trim(),
    );

    return repository.createUser(sanitizedRequest);
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  String _sanitizeString(String input) {
    return input.trim().replaceAll(RegExp(r'[<>]'), '');
  }
}
```

### 7. Documentation Best Practices

#### Code Documentation

```dart
/// Repository for managing user data.
/// 
/// This repository handles user CRUD operations and provides
/// both remote and local data access through data sources.
/// 
/// Example:
/// ```dart
/// final repository = sl<UserRepository>();
/// final user = await repository.getUser('user123');
/// ```
abstract class UserRepository {
  /// Retrieves a user by their unique identifier.
  /// 
  /// Throws [UserNotFoundFailure] if user doesn't exist.
  /// Throws [NetworkFailure] if network request fails.
  Future<User> getUser(String userId);

  /// Creates a new user with the provided data.
  /// 
  /// The [userData] must contain valid name and email.
  /// Returns the created user with generated ID.
  Future<User> createUser(CreateUserRequest userData);
}

/// Use case for retrieving user information.
/// 
/// This use case encapsulates the business logic for getting
/// a user, including validation and error handling.
class GetUserUseCase {
  final UserRepository _repository;

  /// Creates a new instance with the required [repository].
  const GetUserUseCase(this._repository);

  /// Retrieves a user by [userId].
  /// 
  /// Validates that [userId] is not empty before making the request.
  /// 
  /// Throws [InvalidInputFailure] if [userId] is empty.
  /// Throws [UserNotFoundFailure] if user doesn't exist.
  /// Throws [NetworkFailure] if network request fails.
  Future<User> call(String userId) async {
    if (userId.isEmpty) {
      throw const InvalidInputFailure('User ID cannot be empty');
    }

    return await _repository.getUser(userId);
  }
}
```

#### README Documentation

```markdown
# Feature Name

Brief description of what this feature does.

## Architecture

This feature follows Clean Architecture with three layers:

- **Domain**: Business logic and entities
- **Data**: Repository implementations and data sources  
- **Presentation**: UI components and state management

## Usage

```dart
// Example of how to use this feature
final user = await sl<GetUserUseCase>()('user123');
```

## Dependencies

- `dio`: HTTP client for API calls
- `hive`: Local storage for caching

## Testing

Run tests for this feature:

```bash
flutter test test/features/user/
```
```

### 8. Git Best Practices

#### Commit Messages

```bash
# ✅ Good: Clear, descriptive commit messages
feat: add user profile screen with avatar upload
fix: resolve memory leak in image cache
refactor: extract user validation to separate use case
docs: update API integration guide
test: add unit tests for user repository

# ❌ Bad: Vague commit messages
fix bug
update stuff
changes
wip
```

#### Branch Strategy

```bash
# Feature branches
git checkout -b feature/user-profile
git checkout -b feature/payment-integration

# Bug fix branches
git checkout -b fix/memory-leak-images
git checkout -b fix/login-validation

# Hotfix branches
git checkout -b hotfix/critical-security-patch
```

#### Pull Request Guidelines

1. **Descriptive Title**: Clear what the PR does
2. **Detailed Description**: Explain the changes and why
3. **Testing**: Include test results and coverage
4. **Screenshots**: For UI changes
5. **Breaking Changes**: Document any breaking changes

### 9. Performance Monitoring

#### Logging

```dart
// ✅ Good: Structured logging
class Logger {
  static void info(String message, {Map<String, dynamic>? extra}) {
    log('INFO: $message', extra: extra);
  }

  static void error(String message, {Object? error, StackTrace? stackTrace}) {
    log('ERROR: $message', error: error, stackTrace: stackTrace);
  }

  static void performance(String operation, Duration duration) {
    log('PERF: $operation took ${duration.inMilliseconds}ms');
  }
}

// Usage in repositories
class UserRepositoryImpl implements UserRepository {
  @override
  Future<User> getUser(String userId) async {
    final stopwatch = Stopwatch()..start();
    
    try {
      Logger.info('Getting user', extra: {'userId': userId});
      final user = await _remoteDataSource.getUser(userId);
      
      Logger.performance('getUser', stopwatch.elapsed);
      return user.toEntity();
    } catch (error, stackTrace) {
      Logger.error('Failed to get user', error: error, stackTrace: stackTrace);
      rethrow;
    }
  }
}
```

#### Analytics

```dart
// ✅ Good: Track user interactions
class AnalyticsService {
  static void trackEvent(String eventName, {Map<String, dynamic>? parameters}) {
    // Send to analytics service
    FirebaseAnalytics.instance.logEvent(
      name: eventName,
      parameters: parameters,
    );
  }

  static void trackScreenView(String screenName) {
    FirebaseAnalytics.instance.logScreenView(screenName: screenName);
  }
}

// Usage in screens
class UserProfileScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Track screen view
    AnalyticsService.trackScreenView('user_profile');
    
    return Scaffold(
      // Screen content
    );
  }
}
```

## Code Review Checklist

### Architecture
- [ ] Follows Clean Architecture principles
- [ ] Dependencies point in the correct direction
- [ ] No business logic in presentation layer
- [ ] Use cases are focused and single-purpose

### Code Quality
- [ ] Follows Dart style guidelines
- [ ] Proper error handling and validation
- [ ] Appropriate use of const constructors
- [ ] Meaningful variable and function names

### Performance
- [ ] No unnecessary rebuilds
- [ ] Proper use of keys in lists
- [ ] Efficient state management
- [ ] Memory leaks prevented

### Testing
- [ ] Unit tests for business logic
- [ ] Widget tests for UI components
- [ ] Good test coverage (>80%)
- [ ] Tests are readable and maintainable

### Security
- [ ] Input validation implemented
- [ ] Sensitive data properly stored
- [ ] API calls are secure
- [ ] No hardcoded secrets

### Documentation
- [ ] Public APIs documented
- [ ] README updated if needed
- [ ] Complex logic explained
- [ ] Examples provided where helpful

Remember: These are guidelines, not rigid rules. Use judgment and consider the specific context of your changes.

## Next Steps

- Review [Testing Strategy](../13-testing/README.md) for comprehensive testing approaches
- Study [Performance](../17-performance/README.md) optimization techniques
- Learn about [Deployment](../18-deployment/README.md) best practices
