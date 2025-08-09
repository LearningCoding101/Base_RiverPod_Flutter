# 🚀 Getting Started Guide

## Prerequisites

Before you begin, ensure you have the following installed:

### Required Software

1. **Flutter SDK** (version 3.5.3 or higher)
   - Download from [flutter.dev](https://flutter.dev/docs/get-started/install)
   - Add Flutter to your PATH

2. **Dart SDK** (included with Flutter)
   - Version 3.5.3 or higher

3. **IDE/Editor** (choose one):
   - **VS Code** (recommended) with Flutter extension
   - **Android Studio** with Flutter plugin
   - **IntelliJ IDEA** with Flutter plugin

4. **Platform Tools**:
   - **Android Studio** (for Android development)
   - **Xcode** (for iOS development - macOS only)
   - **Chrome** (for web development)

### Verify Installation

Run these commands to verify your setup:

```bash
# Check Flutter installation
flutter doctor

# Check Dart version
dart --version

# List available devices
flutter devices
```

Expected output should show no critical issues and available devices.

## Project Setup

### 1. Clone and Setup

```bash
# Navigate to the project directory
cd d:\capstone-project\mobile\mobile

# Install dependencies
flutter pub get

# Run code generation (for dependency injection and state management)
dart run build_runner build

# Verify everything works
flutter analyze
```

### 2. Project Structure Overview

```
mobile/
├── lib/
│   ├── main.dart                    # App entry point
│   └── src/
│       ├── app.dart                 # Main app widget
│       ├── core/                    # Shared utilities
│       │   ├── di/                  # Dependency injection
│       │   ├── constants/           # Design system constants
│       │   ├── theme/               # App theming
│       │   ├── navigation/          # Route management
│       │   └── widgets/             # Shared widgets
│       └── features/                # Feature modules
│           ├── counter/             # Example feature
│           └── authentication/      # Auth placeholder
├── test/                            # Test files
├── android/                         # Android configuration
├── ios/                            # iOS configuration
├── web/                            # Web configuration
├── pubspec.yaml                    # Dependencies and configuration
└── analysis_options.yaml          # Dart analysis rules
```

## Running the Application

### Development Mode

```bash
# Run on default device
flutter run

# Run on specific device
flutter run -d chrome              # Web
flutter run -d "iPhone 15"         # iOS Simulator
flutter run -d emulator-5554       # Android Emulator

# Run with hot reload (default in debug mode)
flutter run --hot

# Run with verbose logging
flutter run -v
```

### Production Build

```bash
# Android APK
flutter build apk --release

# Android App Bundle (recommended for Play Store)
flutter build appbundle --release

# iOS (requires macOS and Xcode)
flutter build ios --release

# Web
flutter build web --release
```

## Common Commands

### Package Management

```bash
# Install dependencies
flutter pub get

# Upgrade dependencies
flutter pub upgrade

# Add a new dependency
flutter pub add package_name

# Add a dev dependency
flutter pub add --dev package_name

# Remove a dependency
flutter pub remove package_name
```

### Code Generation

```bash
# Run code generation once
dart run build_runner build

# Run code generation with clean
dart run build_runner build --delete-conflicting-outputs

# Watch mode (auto-regenerate on file changes)
dart run build_runner watch

# Clean generated files
dart run build_runner clean
```

### Testing

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/widget_test.dart

# Run tests with coverage
flutter test --coverage

# Integration tests
flutter test integration_test/
```

### Code Quality

```bash
# Analyze code
flutter analyze

# Format code
dart format lib/ test/

# Fix formatting issues
dart fix --apply
```

### Device Management

```bash
# List available devices
flutter devices

# Create Android emulator
flutter emulators --create

# Launch specific emulator
flutter emulators --launch <emulator_id>
```

## Development Workflow

### 1. Feature Development

1. **Create feature branch**:
   ```bash
   git checkout -b feature/new-feature-name
   ```

2. **Create feature structure**:
   ```
   lib/src/features/my_feature/
   ├── data/
   │   ├── datasources/
   │   ├── models/
   │   └── repositories/
   ├── domain/
   │   ├── entities/
   │   ├── repositories/
   │   └── usecases/
   └── presentation/
       ├── providers/
       ├── view/
       └── widgets/
   ```

3. **Register dependencies** in `service_locator.dart`

4. **Add routes** in `app_routes.dart`

5. **Test your changes**:
   ```bash
   flutter test
   flutter analyze
   dart format .
   ```

### 2. Hot Reload Workflow

While `flutter run` is active:

- **r** - Hot reload (reload changed code)
- **R** - Hot restart (restart entire app)
- **q** - Quit
- **h** - Help
- **d** - Detach (keep app running)

### 3. Debugging

```bash
# Run with debug mode
flutter run --debug

# Enable performance overlay
flutter run --enable-software-rendering

# Observatory debugging
flutter run --observatory-port=9999
```

## Configuration

### Environment Variables

Create `.env` files for different environments:

```bash
# .env.development
API_BASE_URL=https://dev-api.example.com
DEBUG_MODE=true

# .env.production  
API_BASE_URL=https://api.example.com
DEBUG_MODE=false
```

### App Configuration

Key configuration files:

1. **pubspec.yaml** - Dependencies and app metadata
2. **analysis_options.yaml** - Code analysis rules
3. **android/app/build.gradle** - Android configuration
4. **ios/Runner/Info.plist** - iOS configuration

## VS Code Setup

### Recommended Extensions

Install these extensions for the best development experience:

```json
{
  "recommendations": [
    "dart-code.flutter",
    "dart-code.dart-code",
    "ms-vscode.vscode-json",
    "bradlc.vscode-tailwindcss",
    "usernamehw.errorlens",
    "christian-kohler.path-intellisense"
  ]
}
```

### VS Code Settings

Create `.vscode/settings.json`:

```json
{
  "dart.flutterSdkPath": "path/to/flutter",
  "dart.openDevTools": "flutter",
  "dart.previewFlutterUiGuides": true,
  "dart.previewFlutterUiGuidesCustomTracking": true,
  "editor.formatOnSave": true,
  "editor.codeActionsOnSave": {
    "source.fixAll": true
  },
  "files.associations": {
    "*.dart": "dart"
  }
}
```

### Launch Configuration

Create `.vscode/launch.json`:

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Flutter",
      "request": "launch",
      "type": "dart",
      "program": "lib/main.dart",
      "args": ["--flavor", "development"]
    },
    {
      "name": "Flutter (Profile)",
      "request": "launch",
      "type": "dart",
      "flutterMode": "profile",
      "program": "lib/main.dart"
    }
  ]
}
```

## Troubleshooting

### Common Issues

#### 1. Build Failures

```bash
# Clean and rebuild
flutter clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

#### 2. Dependency Conflicts

```bash
# Check dependency tree
flutter pub deps

# Upgrade dependencies
flutter pub upgrade --major-versions
```

#### 3. Code Generation Issues

```bash
# Clean generated files
dart run build_runner clean

# Regenerate with conflict resolution
dart run build_runner build --delete-conflicting-outputs
```

#### 4. Device Connection Issues

```bash
# Check devices
flutter devices

# Restart ADB (Android)
adb kill-server
adb start-server

# Reset Flutter
flutter doctor --android-licenses
```

#### 5. Performance Issues

```bash
# Run in release mode
flutter run --release

# Profile performance
flutter run --profile

# Enable performance overlay
flutter run --enable-software-rendering
```

### Getting Help

1. **Check Documentation**:
   - [Flutter Documentation](https://flutter.dev/docs)
   - [Dart Documentation](https://dart.dev/guides)

2. **Run Flutter Doctor**:
   ```bash
   flutter doctor -v
   ```

3. **Check GitHub Issues**:
   - [Flutter Issues](https://github.com/flutter/flutter/issues)

4. **Community Support**:
   - [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)
   - [Flutter Discord](https://discord.gg/flutter)

## IDE Shortcuts

### VS Code

- **Ctrl+Shift+P** - Command palette
- **Ctrl+Space** - IntelliSense
- **F5** - Start debugging
- **Ctrl+F5** - Run without debugging
- **Ctrl+.** - Quick fix
- **Alt+Shift+F** - Format document
- **Ctrl+Shift+R** - Refactor

### Flutter-Specific

- **Ctrl+Shift+P → "Flutter: Hot Reload"**
- **Ctrl+Shift+P → "Flutter: Hot Restart"**
- **Ctrl+Shift+P → "Dart: Sort Members"**
- **Ctrl+Shift+P → "Flutter: Clean"**

## Performance Tips

### Development

1. **Use Hot Reload** - Faster than hot restart
2. **Enable Performance Overlay** - Monitor performance
3. **Use Debug Mode** - Includes debugging information
4. **Profile Regularly** - Catch performance issues early

### Production

1. **Build in Release Mode** - Optimized performance
2. **Minimize App Size** - Remove unused dependencies
3. **Optimize Images** - Use appropriate formats and sizes
4. **Test on Real Devices** - Simulators don't reflect real performance

## Next Steps

Now that you have the project running:

1. **Explore the Code**: Start with `lib/main.dart` and `lib/src/app.dart`
2. **Study the Counter Feature**: Learn from the example implementation
3. **Read Architecture Docs**: Understand [Clean Architecture](../01-clean-architecture/README.md)
4. **Learn State Management**: Master [Riverpod patterns](../03-state-management/README.md)
5. **Build Your First Feature**: Follow [Feature Structure](../07-feature-structure/README.md) guide

Welcome to the project! 🎉
