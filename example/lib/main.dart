// An app made with `flutter create` on Flutter 3.47 or later uses
// package:material_ui, so it imports the material_ui library of
// flutter_dropdown_search. An app that imports package:flutter/material.dart
// imports package:flutter_dropdown_search/flutter_dropdown_search.dart.

import 'package:flutter_dropdown_search/material_ui.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatefulWidget {
  const ExampleApp({super.key, this.themeMode = ThemeMode.system});

  /// The theme mode the app starts in.
  final ThemeMode themeMode;

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  late ThemeMode _themeMode = widget.themeMode;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Dropdown Search',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: _themeMode,
      home: HomePage(
        themeMode: _themeMode,
        onThemeModeChanged: (mode) => setState(() => _themeMode = mode),
      ),
    );
  }
}

/// One theme per brightness. Every dropdown takes its colors from the color
/// scheme, its field from the input decoration theme, and its list from the
/// FlutterDropdownSearchTheme extension, so all of them switch with the mode.
ThemeData buildTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
    seedColor: Colors.indigo,
    brightness: brightness,
  );
  const radius = BorderRadius.all(Radius.circular(12));
  return ThemeData(
    colorScheme: scheme,
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
      border: const OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: scheme.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: scheme.error),
      ),
    ),
    extensions: [
      FlutterDropdownSearchTheme(
        dropdownBorderRadius: radius,
        // Shadows barely show on a dark page: rely on an outline instead.
        dropdownElevation: brightness == Brightness.light ? 6 : 0,
        dropdownBorderSide: brightness == Brightness.light
            ? BorderSide.none
            : BorderSide(color: scheme.outlineVariant),
        selectedItemColor: scheme.secondaryContainer.withValues(alpha: 0.6),
      ),
    ],
  );
}

const countries = [
  'Afghanistan', 'Albania', 'Algeria', 'Andorra', 'Angola', 'Argentina', //
  'Armenia', 'Australia', 'Austria', 'Azerbaijan', 'Bangladesh', 'Belgium',
  'Brazil', 'Canada', 'Chile', 'China', 'Denmark', 'Egypt', 'Finland',
  'France', 'Germany', 'India', 'Japan', 'Mexico', 'Nepal', 'Norway',
  'Portugal', 'Spain', 'Sweden', 'United Kingdom', 'United States',
];

/// An item type of your own: the dropdown is not limited to strings.
class User {
  const User(this.id, this.name, this.email);

  final int id;
  final String name;
  final String email;
}

const users = [
  User(1, 'Ada Lovelace', 'ada@example.com'),
  User(2, 'Alan Turing', 'alan@example.com'),
  User(3, 'Grace Hopper', 'grace@example.com'),
  User(4, 'Linus Torvalds', 'linus@example.com'),
  User(5, 'Margaret Hamilton', 'margaret@example.com'),
];

/// Stands in for a request to a server.
Future<List<String>> searchCities(String query) async {
  await Future<void>.delayed(const Duration(milliseconds: 600));
  const cities = [
    'Amsterdam', 'Athens', 'Bangkok', 'Barcelona', 'Berlin', 'Chittagong', //
    'Dhaka', 'Dubai', 'Istanbul', 'Kolkata', 'Lisbon', 'London', 'Madrid',
    'Mumbai', 'New York', 'Paris', 'Rome', 'Seoul', 'Sydney', 'Tokyo',
  ];
  final needle = query.toLowerCase();
  return cities.where((c) => c.toLowerCase().contains(needle)).toList();
}

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _formKey = GlobalKey<FormState>();
  final _countryController = TextEditingController();
  User? _user;
  String? _city;
  String? _size;

  @override
  void dispose() {
    _countryController.dispose();
    super.dispose();
  }

  void _submit() {
    final messenger = ScaffoldMessenger.of(context);
    if (!_formKey.currentState!.validate()) return;
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          'Country: ${_countryController.text}, user: ${_user?.name}, '
          'city: $_city, size: $_size',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Dropdown Search'),
        actions: [
          _ThemeModeButton(widget.themeMode, widget.onThemeModeChanged),
        ],
      ),
      body: Form(
        key: _formKey,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              children: [
                _Section(
                  title: 'A list of strings',
                  subtitle: 'Type to filter, or keep text that is not listed.',
                  child: FlutterDropdownSearch<String>(
                    textController: _countryController,
                    items: countries,
                    hintText: 'Search a country',
                    noItemsFoundText: 'No country found',
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.public),
                    ),
                    validator: (text) =>
                        text == null || text.isEmpty ? 'Pick a country' : null,
                  ),
                ),
                _Section(
                  title: 'Your own objects',
                  subtitle: 'Search users by name or email.',
                  footer: _user == null
                      ? null
                      : 'Picked user #${_user!.id}, ${_user!.email}',
                  child: FlutterDropdownSearch<User>(
                    items: users,
                    itemAsString: (user) => user.name,
                    filter: (user, query) {
                      final q = query.toLowerCase();
                      return user.name.toLowerCase().contains(q) ||
                          user.email.contains(q);
                    },
                    itemBuilder: (context, user, isHighlighted, isSelected) =>
                        ListTile(
                          leading: CircleAvatar(
                            backgroundColor: isSelected
                                ? scheme.primary
                                : scheme.primaryContainer,
                            foregroundColor: isSelected
                                ? scheme.onPrimary
                                : scheme.onPrimaryContainer,
                            child: Text(user.name[0]),
                          ),
                          title: Text(user.name),
                          subtitle: Text(user.email),
                          trailing: isSelected
                              ? Icon(Icons.check, color: scheme.primary)
                              : null,
                        ),
                    decoration: const InputDecoration(
                      labelText: 'User',
                      prefixIcon: Icon(Icons.person_search),
                    ),
                    onSelected: (user) => setState(() => _user = user),
                    onCleared: () => setState(() => _user = null),
                  ),
                ),
                _Section(
                  title: 'Loaded from a server',
                  subtitle: 'Results arrive after a short, simulated delay.',
                  child: FlutterDropdownSearch<String>(
                    asyncItems: searchCities,
                    hintText: 'Search a city',
                    noItemsFoundText: 'No city found',
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.location_city),
                    ),
                    onSelected: (city) => setState(() => _city = city),
                  ),
                ),
                _Section(
                  title: 'A plain dropdown',
                  subtitle: 'No typing, just a choice.',
                  child: FlutterDropdownSearch<String>(
                    items: const ['Small', 'Medium', 'Large'],
                    initialItem: 'Medium',
                    searchable: false,
                    showClearButton: false,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.straighten),
                    ),
                    onSelected: (size) => setState(() => _size = size),
                  ),
                ),
                const SizedBox(height: 8),
                FilledButton(onPressed: _submit, child: const Text('Submit')),
                // Room to scroll the fields up, to see the lists open upward
                // near the bottom of the screen.
                const SizedBox(height: 300),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Cycles through the system, light and dark theme modes.
class _ThemeModeButton extends StatelessWidget {
  const _ThemeModeButton(this.mode, this.onChanged);

  final ThemeMode mode;
  final ValueChanged<ThemeMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final (icon, label, next) = switch (mode) {
      ThemeMode.system => (
        Icons.brightness_auto,
        'System theme',
        ThemeMode.light,
      ),
      ThemeMode.light => (Icons.light_mode, 'Light theme', ThemeMode.dark),
      ThemeMode.dark => (Icons.dark_mode, 'Dark theme', ThemeMode.system),
    };
    return IconButton(
      icon: Icon(icon),
      tooltip: label,
      onPressed: () => onChanged(next),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.subtitle,
    required this.child,
    this.footer,
  });

  final String title;
  final String subtitle;
  final Widget child;
  final String? footer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          child,
          if (footer != null)
            Padding(
              padding: const EdgeInsets.only(top: 8, left: 4),
              child: Text(
                footer!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
