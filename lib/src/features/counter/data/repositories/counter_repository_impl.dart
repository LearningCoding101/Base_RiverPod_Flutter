import 'package:mobile/src/features/counter/data/datasources/counter_local_datasource.dart';
import 'package:mobile/src/features/counter/domain/entities/counter.dart';
import 'package:mobile/src/features/counter/domain/repositories/counter_repository.dart';

/// Implementation of CounterRepository
/// This class handles the business logic for counter operations
class CounterRepositoryImpl implements CounterRepository {
  const CounterRepositoryImpl(this._localDataSource);

  final CounterLocalDataSource _localDataSource;

  @override
  Future<Counter> getCounter() async {
    final value = await _localDataSource.getCounterValue();
    return Counter(value: value);
  }

  @override
  Future<Counter> incrementCounter() async {
    final currentValue = await _localDataSource.getCounterValue();
    final newValue = currentValue + 1;
    await _localDataSource.saveCounterValue(newValue);
    return Counter(value: newValue);
  }

  @override
  Future<void> resetCounter() async {
    await _localDataSource.saveCounterValue(0);
  }
}
