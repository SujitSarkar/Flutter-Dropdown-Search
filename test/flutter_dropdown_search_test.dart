// Tests the library for apps built on package:flutter/material.dart.
// material_ui/flutter_dropdown_search_test.dart is generated from this file:
// after editing it, run `dart run tool/generate_material_ui.dart`.

import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dropdown_search/flutter_dropdown_search.dart';
import 'package:flutter_test/flutter_test.dart';

const _countries = ['Albania', 'Algeria', 'Andorra', 'Angola', 'Argentina'];

class _User {
  const _User(this.id, this.name);
  final int id;
  final String name;
}

const _users = [_User(1, 'Ada'), _User(2, 'Grace'), _User(3, 'Linus')];

Widget _app(Widget child, {bool atBottom = false, ThemeData? theme}) {
  return MaterialApp(
    theme: theme,
    home: Scaffold(
      body: Column(
        children: [
          if (atBottom) const Spacer(),
          Padding(padding: const EdgeInsets.all(16), child: child),
        ],
      ),
    ),
  );
}

Finder _inList(String text) =>
    find.descendant(of: find.byType(ListView), matching: find.text(text));

void main() {
  testWidgets('tapping the field lists every item', (tester) async {
    await tester.pumpWidget(_app(FlutterDropdownSearch(items: _countries)));
    expect(find.byType(ListView), findsNothing);

    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();

    for (final country in _countries) {
      expect(_inList(country), findsOneWidget);
    }
  });

  testWidgets('typing filters the items, ignoring case', (tester) async {
    await tester.pumpWidget(_app(FlutterDropdownSearch(items: _countries)));
    await tester.tap(find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'AN');
    await tester.pumpAndSettle();

    expect(_inList('Andorra'), findsOneWidget);
    expect(_inList('Angola'), findsOneWidget);
    expect(_inList('Albania'), findsOneWidget);
    expect(_inList('Algeria'), findsNothing);
  });

  testWidgets('picking an item fills the field and closes the list', (
    tester,
  ) async {
    final controller = TextEditingController();
    String? picked;
    await tester.pumpWidget(
      _app(
        FlutterDropdownSearch(
          textController: controller,
          items: _countries,
          onSelected: (value) => picked = value,
        ),
      ),
    );
    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();
    await tester.tap(_inList('Angola'));
    await tester.pumpAndSettle();

    expect(controller.text, 'Angola');
    expect(picked, 'Angola');
    expect(find.byType(ListView), findsNothing);
  });

  testWidgets('reopening after a pick lists every item again', (tester) async {
    await tester.pumpWidget(_app(FlutterDropdownSearch(items: _countries)));
    await tester.tap(find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'Ango');
    await tester.pumpAndSettle();
    await tester.tap(_inList('Angola'));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();
    expect(_inList('Albania'), findsOneWidget);
    expect(_inList('Argentina'), findsOneWidget);
  });

  testWidgets('free text that matches no item is kept (issue-free input)', (
    tester,
  ) async {
    final controller = TextEditingController();
    await tester.pumpWidget(
      _app(
        FlutterDropdownSearch(textController: controller, items: _countries),
      ),
    );
    await tester.tap(find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'Atlantis');
    await tester.pumpAndSettle();

    expect(controller.text, 'Atlantis');
    expect(find.byType(ListView), findsNothing);
    expect(find.text('No items found'), findsNothing);
  });

  group('objects as items (#1)', () {
    testWidgets('shows and searches with itemAsString', (tester) async {
      _User? picked;
      await tester.pumpWidget(
        _app(
          FlutterDropdownSearch<_User>(
            items: _users,
            itemAsString: (user) => user.name,
            onSelected: (user) => picked = user,
          ),
        ),
      );
      await tester.tap(find.byType(TextField));
      await tester.enterText(find.byType(TextField), 'gra');
      await tester.pumpAndSettle();

      expect(_inList('Grace'), findsOneWidget);
      expect(_inList('Ada'), findsNothing);

      await tester.tap(_inList('Grace'));
      await tester.pumpAndSettle();
      expect(picked?.id, 2);
      expect(find.widgetWithText(TextField, 'Grace'), findsOneWidget);
    });

    testWidgets('custom filter and itemBuilder', (tester) async {
      await tester.pumpWidget(
        _app(
          FlutterDropdownSearch<_User>(
            items: _users,
            itemAsString: (user) => user.name,
            filter: (user, query) => user.id.toString() == query,
            itemBuilder: (context, user, highlighted, selected) =>
                ListTile(title: Text('#${user.id} ${user.name}')),
          ),
        ),
      );
      await tester.tap(find.byType(TextField));
      await tester.enterText(find.byType(TextField), '3');
      await tester.pumpAndSettle();

      expect(find.text('#3 Linus'), findsOneWidget);
      expect(find.text('#1 Ada'), findsNothing);
    });

    testWidgets('initialItem fills the field', (tester) async {
      await tester.pumpWidget(
        _app(
          FlutterDropdownSearch<_User>(
            items: _users,
            initialItem: _users[2],
            itemAsString: (user) => user.name,
          ),
        ),
      );
      expect(find.widgetWithText(TextField, 'Linus'), findsOneWidget);

      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      expect(_inList('Ada'), findsOneWidget, reason: 'opens with all items');
    });
  });

  group('dismissing (#2)', () {
    testWidgets('tapping outside closes the list and unfocuses', (
      tester,
    ) async {
      final focusNode = FocusNode();
      await tester.pumpWidget(
        _app(FlutterDropdownSearch(items: _countries, focusNode: focusNode)),
      );
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      expect(find.byType(ListView), findsOneWidget);

      await tester.tapAt(const Offset(400, 560));
      await tester.pumpAndSettle();
      expect(find.byType(ListView), findsNothing);
      expect(focusNode.hasFocus, isFalse);
    });

    testWidgets('scrolling the list does not close it', (tester) async {
      await tester.pumpWidget(
        _app(
          FlutterDropdownSearch(
            items: List.generate(30, (i) => 'Item $i'),
            dropdownHeight: 120,
          ),
        ),
      );
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      await tester.drag(find.byType(ListView), const Offset(0, -100));
      await tester.pumpAndSettle();
      expect(find.byType(ListView), findsOneWidget);
    });

    testWidgets('dismissOnTapOutside: false keeps it open on mobile', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(
          FlutterDropdownSearch(items: _countries, dismissOnTapOutside: false),
        ),
      );
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(400, 560));
      await tester.pumpAndSettle();
      expect(find.byType(ListView), findsOneWidget);
    }, variant: TargetPlatformVariant.only(TargetPlatform.android));

    testWidgets('Escape closes the list', (tester) async {
      await tester.pumpWidget(_app(FlutterDropdownSearch(items: _countries)));
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byType(ListView), findsNothing);
    });

    testWidgets('the dropdown icon toggles the list', (tester) async {
      await tester.pumpWidget(_app(FlutterDropdownSearch(items: _countries)));
      await tester.tap(find.byIcon(Icons.arrow_drop_down));
      await tester.pumpAndSettle();
      expect(find.byType(ListView), findsOneWidget);

      await tester.tap(find.byIcon(Icons.arrow_drop_down));
      await tester.pumpAndSettle();
      expect(find.byType(ListView), findsNothing);
    });
  });

  testWidgets('uses the given focusNode (#3)', (tester) async {
    final focusNode = FocusNode();
    await tester.pumpWidget(
      _app(FlutterDropdownSearch(items: _countries, focusNode: focusNode)),
    );
    focusNode.requestFocus();
    await tester.pumpAndSettle();
    expect(find.byType(ListView), findsOneWidget);

    focusNode.unfocus();
    await tester.pumpAndSettle();
    expect(find.byType(ListView), findsNothing);
  });

  testWidgets('the clear button clears the field', (tester) async {
    final controller = TextEditingController(text: 'Angola');
    var cleared = false;
    String? changed;
    await tester.pumpWidget(
      _app(
        FlutterDropdownSearch(
          textController: controller,
          items: _countries,
          onCleared: () => cleared = true,
          onChanged: (text) => changed = text,
        ),
      ),
    );
    await tester.tap(find.byIcon(Icons.clear));
    await tester.pump();

    expect(controller.text, isEmpty);
    expect(cleared, isTrue);
    expect(changed, '');
    expect(find.byIcon(Icons.clear), findsNothing);
  });

  testWidgets('arrow keys and Enter pick an item', (tester) async {
    String? picked;
    await tester.pumpWidget(
      _app(
        FlutterDropdownSearch(
          items: _countries,
          onSelected: (value) => picked = value,
        ),
      ),
    );
    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();

    expect(picked, 'Algeria');
    expect(find.byType(ListView), findsNothing);
  });

  testWidgets('arrow up wraps to the last item', (tester) async {
    String? picked;
    await tester.pumpWidget(
      _app(
        FlutterDropdownSearch(
          items: _countries,
          onSelected: (value) => picked = value,
        ),
      ),
    );
    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(picked, 'Argentina');
  });

  testWidgets('noItemsFoundText shows when nothing matches', (tester) async {
    await tester.pumpWidget(
      _app(
        FlutterDropdownSearch(
          items: _countries,
          noItemsFoundText: 'No items found',
        ),
      ),
    );
    await tester.tap(find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.text('No items found'), findsOneWidget);
  });

  testWidgets('emptyBuilder gets the query', (tester) async {
    await tester.pumpWidget(
      _app(
        FlutterDropdownSearch(
          items: _countries,
          emptyBuilder: (context, query) => Text('Nothing for "$query"'),
        ),
      ),
    );
    await tester.tap(find.byType(TextField));
    await tester.enterText(find.byType(TextField), ' zzz ');
    await tester.pumpAndSettle();
    expect(find.text('Nothing for "zzz"'), findsOneWidget);
  });

  group('asyncItems', () {
    testWidgets('loads, debounces and shows results', (tester) async {
      final queries = <String>[];
      await tester.pumpWidget(
        _app(
          FlutterDropdownSearch<String>(
            asyncItems: (query) async {
              queries.add(query);
              await Future<void>.delayed(const Duration(milliseconds: 100));
              return _countries
                  .where((c) => c.toLowerCase().startsWith(query.toLowerCase()))
                  .toList();
            },
          ),
        ),
      );
      await tester.tap(find.byType(TextField));
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 100));
      expect(_inList('Albania'), findsOneWidget);
      expect(queries, ['']);

      await tester.enterText(find.byType(TextField), 'a');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.enterText(find.byType(TextField), 'ang');
      await tester.pump(const Duration(milliseconds: 300));
      expect(queries, ['', 'ang'], reason: 'typing is debounced');
      await tester.pump(const Duration(milliseconds: 100));

      expect(_inList('Angola'), findsOneWidget);
      expect(_inList('Albania'), findsNothing);
    });

    testWidgets('drops responses that arrive out of order', (tester) async {
      final pending = <String, Completer<List<String>>>{};
      await tester.pumpWidget(
        _app(
          FlutterDropdownSearch<String>(
            debounceDuration: Duration.zero,
            asyncItems: (query) =>
                (pending[query] = Completer<List<String>>()).future,
          ),
        ),
      );
      await tester.tap(find.byType(TextField));
      await tester.pump();
      await tester.enterText(find.byType(TextField), 'old');
      await tester.enterText(find.byType(TextField), 'new');
      await tester.pump();

      pending['new']!.complete(['New result']);
      await tester.pump();
      pending['old']!.complete(['Old result']);
      await tester.pump();

      expect(_inList('New result'), findsOneWidget);
      expect(_inList('Old result'), findsNothing);
    });

    testWidgets('shows errorBuilder when loading fails', (tester) async {
      await tester.pumpWidget(
        _app(
          FlutterDropdownSearch<String>(
            asyncItems: (query) => Future.error(StateError('offline')),
            errorBuilder: (context, error) => Text('Error: $error'),
          ),
        ),
      );
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      expect(find.text('Error: Bad state: offline'), findsOneWidget);
    });

    testWidgets('waits for minSearchLength characters', (tester) async {
      final queries = <String>[];
      await tester.pumpWidget(
        _app(
          FlutterDropdownSearch<String>(
            minSearchLength: 2,
            debounceDuration: Duration.zero,
            asyncItems: (query) async {
              queries.add(query);
              return [query];
            },
          ),
        ),
      );
      await tester.tap(find.byType(TextField));
      await tester.enterText(find.byType(TextField), 'a');
      await tester.pumpAndSettle();
      expect(queries, isEmpty);

      await tester.enterText(find.byType(TextField), 'ab');
      await tester.pumpAndSettle();
      expect(queries, ['ab']);
    });
  });

  testWidgets('validator works inside a Form', (tester) async {
    final formKey = GlobalKey<FormState>();
    await tester.pumpWidget(
      _app(
        Form(
          key: formKey,
          child: FlutterDropdownSearch(
            items: _countries,
            validator: (text) =>
                text == null || text.isEmpty ? 'Required' : null,
          ),
        ),
      ),
    );
    expect(formKey.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('Required'), findsOneWidget);
  });

  testWidgets('searchable: false makes the field read-only', (tester) async {
    await tester.pumpWidget(
      _app(
        FlutterDropdownSearch(
          items: _countries,
          initialItem: 'Angola',
          searchable: false,
        ),
      ),
    );
    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.readOnly, isTrue);

    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();
    expect(_inList('Albania'), findsOneWidget);
  });

  testWidgets('a disabled field does not open', (tester) async {
    await tester.pumpWidget(
      _app(FlutterDropdownSearch(items: _countries, enabled: false)),
    );
    await tester.tap(find.byType(TextField), warnIfMissed: false);
    await tester.tap(find.byIcon(Icons.arrow_drop_down), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byType(ListView), findsNothing);
  });

  group('placement', () {
    testWidgets('opens below the field when there is room', (tester) async {
      await tester.pumpWidget(_app(FlutterDropdownSearch(items: _countries)));
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      final field = tester.getRect(find.byType(TextField));
      final list = tester.getRect(find.byType(ListView));
      expect(list.top, greaterThan(field.bottom));
      expect(list.width, field.width);
    });

    testWidgets('opens above the field near the bottom', (tester) async {
      await tester.pumpWidget(
        _app(FlutterDropdownSearch(items: _countries), atBottom: true),
      );
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      final field = tester.getRect(find.byType(TextField));
      final list = tester.getRect(find.byType(ListView));
      expect(list.bottom, lessThan(field.top));
    });

    testWidgets('openDirection: down forces it below', (tester) async {
      await tester.pumpWidget(
        _app(
          FlutterDropdownSearch(
            items: _countries,
            openDirection: DropdownOpenDirection.down,
          ),
          atBottom: true,
        ),
      );
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      final field = tester.getRect(find.byType(TextField));
      final list = tester.getRect(find.byType(ListView));
      expect(list.top, greaterThan(field.bottom));
    });

    testWidgets('dropdownHeight caps the list height', (tester) async {
      await tester.pumpWidget(
        _app(
          FlutterDropdownSearch(
            items: List.generate(50, (i) => 'Item $i'),
            dropdownHeight: 120,
          ),
        ),
      );
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      expect(tester.getSize(find.byType(ListView)).height, 120);
    });

    testWidgets('stays above the on-screen keyboard', (tester) async {
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _app(FlutterDropdownSearch(items: List.generate(50, (i) => 'Item $i'))),
      );
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      expect(tester.getSize(find.byType(ListView)).height, 280);

      // A 300 logical pixel keyboard opens.
      tester.view.viewInsets = FakeViewPadding(
        bottom: 300 * tester.view.devicePixelRatio,
      );
      await tester.pumpAndSettle();
      final list = tester.getRect(find.byType(ListView));
      expect(list.bottom, lessThanOrEqualTo(600 - 300 - 8));
      expect(list.height, lessThan(280));
    });

    testWidgets('follows the field when the page scrolls', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ListView(
              children: [
                const SizedBox(height: 100),
                FlutterDropdownSearch(
                  items: _countries,
                  dismissOnTapOutside: false,
                ),
                const SizedBox(height: 2000),
              ],
            ),
          ),
        ),
      );
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      final scrollable = find.byType(Scrollable).first;
      tester.state<ScrollableState>(scrollable).position.jumpTo(50);
      await tester.pumpAndSettle();
      final field = tester.getRect(find.byType(TextField));
      final list = tester.getRect(find.byType(ListView).last);
      expect(field.top, 50, reason: 'the page scrolled by 50');
      expect(list.top, closeTo(field.bottom + 4, 0.5));
    });
  });

  testWidgets('swapping the items while open updates the list', (tester) async {
    Widget build(List<String> items) =>
        _app(FlutterDropdownSearch(items: items));
    await tester.pumpWidget(build(_countries));
    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();
    await tester.pumpWidget(build(const ['Zambia']));
    await tester.pumpAndSettle();
    expect(_inList('Zambia'), findsOneWidget);
    expect(_inList('Albania'), findsNothing);
  });

  group('look', () {
    Material listMaterial(WidgetTester tester) => tester.widget<Material>(
      find
          .ancestor(of: find.byType(ListView), matching: find.byType(Material))
          .first,
    );

    for (final brightness in Brightness.values) {
      testWidgets('follows the ${brightness.name} color scheme', (
        tester,
      ) async {
        final theme = ThemeData(
          colorSchemeSeed: Colors.teal,
          brightness: brightness,
        );
        await tester.pumpWidget(
          _app(FlutterDropdownSearch(items: _countries), theme: theme),
        );
        await tester.tap(find.byType(TextField));
        await tester.pumpAndSettle();

        final scheme = theme.colorScheme;
        final material = listMaterial(tester);
        expect(material.color, scheme.surfaceContainer);
        expect(material.shadowColor, scheme.shadow);
        final shape = material.shape! as RoundedRectangleBorder;
        expect(shape.side.color, scheme.outlineVariant.withValues(alpha: 0.6));
        final text = tester.widget<Text>(_inList('Albania'));
        expect(text.style?.color, scheme.onSurface);
      });
    }

    testWidgets('switching the theme mode restyles an open list', (
      tester,
    ) async {
      Widget build(ThemeMode mode) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        darkTheme: ThemeData(
          colorSchemeSeed: Colors.teal,
          brightness: Brightness.dark,
        ),
        themeMode: mode,
        home: Scaffold(body: FlutterDropdownSearch(items: _countries)),
      );
      await tester.pumpWidget(build(ThemeMode.light));
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      await tester.pumpWidget(build(ThemeMode.dark));
      await tester.pumpAndSettle();

      final dark = ThemeData(
        colorSchemeSeed: Colors.teal,
        brightness: Brightness.dark,
      ).colorScheme;
      expect(listMaterial(tester).color, dark.surfaceContainer);
      expect(
        tester.widget<Text>(_inList('Albania')).style?.color,
        dark.onSurface,
      );
    });

    testWidgets('FlutterDropdownSearchTheme styles it, the widget wins', (
      tester,
    ) async {
      const radius = BorderRadius.all(Radius.circular(20));
      final theme = ThemeData(
        extensions: const [
          FlutterDropdownSearchTheme(
            dropdownBgColor: Color(0xFF112233),
            dropdownBorderRadius: radius,
            dropdownBorderSide: BorderSide.none,
            dropdownElevation: 9,
            dropdownTextStyle: TextStyle(fontSize: 21),
          ),
        ],
      );
      await tester.pumpWidget(
        _app(
          FlutterDropdownSearch(items: _countries, dropdownElevation: 1),
          theme: theme,
        ),
      );
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();

      final material = listMaterial(tester);
      expect(material.color, const Color(0xFF112233));
      expect(material.elevation, 1, reason: 'the widget wins');
      final shape = material.shape! as RoundedRectangleBorder;
      expect(shape.borderRadius, radius);
      expect(shape.side, BorderSide.none);
      final style = tester.widget<Text>(_inList('Albania')).style!;
      expect(style.fontSize, 21);
      expect(style.color, theme.colorScheme.onSurface);
    });

    testWidgets('the field follows the InputDecorationTheme', (tester) async {
      await tester.pumpWidget(
        _app(
          FlutterDropdownSearch(items: _countries, hintText: 'Country'),
          theme: ThemeData(
            inputDecorationTheme: const InputDecorationThemeData(
              filled: true,
              border: OutlineInputBorder(),
            ),
          ),
        ),
      );
      final decoration = tester
          .widget<InputDecorator>(find.byType(InputDecorator))
          .decoration;
      expect(decoration.filled, isTrue);
      expect(decoration.border, isA<OutlineInputBorder>());
      expect(decoration.hintText, 'Country');
    });

    testWidgets('the theme can give the field a decoration', (tester) async {
      await tester.pumpWidget(
        _app(
          FlutterDropdownSearch(items: _countries),
          theme: ThemeData(
            extensions: const [
              FlutterDropdownSearchTheme(
                decoration: InputDecoration(labelText: 'From the theme'),
              ),
            ],
          ),
        ),
      );
      expect(find.text('From the theme'), findsOneWidget);
    });

    testWidgets('the picked item is marked and scrolled into view', (
      tester,
    ) async {
      final items = List.generate(60, (i) => 'Item $i');
      await tester.pumpWidget(
        _app(FlutterDropdownSearch(items: items, initialItem: 'Item 45')),
      );
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();

      final list = tester.getRect(find.byType(ListView));
      final item = tester.getRect(_inList('Item 45'));
      expect(list.contains(item.center), isTrue);
      expect(
        find.descendant(
          of: find.byType(ListView),
          matching: find.byIcon(Icons.check),
        ),
        findsOneWidget,
      );
      final style = tester.widget<Text>(_inList('Item 45')).style!;
      expect(style.fontWeight, FontWeight.w600);
    });

    testWidgets('arrow keys start from the picked item', (tester) async {
      String? picked;
      await tester.pumpWidget(
        _app(
          FlutterDropdownSearch(
            items: _countries,
            initialItem: 'Andorra',
            onSelected: (value) => picked = value,
          ),
        ),
      );
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(picked, 'Angola');
    });

    testWidgets('opens and closes with a fade', (tester) async {
      await tester.pumpWidget(_app(FlutterDropdownSearch(items: _countries)));
      await tester.tap(find.byType(TextField));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      FadeTransition fade() => tester.widget<FadeTransition>(
        find
            .ancestor(
              of: find.byType(ListView),
              matching: find.byType(FadeTransition),
            )
            .first,
      );
      expect(fade().opacity.value, inExclusiveRange(0, 1));
      await tester.pumpAndSettle();
      expect(fade().opacity.value, 1);
      expect(
        tester.widget<AnimatedRotation>(find.byType(AnimatedRotation)).turns,
        0.5,
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 40));
      expect(find.byType(ListView), findsOneWidget, reason: 'fading out');
      await tester.pumpAndSettle();
      expect(find.byType(ListView), findsNothing);
    });

    testWidgets('animationDuration: zero opens at once', (tester) async {
      await tester.pumpWidget(
        _app(
          FlutterDropdownSearch(
            items: _countries,
            animationDuration: Duration.zero,
          ),
        ),
      );
      await tester.tap(find.byType(TextField));
      await tester.pump();
      final fade = tester.widget<FadeTransition>(
        find
            .ancestor(
              of: find.byType(ListView),
              matching: find.byType(FadeTransition),
            )
            .first,
      );
      expect(fade.opacity.value, 1);
    });
  });

  group('FlutterDropdownSearchTheme', () {
    const a = FlutterDropdownSearchTheme(
      dropdownBgColor: Color(0xFF000000),
      dropdownElevation: 0,
      dropdownBorderRadius: BorderRadius.zero,
    );
    const b = FlutterDropdownSearchTheme(
      dropdownBgColor: Color(0xFFFFFFFF),
      dropdownElevation: 10,
      dropdownBorderRadius: BorderRadius.all(Radius.circular(20)),
    );

    test('lerps between light and dark values', () {
      final mid = a.lerp(b, 0.5);
      expect(mid.dropdownElevation, 5);
      expect(mid.dropdownBorderRadius, BorderRadius.circular(10));
      expect(
        mid.dropdownBgColor,
        Color.lerp(a.dropdownBgColor, b.dropdownBgColor, 0.5),
      );
    });

    test('copyWith and equality', () {
      expect(a.copyWith(), a);
      expect(a.copyWith().hashCode, a.hashCode);
      expect(a.copyWith(dropdownElevation: 10), isNot(a));
      expect(
        a.copyWith(dropdownElevation: 10).dropdownBgColor,
        a.dropdownBgColor,
      );
    });
  });
}
