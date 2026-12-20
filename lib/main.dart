import 'package:flutter/material.dart';

import 'data/sample_menu.dart';
import 'screens/home_screen.dart';
import 'state/menu_scope.dart';
import 'state/menu_store.dart';

void main() {
  // One shared model for the whole app, placed above MaterialApp
  // so every route (every screen) can read it.
  final store = MenuStore(sampleMenu);
  runApp(MenuScope(store: store, child: const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _mode = ThemeMode.system; // follows system by default

  // Fixed colors are allowed inside the theme definition only.
  ThemeData _buildTheme(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: brightness,
    );
    final base = ThemeData(useMaterial3: true, colorScheme: scheme);
    return base.copyWith(
      textTheme: base.textTheme.apply(fontFamily: 'Poppins'),
    );
  }

  void _toggleTheme(bool isDarkNow) {
    setState(() => _mode = isDarkNow ? ThemeMode.light : ThemeMode.dark);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Assignment 3',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      themeMode: _mode,
      home: HomeScreen(onToggleTheme: _toggleTheme),
    );
  }
}
