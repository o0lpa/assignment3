import 'package:flutter/material.dart';

import '../screens/about_screen.dart';
import '../screens/menu_screen.dart';
import '../screens/registration_screen.dart';
import 'favourites_badge.dart';

/// The drawer shown on every top-level screen.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  /// Closes the drawer, pops back to Home (the first route),
  /// then pushes [screen] with a MaterialPageRoute.
  /// When [screen] is null we just stay on Home.
  void _go(BuildContext context, Widget? screen) {
    final navigator = Navigator.of(context);
    navigator.pop(); // close the drawer
    navigator.popUntil((route) => route.isFirst);
    if (screen != null) {
      navigator.push(MaterialPageRoute(builder: (_) => screen));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: theme.colorScheme.primaryContainer),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Restaurant',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  const FavouritesBadge(), // same shared count on every screen
                ],
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () => _go(context, null),
          ),
          ListTile(
            leading: const Icon(Icons.restaurant_menu),
            title: const Text('Menu'),
            onTap: () => _go(context, const MenuScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text('Favourites'),
            onTap: () => _go(context, const MenuScreen(initialTab: 1)),
          ),
          ListTile(
            leading: const Icon(Icons.app_registration),
            title: const Text('Registration (A2)'),
            onTap: () => _go(context, const RegistrationScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About'),
            onTap: () => _go(context, const AboutScreen()),
          ),
        ],
      ),
    );
  }
}
