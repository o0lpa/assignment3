import 'package:flutter/material.dart';

import '../models/food_item.dart';

const List<FoodItem> sampleMenu = [
  FoodItem(
    id: 'f1',
    title: 'Chicken Kabsa',
    subtitle: 'Spiced rice with roasted chicken.',
    price: 35,
    icon: Icons.rice_bowl,
  ),
  FoodItem(
    id: 'f2',
    title: 'Margherita Pizza',
    subtitle: 'Tomato sauce, mozzarella and basil.',
    price: 42,
    icon: Icons.local_pizza,
  ),
  FoodItem(
    id: 'f3',
    title: 'Beef Burger',
    subtitle: 'Grilled beef patty with cheese and fries.',
    price: 38,
    icon: Icons.lunch_dining,
  ),
  FoodItem(
    id: 'f4',
    title: 'Chicken Shawarma',
    subtitle: 'Wrapped with garlic sauce and pickles.',
    price: 18,
    icon: Icons.kebab_dining,
  ),
  FoodItem(
    id: 'f5',
    title: 'Caesar Salad',
    subtitle: 'Lettuce, croutons and parmesan.',
    price: 25,
    icon: Icons.eco,
  ),
  FoodItem(
    id: 'f6',
    title: 'Kunafa',
    subtitle: 'Warm kunafa with cheese and syrup.',
    price: 22,
    icon: Icons.cake,
  ),
];
