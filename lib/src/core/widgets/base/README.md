# Base Widgets Documentation

This directory contains a comprehensive set of base widgets designed to streamline Flutter development with Riverpod. These widgets reduce boilerplate, enforce consistency, and make your code much cleaner.

## 📁 File Structure

```
lib/src/core/widgets/base/
├── base_widgets.dart           # Main export file
├── base_page.dart             # Stateless page wrapper
├── base_stateful_page.dart    # Stateful page wrapper
├── async_value_widget.dart    # AsyncValue state handler
├── loading_state_widget.dart  # Loading indicators
├── error_state_widget.dart    # Error displays
├── empty_state_widget.dart    # Empty state displays
├── base_button.dart           # Standardized buttons
├── base_text_field.dart       # Standardized text inputs
├── base_dialog.dart           # Standardized dialogs
└── example_usage.dart         # Usage examples
```

## 🚀 Quick Start

Import all base widgets in one line:

```dart
import 'package:mobile/src/core/widgets/base/base_widgets.dart';
```

## 📖 Widget Documentation

### 🏗️ Core Page Widgets

#### 1. BasePage (Stateless)

A wrapper for pages that extends `ConsumerWidget`. Provides consistent layout structure.

```dart
class MyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BasePage(
      appBarTitle: 'My Screen',
      body: Center(child: Text('Hello World')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
    );
  }
}
```

**Key Properties:**

- `appBarTitle`: Title for the app bar
- `body`: Main content widget
- `floatingActionButton`: Optional FAB
- `padding`: Content padding
- `backgroundColor`: Background color

#### 2. BaseStatefulPage (Stateful)

Extends `ConsumerStatefulWidget` for pages needing local state management.

```dart
class MyStatefulScreen extends BaseStatefulPage {
  @override
  String get appBarTitle => 'My Screen';

  @override
  Widget buildBody(BuildContext context, WidgetRef ref) {
    return Center(child: Text('Hello World'));
  }
}
```

### ⚡ State Handling Widgets

#### 3. AsyncValueWidget<T> ⭐ **Most Important**

Abstracts away `asyncValue.when(...)` boilerplate completely.

```dart
// Instead of this:
asyncValue.when(
  data: (data) => MyDataWidget(data),
  loading: () => CircularProgressIndicator(),
  error: (error, stack) => Text('Error: $error'),
)

// Write this:
AsyncValueWidget<MyData>(
  value: asyncValue,
  data: (data) => MyDataWidget(data),
)
```

**Key Features:**

- Automatic loading/error handling
- Custom builders for each state
- Support for refresh/reload states
- Specialized `AsyncListWidget` for lists

#### 4. LoadingStateWidget

Standardized loading indicators with optional messages.

```dart
LoadingStateWidget(message: 'Loading users...')

// Shimmer loading for better UX
ShimmerLoadingWidget(
  child: ListTile(), // Placeholder shape
)
```

#### 5. ErrorStateWidget

Consistent error display with retry functionality.

```dart
ErrorStateWidget(
  error: error,
  onRetry: () => ref.invalidate(userProvider),
)

// Network-specific error
NetworkErrorWidget(onRetry: () => ref.invalidate(networkProvider))
```

#### 6. EmptyStateWidget

Better than blank screens when data is empty.

```dart
EmptyStateWidget(
  message: 'No messages yet',
  description: 'Start a conversation to see messages here',
  icon: Icons.message_outlined,
  actionButton: ElevatedButton(
    onPressed: () => _startConversation(),
    child: Text('Start Conversation'),
  ),
)

// Predefined empty states
EmptyStates.search(query: 'flutter')
EmptyStates.favorites()
EmptyStates.notifications()
```

### 🎨 UI Component Widgets

#### 7. BaseButton

Consistent button styling with loading states and variants.

```dart
// Primary button
BaseButton(
  onPressed: () => _handleSubmit(),
  text: 'Submit',
  icon: Icons.send,
  isLoading: isSubmitting,
)

// Button variants
BaseButton.secondary(onPressed: () {}, text: 'Cancel')
BaseButton.outlined(onPressed: () {}, text: 'Edit')
BaseButton.destructive(onPressed: () {}, text: 'Delete')

// Full width button
BaseButton(
  onPressed: () {},
  text: 'Continue',
  fullWidth: true,
)
```

**Key Features:**

- Multiple variants (primary, secondary, outlined, text, destructive)
- Built-in loading states
- Icon support
- Size variants (small, medium, large)
- Full width option

#### 8. BaseTextField

Consistent text field styling with validation.

```dart
// Basic text field
BaseTextField(
  controller: nameController,
  labelText: 'Full Name',
  validator: TextFieldValidators.required,
)

// Specialized fields
BaseTextField.email(controller: emailController)
BaseTextField.password(controller: passwordController)
BaseTextField.phone(controller: phoneController)
BaseTextField.multiline(controller: descriptionController)

// Combined validation
BaseTextField.password(
  controller: passwordController,
  validator: TextFieldValidators.combine([
    TextFieldValidators.required,
    TextFieldValidators.password,
  ]),
)
```

**Built-in Validators:**

- `required()`
- `email()`
- `password()`
- `phone()`
- `minLength()`
- `maxLength()`
- `confirmPassword()`

#### 9. BaseDialog

Standardized dialogs with consistent styling.

```dart
// Simple alert
BaseDialog.showAlert(
  context: context,
  title: 'Success',
  message: 'Data saved successfully!',
);

// Confirmation dialog
final result = await BaseDialog.showConfirmation(
  context: context,
  title: 'Delete Item',
  message: 'This action cannot be undone.',
  destructive: true,
);

// Input dialog
final name = await BaseDialog.showInput(
  context: context,
  title: 'Enter Name',
  hintText: 'Your name',
  validator: (value) => value?.isEmpty == true ? 'Required' : null,
);

// Loading dialog
BaseDialog.showLoading(
  context: context,
  message: 'Processing...',
);
```

## 🎯 Best Practices

### 1. Favor Composition over Inheritance

Instead of extending base widgets, use them as building blocks:

```dart
// Good
BasePage(
  body: MyCustomContent(),
)

// Avoid
class MyPage extends BasePage { ... }
```

### 2. Use Theme Data

All base widgets pull colors and styles from `Theme.of(context)` and `AppColors`:

```dart
// Colors come from your theme
backgroundColor: AppColors.surface,
textStyle: AppTextStyles.bodyMedium,
```

### 3. Keep Widgets Generic

Base widgets should not contain business logic:

```dart
// Good - data and callbacks passed as parameters
AsyncValueWidget<User>(
  value: userProvider,
  data: (user) => UserProfile(user),
  error: (error, stack) => ErrorWidget(
    onRetry: () => ref.invalidate(userProvider),
  ),
)

// Avoid - business logic inside base widget
```

### 4. Document Usage

Use Dart's documentation comments for team collaboration:

```dart
/// Shows user profile with refresh capability.
///
/// Displays loading state while fetching user data and
/// allows retry on errors.
class UserProfileScreen extends ConsumerWidget {
  // ...
}
```

## 🔄 Migration from Legacy Widgets

The base widgets are backward compatible. Legacy widgets are deprecated but still functional:

```dart
// Old way (deprecated)
import 'package:mobile/src/core/widgets/common_widgets.dart';
LoadingWidget()

// New way
import 'package:mobile/src/core/widgets/base/base_widgets.dart';
LoadingStateWidget()
```

## 📝 Examples

See `example_usage.dart` for comprehensive examples of all widgets in action.

## 🏆 Benefits

1. **Consistency**: All widgets follow the same design patterns
2. **Less Boilerplate**: Especially with `AsyncValueWidget`
3. **Better UX**: Loading states, error handling, empty states
4. **Type Safety**: Generic widgets with proper typing
5. **Maintainability**: Centralized styling and behavior
6. **Team Productivity**: Consistent patterns across the codebase

## 🔮 Future Enhancements

- [ ] Add more specialized widgets (date pickers, dropdowns)
- [ ] Implement accessibility features
- [ ] Add animation support
- [ ] Create widget testing utilities
- [ ] Add internationalization support

---

**Pro Tip**: Start with `AsyncValueWidget` - it's the most impactful widget that will immediately improve your code quality and reduce boilerplate! 🚀
