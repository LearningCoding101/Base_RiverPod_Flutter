/// Local data source interface
abstract class CounterLocalDataSource {
  Future<int> getCounterValue();
  Future<void> saveCounterValue(int value);
}

/// Implementation of local data source using in-memory storage
/// In a real app, this would use SharedPreferences, SQLite, etc.
class CounterLocalDataSourceImpl implements CounterLocalDataSource {
  int _counterValue = 0;

  @override
  Future<int> getCounterValue() async {
    // Simulate async operation
    await Future<void>.delayed(const Duration(milliseconds: 100));
    return _counterValue;
  }

  @override
  Future<void> saveCounterValue(int value) async {
    // Simulate async operation
    await Future<void>.delayed(const Duration(milliseconds: 100));
    _counterValue = value;
  }
}
