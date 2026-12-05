// Renders the README and pub.dev screenshots into ../ex_img from the example
// app. Run from the example folder:
//
//   flutter test screenshots/screenshots_test.dart --update-goldens

import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_dropdown_search_example/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> _loadFont(String family, List<String> files) async {
  final fonts =
      '${Platform.environment['FLUTTER_ROOT']}'
      '/bin/cache/artifacts/material_fonts';
  final loader = FontLoader(family);
  for (final file in files) {
    final bytes = File('$fonts/$file').readAsBytesSync();
    loader.addFont(Future.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

void main() {
  setUpAll(() async {
    await _loadFont('Roboto', ['Roboto-Regular.ttf', 'Roboto-Medium.ttf']);
    await _loadFont('MaterialIcons', ['MaterialIcons-Regular.otf']);
  });

  Future<void> pumpApp(
    WidgetTester tester, {
    ThemeMode mode = ThemeMode.light,
  }) async {
    // Tests draw shadows as solid outlines unless told otherwise.
    debugDisableShadows = false;
    addTearDown(() => debugDisableShadows = true);
    tester.view.physicalSize = const Size(1080, 2246);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ExampleApp(themeMode: mode));
  }

  Future<void> shoot(WidgetTester tester, String name) async {
    // Hide the blinking cursor so the picture does not depend on timing.
    await tester.pump(const Duration(milliseconds: 600));
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../../ex_img/$name.png'),
    );
  }

  testWidgets('strings', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byType(TextField).first);
    await tester.pumpAndSettle();
    await shoot(tester, 'sc_1');
  });

  testWidgets('filtering, dark', (tester) async {
    await pumpApp(tester, mode: ThemeMode.dark);
    await tester.tap(find.byType(TextField).first);
    await tester.enterText(find.byType(TextField).first, 'an');
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    await shoot(tester, 'sc_2');
  });

  testWidgets('objects', (tester) async {
    await pumpApp(tester);
    final field = find.byType(TextField).at(1);
    await tester.tap(field);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Grace Hopper'));
    await tester.pumpAndSettle();
    // Reopen with the keyboard: tapping again would show a selection handle.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    await shoot(tester, 'sc_3');
  });

  testWidgets('objects, dark', (tester) async {
    await pumpApp(tester, mode: ThemeMode.dark);
    final field = find.byType(TextField).at(1);
    await tester.tap(field);
    await tester.enterText(field, 'a');
    await tester.pumpAndSettle();
    await shoot(tester, 'sc_4');
  });
}
