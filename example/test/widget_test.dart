import 'package:flutter_dropdown_search_example/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('every dropdown of the example works', (tester) async {
    await tester.pumpWidget(const ExampleApp());
    final fields = find.byType(TextField);

    // Strings.
    await tester.tap(fields.at(0));
    await tester.enterText(fields.at(0), 'bang');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bangladesh'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, 'Bangladesh'), findsOneWidget);

    // Objects, searched by email.
    await tester.tap(fields.at(1));
    await tester.enterText(fields.at(1), 'grace@');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Grace Hopper'));
    await tester.pumpAndSettle();
    expect(find.text('Picked user #3, grace@example.com'), findsOneWidget);

    // Async.
    await tester.tap(fields.at(2));
    await tester.enterText(fields.at(2), 'dha');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.tap(find.text('Dhaka'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, 'Dhaka'), findsOneWidget);

    // Plain dropdown.
    expect(find.widgetWithText(TextField, 'Medium'), findsOneWidget);
    final sizeField = find.widgetWithText(TextField, 'Medium');
    await tester.ensureVisible(sizeField);
    await tester.pumpAndSettle();
    await tester.tap(sizeField);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Large'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Submit'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Country: Bangladesh, user: Grace Hopper, city: Dhaka, size: Large',
      ),
      findsOneWidget,
    );
  });

  Material listMaterial(WidgetTester tester) => tester.widget<Material>(
    find
        .ancestor(
          of: find.byType(ListView).last,
          matching: find.byType(Material),
        )
        .first,
  );

  testWidgets('the dropdown takes the theme of a material_ui app', (
    tester,
  ) async {
    await tester.pumpWidget(const ExampleApp(themeMode: ThemeMode.light));
    await tester.tap(find.byType(TextField).first);
    await tester.pumpAndSettle();

    final light = buildTheme(Brightness.light);
    final material = listMaterial(tester);
    expect(material.color, light.colorScheme.surfaceContainer);
    expect(material.elevation, 6);
  });

  testWidgets('the theme button switches light and dark', (tester) async {
    await tester.pumpWidget(const ExampleApp(themeMode: ThemeMode.light));
    await tester.tap(find.byTooltip('Light theme'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Dark theme'), findsOneWidget);

    await tester.tap(find.byType(TextField).first);
    await tester.pumpAndSettle();
    final dark = buildTheme(Brightness.dark).colorScheme;
    final material = listMaterial(tester);
    expect(material.color, dark.surfaceContainer);
    expect(material.elevation, 0);
    final shape = material.shape! as RoundedRectangleBorder;
    expect(shape.side.color, dark.outlineVariant);
  });
}
