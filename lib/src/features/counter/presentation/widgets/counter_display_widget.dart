import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mobile/src/features/counter/domain/entities/counter.dart';

class CounterDisplayWidget extends StatelessWidget {
  const CounterDisplayWidget({
    required this.counterState,
    super.key,
  });

  final AsyncValue<Counter> counterState;

  @override
  Widget build(BuildContext context) {
    return counterState.when(
      data: (counter) => Text(
        '${counter.value}',
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
      loading: () => const CircularProgressIndicator(),
      error: (error, stackTrace) => Column(
        children: [
          const Icon(Icons.error, color: Colors.red, size: 48),
          const SizedBox(height: 8),
          Text(
            'Error: $error',
            style: const TextStyle(color: Colors.red),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
