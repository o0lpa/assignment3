import 'package:flutter/widgets.dart';

import 'menu_store.dart';

/// Makes the single MenuStore reachable from any screen with
/// MenuScope.of(context), so no callbacks are passed through layers.
/// Widgets rebuild by wrapping their UI in a ListenableBuilder.
class MenuScope extends InheritedWidget {
  const MenuScope({super.key, required this.store, required super.child});

  final MenuStore store;

  static MenuStore of(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<MenuScope>();
    assert(scope != null, 'No MenuScope found above this widget');
    return scope!.store;
  }

  @override
  bool updateShouldNotify(MenuScope oldWidget) => store != oldWidget.store;
}
