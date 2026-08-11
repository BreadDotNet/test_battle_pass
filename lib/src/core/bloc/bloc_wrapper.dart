import 'package:flutter/widgets.dart';

typedef BlocProviderFactory = Widget Function(Widget child);

abstract final class BlocWrapper {
  static Widget single({
    required BlocProviderFactory provider,
    required Widget child,
  }) {
    return provider(child);
  }

  static Widget multi({
    required List<BlocProviderFactory> providers,
    required Widget child,
  }) {
    return providers.reversed.fold<Widget>(
      child,
      (nestedChild, provider) => provider(nestedChild),
    );
  }
}
