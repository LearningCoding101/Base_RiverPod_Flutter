import 'package:mobile/src/features/counter/domain/entities/counter.dart';
import 'package:mobile/src/features/counter/domain/repositories/counter_repository.dart';

/// Use case for incrementing the counter
class IncrementCounterUseCase {
  const IncrementCounterUseCase(this._repository);

  final CounterRepository _repository;

  Future<Counter> call() {
    return _repository.incrementCounter();
  }
}
