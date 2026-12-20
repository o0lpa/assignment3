import 'package:flutter/material.dart';

import '../models/food_item.dart';
import '../state/menu_scope.dart';
import '../widgets/favourites_badge.dart';

/// VERSION 2: only the item is passed through the constructor.
/// The favourite flag is read from the shared store, so there is no local
/// copy to keep in sync and no callback to pass in.
class FoodDetailScreen extends StatelessWidget {
  const FoodDetailScreen({super.key, required this.item});

  final FoodItem item;

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete this item?'),
        content: Text('"${item.title}" will be removed from the menu.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (!context.mounted) return;
    if (confirmed == true) {
      Navigator.pop(context, true); // result goes back to the list screen
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = MenuScope.of(context);
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final isFavourite = store.isFavourite(item);
        return Scaffold(
          appBar: AppBar(
            // Going back normally returns false (nothing deleted).
            leading:
                BackButton(onPressed: () => Navigator.pop(context, false)),
            title: Text(item.title),
            actions: const [
              Padding(
                padding: EdgeInsets.only(right: 16),
                child: FavouritesBadge(),
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(item.icon, size: 120, color: theme.colorScheme.primary),
                const SizedBox(height: 16),
                Text(item.title, style: theme.textTheme.headlineMedium),
                const SizedBox(height: 8),
                Text(item.subtitle, style: theme.textTheme.bodyLarge),
                const SizedBox(height: 16),
                Text('SAR ${item.price.toStringAsFixed(2)}',
                    style: theme.textTheme.titleLarge),
                const Spacer(),
                OutlinedButton.icon(
                  onPressed: () => store.toggleFavourite(item),
                  icon: Icon(isFavourite
                      ? Icons.favorite
                      : Icons.favorite_border),
                  label: Text(isFavourite
                      ? 'Remove from favourites'
                      : 'Add to favourites'),
                ),
                const SizedBox(height: 8),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: theme.colorScheme.error,
                    foregroundColor: theme.colorScheme.onError,
                  ),
                  onPressed: () => _confirmDelete(context),
                  icon: const Icon(Icons.delete),
                  label: const Text('Delete'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
