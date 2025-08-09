import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mobile/src/app.dart';
import 'package:mobile/src/core/di/service_locator.dart';

void main() {
  // Initialize dependency injection
  configureDependencies();

  runApp(
    const ProviderScope(
      child: App(),
    ),
  );
}
