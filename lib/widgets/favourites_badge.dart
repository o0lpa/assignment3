import 'package:flutter/material.dart';

import '../state/menu_scope.dart';

/// A heart icon with the number of favourites. It listens to the shared
/// MenuStore itself, so it updates immediately from any screen.
class FavouritesBadge extends StatelessWidget {
  const FavouritesBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final store = MenuScope.of(context);
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => Badge(
        isLabelVisible: store.favouriteCount > 0,
        label: Text('${store.favouriteCount}'),
        child: const Icon(Icons.favorite),
      ),
    );
  }
}
