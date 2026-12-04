// Generates the package:material_ui copy of the widget and its tests from the
// package:flutter/material.dart sources.
//
// Run from the package root after editing lib/src/flutter_dropdown_search.dart
// or test/flutter_dropdown_search_test.dart:
//
//   dart run tool/generate_material_ui.dart
//
// test/generated_files_test.dart fails while the copies are out of date.

import 'dart:io';

const _generatedHeader =
    '// GENERATED FILE, DO NOT EDIT: run `dart run tool/generate_material_ui.dart`.\n'
    '// Generated from %SOURCE%.\n';

const _legacyImport =
    '// ignore: deprecated_member_use\n'
    "import 'package:flutter/material.dart';\n";

const _modernImport = "import 'package:material_ui/material_ui.dart';\n";

/// One file to generate: [target] is [source] with each key of [replace]
/// replaced by its value. Every key must occur in [source].
class _Generated {
  const _Generated(this.source, this.target, this.replace);

  final String source;
  final String target;
  final Map<String, String> replace;
}

/// The note at the top of each source library, replaced in its copy.
const _sourceNote =
    '// This file serves apps built on package:flutter/material.dart, which Flutter\n'
    '// 3.47 deprecated in favor of package:material_ui. The copy in\n'
    '// lib/src/material_ui/ for apps built on package:material_ui is generated from\n'
    '// this file: after editing it, run `dart run tool/generate_material_ui.dart`.\n'
    '$_legacyImport';

const _files = [
  _Generated(
    'lib/src/flutter_dropdown_search.dart',
    'lib/src/material_ui/flutter_dropdown_search.dart',
    {
      _sourceNote: _modernImport,
      "import 'types.dart';\n": "import '../types.dart';\n",
    },
  ),
  _Generated(
    'lib/src/flutter_dropdown_search_theme.dart',
    'lib/src/material_ui/flutter_dropdown_search_theme.dart',
    {_sourceNote: _modernImport},
  ),
  _Generated(
    'test/flutter_dropdown_search_test.dart',
    'test/material_ui/flutter_dropdown_search_test.dart',
    {
      '// Tests the library for apps built on package:flutter/material.dart.\n'
              '// material_ui/flutter_dropdown_search_test.dart is generated from this file:\n'
              '// after editing it, run `dart run tool/generate_material_ui.dart`.\n':
          '// Tests the library for apps built on package:material_ui.\n',
      _legacyImport: _modernImport,
      "import 'package:flutter_dropdown_search/flutter_dropdown_search.dart';\n":
          "import 'package:flutter_dropdown_search/material_ui.dart';\n",
    },
  ),
];

/// The generated files, by path relative to [root], with their contents.
Map<String, String> generatedFiles(String root) {
  return {for (final file in _files) file.target: _generate(root, file)};
}

String _generate(String root, _Generated file) {
  var content = File('$root/${file.source}').readAsStringSync();
  file.replace.forEach((from, to) {
    if (!content.contains(from)) {
      throw StateError(
        '${file.source} no longer contains the text this generator replaces:'
        '\n$from\nUpdate tool/generate_material_ui.dart.',
      );
    }
    content = content.replaceAll(from, to);
  });
  return _generatedHeader.replaceAll('%SOURCE%', file.source) + content;
}

void main() {
  final root = Directory.current.path;
  generatedFiles(root).forEach((path, content) {
    File('$root/$path')
      ..createSync(recursive: true)
      ..writeAsStringSync(content);
    stdout.writeln('Wrote $path');
  });
}
