import 'package:flutter/material.dart';

import '../data/sample_menu.dart';
import '../models/food_item.dart';
import '../widgets/app_drawer.dart';
import '../widgets/favourites_badge.dart';
import '../widgets/food_list.dart';

/// VERSION 1 - lifted state.
/// This StatefulWidget is the parent that OWNS the shared data
/// (the menu items and the favourite ids). It passes the data down
/// to the tabs and receives changes back through callbacks.
class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key, this.initialTab = 0});

  /// UI-only value: which tab opens first.
  final int initialTab;

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final List<FoodItem> _items = List.of(sampleMenu);
  final Set<String> _favouriteIds = {};

  void _toggleFavourite(FoodItem item) {
    setState(() {
      if (!_favouriteIds.remove(item.id)) {
        _favouriteIds.add(item.id);
      }
    });
  }

  void _deleteItem(FoodItem item) {
    setState(() {
      _items.remove(item);
      _favouriteIds.remove(item.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final favourites =
        _items.where((i) => _favouriteIds.contains(i.id)).toList();

    return DefaultTabController(
      length: 3,
      initialIndex: widget.initialTab,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Menu'),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: FavouritesBadge(count: favourites.length),
            ),
          ],
          bottom: TabBar(
            tabs: [
              const Tab(icon: Icon(Icons.restaurant_menu), text: 'All'),
              Tab(
                icon: FavouritesBadge(count: favourites.length),
                text: 'Favourites',
              ),
              const Tab(icon: Icon(Icons.bar_chart), text: 'Summary'),
            ],
          ),
        ),
        drawer: const AppDrawer(),
        body: TabBarView(
          children: [
            FoodList(
              items: _items,
              favouriteIds: _favouriteIds,
              onToggleFavourite: _toggleFavourite,
              onDelete: _deleteItem,
              emptyMessage: 'No dishes left.',
            ),
            FoodList(
              items: favourites,
              favouriteIds: _favouriteIds,
              onToggleFavourite: _toggleFavourite,
              onDelete: _deleteItem,
              emptyMessage: 'No favourites yet. Tap a heart to add one.',
            ),
            _SummaryTab(
              itemCount: _items.length,
              favouriteCount: favourites.length,
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryTab extends StatelessWidget {
  const _SummaryTab({required this.itemCount, required this.favouriteCount});

  final int itemCount;
  final int favouriteCount;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(
          leading: const Icon(Icons.restaurant),
          title: const Text('Dishes'),
          trailing: Text('$itemCount'),
        ),
        ListTile(
          leading: const Icon(Icons.favorite),
          title: const Text('Favourites'),
          trailing: Text('$favouriteCount'),
        ),
      ],
    );
  }
}
