import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../tool/generate_material_ui.dart' as generator;

void main() {
  test('the material_ui copies are up to date', () {
    generator.generatedFiles(Directory.current.path).forEach((path, content) {
      expect(
        File(path).readAsStringSync(),
        content,
        reason:
            '$path is out of date: run `dart run tool/generate_material_ui.dart`.',
      );
    });
  });
}
