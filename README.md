# 📱 Mobile - Flutter Clean Architecture Project

A comprehensive Flutter application built with Clean Architecture, demonstrating best practices for scalable, maintainable, and testable mobile development.

## 🎯 Project Overview

This project showcases a complete implementation of Clean Architecture in Flutter, featuring:

- **Clean Architecture** with clear separation of concerns
- **Dependency Injection** using GetIt service locator
- **State Management** with Riverpod and reactive patterns
- **Design System** with centralized theming and constants
- **Type-Safe Navigation** with centralized route management
- **Comprehensive Testing** strategy across all layers
- **Performance Optimization** and best practices

## 🏗️ Architecture

```
┌─────────────────────────────────────┐
│           Presentation              │ ← Riverpod, Widgets, Screens
├─────────────────────────────────────┤
│            Domain                   │ ← Use Cases, Entities, Contracts
├─────────────────────────────────────┤
│             Data                    │ ← Repositories, APIs, Storage
└─────────────────────────────────────┘
```

### Key Components

- **Service Locator**: Centralized dependency injection with GetIt
- **Provider System**: Reactive state management with Riverpod
- **Design System**: Consistent UI with Material Design 3
- **Feature Modules**: Self-contained features with clean boundaries

## 🚀 Quick Start

### Prerequisites

- **Flutter SDK**: 3.5.3 or higher
- **Dart SDK**: 3.5.3 or higher (included with Flutter)
- **Platform Tools**: Android Studio / Xcode / Chrome (depending on target platform)

### Installation

```bash
# Clone and navigate to project
cd d:\capstone-project\mobile\mobile

# Install dependencies
flutter pub get

# Run code generation
dart run build_runner build

# Verify setup
flutter doctor
flutter analyze
```

### Running the App

```bash
# Debug mode (default)
flutter run

# Specific platform
flutter run -d chrome              # Web
flutter run -d "iPhone 15"         # iOS Simulator  
flutter run -d emulator-5554       # Android Emulator

# Release mode
flutter run --release
```

## 📋 Available Commands

### Development

```bash
# Install dependencies
flutter pub get

# Run code generation
dart run build_runner build

# Watch mode (auto-regenerate)
dart run build_runner watch

# Clean generated files
dart run build_runner clean
```

### Code Quality

```bash
# Analyze code
flutter analyze

# Format code
dart format lib/ test/

# Fix issues automatically
dart fix --apply
```

### Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Run specific test file
flutter test test/features/counter/domain/usecases/get_counter_usecase_test.dart
```

### Building

```bash
# Android APK
flutter build apk --release

# Android App Bundle (for Play Store)
flutter build appbundle --release

# iOS (requires macOS)
flutter build ios --release

# Web
flutter build web --release
```

## 📁 Project Structure

```
lib/
├── main.dart                         # App entry point
├── src/
│   ├── app.dart                     # Main app widget with theme and routing
│   ├── demo_architecture.dart       # Architecture demonstration
│   ├── core/                        # Shared utilities and services
│   │   ├── api/                     # HTTP client configuration
│   │   ├── constants/               # Design system constants
│   │   │   ├── app_colors.dart      # Color palette
│   │   │   ├── app_text_styles.dart # Typography system
│   │   │   ├── app_sizes.dart       # Spacing and sizing
│   │   │   └── app_constants.dart   # Central export
│   │   ├── di/                      # Dependency injection
│   │   │   └── service_locator.dart # Central service registry
│   │   ├── error/                   # Error handling utilities
│   │   ├── failures/               # Domain failure classes
│   │   ├── navigation/              # Route management
│   │   │   └── app_routes.dart      # Type-safe navigation
│   │   ├── theme/                   # App theming
│   │   │   └── app_theme.dart       # Light/dark theme config
│   │   └── widgets/                 # Shared UI components
│   │
│   └── features/                    # Feature modules
│       ├── counter/                 # Example feature (Clean Architecture)
│       │   ├── data/               # Data access layer
│       │   │   ├── datasources/    # Local/remote data sources
│       │   │   ├── models/         # Data models (JSON serializable)
│       │   │   └── repositories/   # Repository implementations
│       │   ├── domain/             # Business logic layer
│       │   │   ├── entities/       # Business entities
│       │   │   ├── repositories/   # Repository contracts
│       │   │   └── usecases/       # Business operations
│       │   └── presentation/       # UI layer
│       │       ├── providers/      # State management
│       │       ├── view/           # Screens and pages
│       │       └── widgets/        # Feature-specific widgets
│       │
│       └── authentication/         # Authentication feature
│           ├── data/
│           ├── domain/
│           └── presentation/
│
test/                               # Test files (mirrors lib structure)
├── features/
├── core/
└── widget_test.dart               # Example widget test
```

## 🔧 Tech Stack & Dependencies

### Core Framework
- **Flutter**: ^3.5.3 - UI framework
- **Dart**: ^3.5.3 - Programming language

### State Management & DI
- **flutter_riverpod**: ^2.6.1 - Reactive state management
- **riverpod_annotation**: ^2.6.1 - Code generation for providers
- **get_it**: ^8.0.3 - Service locator for dependency injection
- **injectable**: ^2.5.0 - Dependency injection annotations

### HTTP & Serialization
- **dio**: ^5.7.0 - HTTP client for API calls
- **dio_curl_logger**: ^1.2.0 - HTTP request/response logging
- **json_annotation**: ^4.9.0 - JSON serialization annotations

### Development Tools
- **build_runner**: ^2.4.13 - Code generation
- **injectable_generator**: ^2.6.2 - DI code generation
- **riverpod_generator**: ^2.6.2 - Provider code generation
- **json_serializable**: ^6.8.0 - JSON serialization generation
- **very_good_analysis**: ^6.0.0 - Dart analysis rules

### UI & Icons
- **cupertino_icons**: ^1.0.8 - iOS-style icons

## 🎨 Design System

Our design system provides:

- **Color Palette**: Material Design 3 compliant colors
- **Typography**: Comprehensive text styles with proper scaling
- **Spacing**: 8dp grid system for consistent layouts  
- **Components**: Reusable UI components with consistent styling
- **Theming**: Light and dark theme support

### Usage Example

```dart
import 'package:mobile/src/core/constants/app_constants.dart';

Container(
  padding: EdgeInsets.all(AppSizes.paddingMd),
  decoration: BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(AppSizes.radiusLg),
  ),
  child: Text(
    'Styled with Design System',
    style: AppTextStyles.titleMedium.copyWith(
      color: AppColors.primary,
      fontWeight: AppTextStyles.semiBold,
    ),
  ),
)
```

## 🧑‍💻 Development Workflow

### Adding a New Feature

1. **Create Feature Structure**:
   ```bash
   mkdir -p lib/src/features/my_feature/{data/{datasources,models,repositories},domain/{entities,repositories,usecases},presentation/{providers,view,widgets}}
   ```

2. **Implement Domain Layer** (entities, use cases, repository contracts)

3. **Implement Data Layer** (data sources, models, repository implementations)

4. **Register Dependencies** in `service_locator.dart`

5. **Implement Presentation Layer** (providers, screens, widgets)

6. **Add Navigation Routes** in `app_routes.dart`

7. **Test Your Feature** with unit, widget, and integration tests

### Code Generation

Run after adding new dependencies, models, or providers:

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Hot Reload Development

While `flutter run` is active:
- **r** - Hot reload (fast reload of changed code)
- **R** - Hot restart (full app restart)
- **q** - Quit
- **h** - Help

## 📚 Learning Resources

### Internal Documentation

- **[Tutorial Guide](./tutorial/README.md)** - Comprehensive learning path
- **[Clean Architecture](./CLEAN_ARCHITECTURE_README.md)** - Architecture overview
- **[Styling & DI Guide](./STYLING_AND_DI_GUIDE.md)** - Design system and dependency injection

### Tutorial Highlights

- **[🚀 Getting Started](./tutorial/11-getting-started/README.md)** - Project setup and first steps
- **[🏗️ Clean Architecture](./tutorial/01-clean-architecture/README.md)** - Architecture principles
- **[🔧 Dependency Injection](./tutorial/02-dependency-injection/README.md)** - Service locator patterns
- **[🎯 State Management](./tutorial/03-state-management/README.md)** - Riverpod integration
- **[🎨 Design System](./tutorial/04-design-system/README.md)** - Theming and constants
- **[🏢 Feature Structure](./tutorial/07-feature-structure/README.md)** - Building new features
- **[🏆 Best Practices](./tutorial/14-best-practices/README.md)** - Code quality standards

### External Resources

- **[Flutter Documentation](https://flutter.dev/docs)** - Official Flutter guides
- **[Riverpod Documentation](https://riverpod.dev)** - State management
- **[Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)** - Uncle Bob's original post

## 🧪 Testing

### Test Structure

```
test/
├── features/                       # Feature tests (mirrors lib structure)
│   └── counter/
│       ├── data/
│       ├── domain/
│       └── presentation/
├── core/                          # Core utilities tests
└── widget_test.dart              # Example widget test
```

### Testing Strategy

- **Unit Tests**: Business logic, use cases, repositories
- **Widget Tests**: UI components in isolation
- **Integration Tests**: End-to-end feature flows
- **Golden Tests**: Visual regression testing

### Running Tests

```bash
# All tests
flutter test

# Specific test
flutter test test/features/counter/domain/usecases/get_counter_usecase_test.dart

# With coverage
flutter test --coverage
```

## 🔧 Configuration

### Environment Setup

The project supports multiple environments through configuration:

- **Development**: Local development with debug features
- **Staging**: Pre-production testing environment  
- **Production**: Live release environment

### Platform Configuration

- **Android**: `android/app/build.gradle`
- **iOS**: `ios/Runner/Info.plist`
- **Web**: `web/index.html`

## 🤝 Contributing

### Before Contributing

1. **Read the Documentation**: Start with [Getting Started](./tutorial/11-getting-started/README.md)
2. **Understand Architecture**: Review [Clean Architecture](./tutorial/01-clean-architecture/README.md)
3. **Follow Best Practices**: Check [Best Practices Guide](./tutorial/14-best-practices/README.md)
4. **Run Tests**: Ensure all tests pass before submitting

### Development Process

1. **Create Feature Branch**: `git checkout -b feature/your-feature-name`
2. **Follow Architecture**: Use established patterns and layer structure
3. **Add Tests**: Include unit, widget, and integration tests
4. **Update Documentation**: Add or update relevant documentation
5. **Submit PR**: With clear description and test results

### Code Quality

- Follow Dart style guidelines
- Use provided linting rules (`analysis_options.yaml`)
- Maintain test coverage above 80%
- Document public APIs

## 📄 License

This project is part of a capstone project for educational purposes.

## 📞 Support

- **Documentation**: Check the [tutorial folder](./tutorial/) for comprehensive guides
- **Architecture Questions**: Review [CLEAN_ARCHITECTURE_README.md](./CLEAN_ARCHITECTURE_README.md)
- **Design System**: See [STYLING_AND_DI_GUIDE.md](./STYLING_AND_DI_GUIDE.md)
- **Issues**: Create issues for bugs or feature requests

---

**Happy Coding!** 🎉

For detailed learning paths and implementation guides, start with our comprehensive [Tutorial Documentation](./tutorial/README.md).
