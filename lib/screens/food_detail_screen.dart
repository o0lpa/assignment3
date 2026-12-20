import 'package:flutter/material.dart';

import '../models/food_item.dart';

/// VERSION 1: the detail screen gets the item, the current favourite flag
/// and a callback through its constructor. Because it is a separate route,
/// it does not rebuild when the parent calls setState, so it keeps its own
/// local copy of the flag (a weakness fixed in version 2).
class FoodDetailScreen extends StatefulWidget {
  const FoodDetailScreen({
    super.key,
    required this.item,
    required this.isFavourite,
    required this.onToggleFavourite,
  });

  final FoodItem item;
  final bool isFavourite;
  final ValueChanged<FoodItem> onToggleFavourite;

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen> {
  late bool _isFavourite = widget.isFavourite;

  void _toggleFavourite() {
    widget.onToggleFavourite(widget.item); // callback up to the parent
    setState(() => _isFavourite = !_isFavourite);
  }

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete this item?'),
        content: Text('"${widget.item.title}" will be removed from the menu.'),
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

    if (!mounted) return;
    if (confirmed == true) {
      Navigator.pop(context, true); // result goes back to the list screen
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        // Going back normally returns false (nothing deleted).
        leading: BackButton(onPressed: () => Navigator.pop(context, false)),
        title: Text(item.title),
        actions: [
          IconButton(
            icon: Icon(_isFavourite ? Icons.favorite : Icons.favorite_border),
            color: _isFavourite ? theme.colorScheme.error : null,
            onPressed: _toggleFavourite,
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
              onPressed: _toggleFavourite,
              icon: Icon(
                  _isFavourite ? Icons.favorite : Icons.favorite_border),
              label: Text(_isFavourite
                  ? 'Remove from favourites'
                  : 'Add to favourites'),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: theme.colorScheme.error,
                foregroundColor: theme.colorScheme.onError,
              ),
              onPressed: _confirmDelete,
              icon: const Icon(Icons.delete),
              label: const Text('Delete'),
            ),
          ],
        ),
      ),
    );
  }
}
