import 'package:flutter/material.dart';

import '../models/food_item.dart';
import '../screens/food_detail_screen.dart';

/// VERSION 1: receives data and callbacks from MenuScreen (lifted state).
class FoodList extends StatelessWidget {
  const FoodList({
    super.key,
    required this.items,
    required this.favouriteIds,
    required this.onToggleFavourite,
    required this.onDelete,
    required this.emptyMessage,
  });

  final List<FoodItem> items;
  final Set<String> favouriteIds;
  final ValueChanged<FoodItem> onToggleFavourite;
  final ValueChanged<FoodItem> onDelete;
  final String emptyMessage;

  Future<void> _openDetail(BuildContext context, FoodItem item) async {
    // Passing data forward: the selected object goes through the constructor.
    // Returning a result: we await the bool the detail screen pops with.
    final deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => FoodDetailScreen(
          item: item,
          isFavourite: favouriteIds.contains(item.id),
          onToggleFavourite: onToggleFavourite,
        ),
      ),
    );

    if (deleted == true) {
      onDelete(item);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${item.title} deleted')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Center(child: Text(emptyMessage));
    }
    final theme = Theme.of(context);
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isFavourite = favouriteIds.contains(item.id);
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: CircleAvatar(child: Icon(item.icon)),
            title: Text(item.title),
            subtitle: Text('SAR ${item.price.toStringAsFixed(2)}'),
            trailing: IconButton(
              icon: Icon(isFavourite ? Icons.favorite : Icons.favorite_border),
              color: isFavourite ? theme.colorScheme.error : null,
              onPressed: () => onToggleFavourite(item),
            ),
            onTap: () => _openDetail(context, item),
          ),
        );
      },
    );
  }
}
