import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mobile/src/core/di/service_locator.dart';
import 'package:mobile/src/features/counter/domain/entities/counter.dart';
import 'package:mobile/src/features/counter/domain/usecases/get_counter_usecase.dart';
import 'package:mobile/src/features/counter/domain/usecases/increment_counter_usecase.dart';

/// Provider for GetCounterUseCase - automatically injected from service locator
final getCounterUseCaseProvider = Provider<GetCounterUseCase>((ref) {
  return sl<GetCounterUseCase>();
});

/// Provider for IncrementCounterUseCase - automatically injected from service locator
final incrementCounterUseCaseProvider =
    Provider<IncrementCounterUseCase>((ref) {
  return sl<IncrementCounterUseCase>();
});

/// Counter state notifier using clean architecture
final counterProvider =
    StateNotifierProvider<CounterNotifier, AsyncValue<Counter>>((ref) {
  return CounterNotifier(
    ref.read(getCounterUseCaseProvider),
    ref.read(incrementCounterUseCaseProvider),
  );
});

/// Counter state management class
class CounterNotifier extends StateNotifier<AsyncValue<Counter>> {
  CounterNotifier(
    this._getCounterUseCase,
    this._incrementCounterUseCase,
  ) : super(const AsyncValue.loading()) {
    loadCounter();
  }

  final GetCounterUseCase _getCounterUseCase;
  final IncrementCounterUseCase _incrementCounterUseCase;

  Future<void> loadCounter() async {
    state = const AsyncValue.loading();
    try {
      final counter = await _getCounterUseCase();
      state = AsyncValue.data(counter);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> incrementCounter() async {
    try {
      final counter = await _incrementCounterUseCase();
      state = AsyncValue.data(counter);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }
}
