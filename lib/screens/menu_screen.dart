import 'package:flutter/material.dart';

import '../state/menu_scope.dart';
import '../widgets/app_drawer.dart';
import '../widgets/favourites_badge.dart';
import '../widgets/food_list.dart';

/// VERSION 2: no longer owns the data. It is a StatelessWidget and every
/// tab reads the shared MenuStore directly.
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key, this.initialTab = 0});

  /// UI-only value: which tab opens first (not stored in the model).
  final int initialTab;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      initialIndex: initialTab,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Menu'),
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 16),
              child: FavouritesBadge(),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.restaurant_menu), text: 'All'),
              Tab(icon: FavouritesBadge(), text: 'Favourites'),
              Tab(icon: Icon(Icons.bar_chart), text: 'Summary'),
            ],
          ),
        ),
        drawer: const AppDrawer(),
        body: const TabBarView(
          children: [
            FoodList(
              favouritesOnly: false,
              emptyMessage: 'No dishes left.',
            ),
            FoodList(
              favouritesOnly: true,
              emptyMessage: 'No favourites yet. Tap a heart to add one.',
            ),
            _SummaryTab(),
          ],
        ),
      ),
    );
  }
}

class _SummaryTab extends StatelessWidget {
  const _SummaryTab();

  @override
  Widget build(BuildContext context) {
    final store = MenuScope.of(context);
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.restaurant),
            title: const Text('Dishes'),
            trailing: Text('${store.items.length}'),
          ),
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text('Favourites'),
            trailing: Text('${store.favouriteCount}'),
          ),
        ],
      ),
    );
  }
}
