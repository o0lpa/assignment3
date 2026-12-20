import 'package:flutter/material.dart';

import '../models/food_item.dart';
import '../screens/food_detail_screen.dart';
import '../state/menu_scope.dart';

/// VERSION 2: reads the shared MenuStore; no data or callbacks
/// are passed in from MenuScreen.
class FoodList extends StatelessWidget {
  const FoodList({
    super.key,
    required this.favouritesOnly,
    required this.emptyMessage,
  });

  final bool favouritesOnly;
  final String emptyMessage;

  Future<void> _openDetail(BuildContext context, FoodItem item) async {
    final store = MenuScope.of(context);

    // Passing data forward: the selected object goes through the constructor.
    // Returning a result: we await the bool the detail screen pops with.
    final deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => FoodDetailScreen(item: item)),
    );

    if (deleted == true) {
      store.remove(item);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${item.title} deleted')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = MenuScope.of(context);
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final items = favouritesOnly ? store.favourites : store.items;
        if (items.isEmpty) {
          return Center(child: Text(emptyMessage));
        }
        return ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            final isFavourite = store.isFavourite(item);
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: CircleAvatar(child: Icon(item.icon)),
                title: Text(item.title),
                subtitle: Text('SAR ${item.price.toStringAsFixed(2)}'),
                trailing: IconButton(
                  icon: Icon(
                      isFavourite ? Icons.favorite : Icons.favorite_border),
                  color: isFavourite ? theme.colorScheme.error : null,
                  onPressed: () => store.toggleFavourite(item),
                ),
                onTap: () => _openDetail(context, item),
              ),
            );
          },
        );
      },
    );
  }
}
