/// Enumeration for dependency registration types
enum DependencyType {
  lazySingleton,
  singleton,
  factory,
}

/// Base class for dependency configuration
abstract class DependencyConfig {
  const DependencyConfig({
    required this.type,
    this.as,
  });

  final DependencyType type;
  final Type? as; // Interface type if registering as interface
}

/// Configuration for lazy singleton dependencies
class LazySingletonConfig<T> extends DependencyConfig {
  const LazySingletonConfig({
    required this.factoryFunc,
    super.as,
  }) : super(type: DependencyType.lazySingleton);

  final T Function() factoryFunc;
}

/// Configuration for singleton dependencies
class SingletonConfig<T> extends DependencyConfig {
  const SingletonConfig({
    required this.instance,
    super.as,
  }) : super(type: DependencyType.singleton);

  final T instance;
}

/// Configuration for factory dependencies
class FactoryConfig<T> extends DependencyConfig {
  const FactoryConfig({
    required this.factoryFunc,
    super.as,
  }) : super(type: DependencyType.factory);

  final T Function() factoryFunc;
}
