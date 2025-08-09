import 'package:flutter/foundation.dart';

/// Domain entity for Counter
@immutable
class Counter {
  const Counter({required this.value});

  final int value;

  Counter copyWith({int? value}) {
    return Counter(value: value ?? this.value);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Counter && other.value == value;
  }

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'Counter(value: $value)';
}
