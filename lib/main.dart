import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const MyApp());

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
    // Custom font applied once, via the text theme.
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
      title: 'Assignment 2',
            debugShowCheckedModeBanner: false,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      themeMode: _mode,
      home: HomeScreen(onToggleTheme: _toggleTheme),
    );
  }
}

/// Replace the body with your A1 screens, styled with theme values only.
class HomeScreen extends StatelessWidget {
  final void Function(bool isDarkNow) onToggleTheme;
  const HomeScreen({super.key, required this.onToggleTheme});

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
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Welcome', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(
              'Styled using theme values only',
              style: theme.textTheme.bodyLarge
                  ?.copyWith(color: theme.colorScheme.secondary),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RegistrationScreen()),
              ),
              child: const Text('Register'),
            ),
          ],
        ),
      ),
    );
  }
}

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  String _name = '';
  String _email = '';
  String _password = '';
  String _phone = '';
  String? _country;
  double _level = 3;

  bool _obscure = true;
  bool _autoValidate = false;

  final List<String> _countries = ['Saudi Arabia', 'Egypt', 'Jordan', 'UAE'];
  final List<Map<String, String>> _registrations = [];

  static final _emailRegex = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      setState(() {
        _registrations.add({'name': _name, 'email': _email});
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registration successful')),
      );

      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Summary'),
          content: Text(
            'Name: $_name\n'
            'Email: $_email\n'
            'Phone: $_phone\n'
            'Country: $_country\n'
            'Experience level: ${_level.round()}/5',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } else {
      // After the first failed submit, re-validate while typing.
      setState(() => _autoValidate = true);
    }
  }

  void _reset() {
    _formKey.currentState!.reset();
    setState(() {
      _autoValidate = false;
      _level = 3;
      _country = null;
      _obscure = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Registration')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          autovalidateMode: _autoValidate
              ? AutovalidateMode.onUserInteraction
              : AutovalidateMode.disabled,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Full name
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Full name',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Name is required';
                  if (v.trim().length < 3) return 'At least 3 characters';
                  return null;
                },
                onSaved: (v) => _name = v!.trim(),
              ),
              const SizedBox(height: 16),

              // Email
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Email is required';
                  if (!_emailRegex.hasMatch(v.trim())) return 'Enter a valid email';
                  return null;
                },
                onSaved: (v) => _email = v!.trim(),
              ),
              const SizedBox(height: 16),

              // Password
              TextFormField(
                obscureText: _obscure,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                        _obscure ? Icons.visibility : Icons.visibility_off),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  ),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Password is required';
                  if (v.length < 8) return 'At least 8 characters';
                  return null;
                },
                onSaved: (v) => _password = v!,
              ),
              const SizedBox(height: 16),

              // Phone (digits only)
              TextFormField(
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Phone',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Phone is required';
                  if (v.length < 9) return 'Enter at least 9 digits';
                  return null;
                },
                onSaved: (v) => _phone = v!,
              ),
              const SizedBox(height: 16),

              // Country
              DropdownButtonFormField<String>(
                initialValue: _country,
                decoration: const InputDecoration(
                  labelText: 'Country',
                  border: OutlineInputBorder(),
                ),
                items: _countries
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => _country = v),
                validator: (v) => v == null ? 'Please select a country' : null,
                onSaved: (v) => _country = v,
              ),
              const SizedBox(height: 16),

              // Terms checkbox inside a FormField
              FormField<bool>(
                initialValue: false,
                validator: (v) =>
                    (v ?? false) ? null : 'You must accept the terms',
                builder: (state) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      title: const Text('I accept the terms and conditions'),
                      value: state.value ?? false,
                      onChanged: (v) => state.didChange(v),
                    ),
                    if (state.hasError)
                      Text(
                        state.errorText!,
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: theme.colorScheme.error),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              // Slider
              Text('Experience level', style: theme.textTheme.titleMedium),
              Slider(
                value: _level,
                min: 1,
                max: 5,
                divisions: 4,
                label: _level.round().toString(),
                onChanged: (v) => setState(() => _level = v),
              ),
              const SizedBox(height: 16),

              // Buttons
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: _submit,
                      child: const Text('Submit'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _reset,
                      child: const Text('Reset'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Gesture: swipe-to-delete list of registrations
              if (_registrations.isNotEmpty) ...[
                Text('Submitted registrations (swipe to delete)',
                    style: theme.textTheme.titleMedium),
                const SizedBox(height: 8),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _registrations.length,
                  itemBuilder: (context, i) {
                    final item = _registrations[i];
                    return Dismissible(
                      key: ObjectKey(item),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 16),
                        color: theme.colorScheme.errorContainer,
                        child: Icon(Icons.delete,
                            color: theme.colorScheme.onErrorContainer),
                      ),
                      onDismissed: (_) =>
                          setState(() => _registrations.removeAt(i)),
                      child: Card(
                        child: ListTile(
                          leading: const Icon(Icons.person),
                          title: Text(item['name']!),
                          subtitle: Text(item['email']!),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}