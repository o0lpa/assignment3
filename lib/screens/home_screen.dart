import 'package:flutter/material.dart';

import '../widgets/app_drawer.dart';
import '../widgets/favourites_badge.dart';
import 'about_screen.dart';
import 'menu_screen.dart';
import 'registration_screen.dart';

/// The home screen that links to all the other screens.
class HomeScreen extends StatelessWidget {
  final void Function(bool isDarkNow) onToggleTheme;
  const HomeScreen({super.key, required this.onToggleTheme});

  void _open(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: theme.colorScheme.primaryContainer,
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => onToggleTheme(isDark),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: FavouritesBadge(),
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Welcome', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text(
            'Choose where to go',
            style: theme.textTheme.bodyLarge
                ?.copyWith(color: theme.colorScheme.secondary),
          ),
          const SizedBox(height: 16),
          _HomeCard(
            icon: Icons.restaurant_menu,
            title: 'Menu',
            subtitle: 'Browse dishes and pick favourites',
            onTap: () => _open(context, const MenuScreen()),
          ),
          _HomeCard(
            icon: Icons.app_registration,
            title: 'Registration',
            subtitle: 'Assignment 2 form',
            onTap: () => _open(context, const RegistrationScreen()),
          ),
          _HomeCard(
            icon: Icons.info_outline,
            title: 'About',
            subtitle: 'About this app',
            onTap: () => _open(context, const AboutScreen()),
          ),
        ],
      ),
    );
  }
}

class _HomeCard extends StatelessWidget {
  const _HomeCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, size: 32),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
