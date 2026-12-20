import 'package:flutter/foundation.dart';

import '../models/food_item.dart';

/// VERSION 2 - shared model.
/// Holds only shared app data (menu items + favourites), no UI-only values
/// such as the selected tab or whether a dialog is open.
/// State changes only inside these methods, followed by notifyListeners().
class MenuStore extends ChangeNotifier {
  MenuStore(List<FoodItem> initialItems) : _items = List.of(initialItems);

  final List<FoodItem> _items;
  final Set<String> _favouriteIds = {};

  List<FoodItem> get items => List.unmodifiable(_items);

  List<FoodItem> get favourites =>
      List.unmodifiable(_items.where((i) => _favouriteIds.contains(i.id)));

  int get favouriteCount => _favouriteIds.length;

  bool isFavourite(FoodItem item) => _favouriteIds.contains(item.id);

  void toggleFavourite(FoodItem item) {
    if (!_favouriteIds.remove(item.id)) {
      _favouriteIds.add(item.id);
    }
    notifyListeners();
  }

  void remove(FoodItem item) {
    if (_items.remove(item)) {
      _favouriteIds.remove(item.id);
      notifyListeners();
    }
  }
}
