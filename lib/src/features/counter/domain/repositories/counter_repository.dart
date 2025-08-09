import 'package:mobile/src/features/counter/domain/entities/counter.dart';

/// Repository interface - defines contract for data layer
abstract class CounterRepository {
  Future<Counter> getCounter();
  Future<Counter> incrementCounter();
  Future<void> resetCounter();
}
