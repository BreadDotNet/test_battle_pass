import 'package:battle_pass/src/core/di/dependency.dart';

final class DIContainer {
  final Map<Type, Dependency> _dependencies = {};

  void register<T extends Dependency>(T dependency) {
    if (_dependencies.containsKey(T)) {
      throw StateError('Dependency $T is already registered');
    }

    _dependencies[T] = dependency;
  }

  T get<T extends Dependency>() {
    final dependency = _dependencies[T];
    if (dependency is! T) {
      throw StateError('Dependency $T is not registered');
    }

    return dependency;
  }
}
