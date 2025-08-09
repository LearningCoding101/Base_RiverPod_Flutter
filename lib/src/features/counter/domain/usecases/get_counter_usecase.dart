import 'package:mobile/src/features/counter/domain/entities/counter.dart';
import 'package:mobile/src/features/counter/domain/repositories/counter_repository.dart';

/// Use case for getting the current counter value
class GetCounterUseCase {
  const GetCounterUseCase(this._repository);

  final CounterRepository _repository;

  Future<Counter> call() {
    return _repository.getCounter();
  }
}
