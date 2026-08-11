import 'package:battle_pass/src/core/di/dependency.dart';
import 'package:battle_pass/src/core/di/di_container.dart';
import 'package:flutter/widgets.dart';

class DIProvider extends InheritedWidget {
  const DIProvider({required this.container, required super.child, super.key});

  final DIContainer container;

  static DIContainer of(BuildContext context) {
    final provider = context.getInheritedWidgetOfExactType<DIProvider>();
    if (provider == null) {
      throw FlutterError(
        'DIProvider.of() called with a context that does not contain '
        'a DIProvider',
      );
    }

    return provider.container;
  }

  @override
  bool updateShouldNotify(DIProvider oldWidget) {
    return oldWidget.container != container;
  }
}

extension DIContext on BuildContext {
  T readDependency<T extends Dependency>() => DIProvider.of(this).get<T>();
}
