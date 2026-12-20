import 'package:flutter/material.dart';

/// A heart icon with a counter on it.
class FavouritesBadge extends StatelessWidget {
  const FavouritesBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Badge(
      isLabelVisible: count > 0,
      label: Text('$count'),
      child: const Icon(Icons.favorite),
    );
  }
}
