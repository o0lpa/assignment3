import 'package:flutter/material.dart';

/// A menu item. It is passed from the list screen to the detail screen
/// through the detail screen's constructor.
class FoodItem {
  final String id;
  final String title;
  final String subtitle;
  final double price;
  final IconData icon;

  const FoodItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.icon,
  });
}
