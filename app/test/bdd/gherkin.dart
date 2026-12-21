/// A small Gherkin runner (BDD): each Scenario of a `.feature` file becomes a
/// widget test of the real app; each step line runs the first step whose
/// pattern matches it.  A step without a definition fails the scenario, so
/// a feature can never pass by being only partly checked.  `@pending`
/// scenarios describe behaviour that needs a part not built yet; they are
/// reported as skipped with the reason, never as passed.
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

class StepDef {
  StepDef(this.pattern, this.run);
  final RegExp pattern;
  final Future<void> Function(WidgetTester tester, List<String> args) run;
}

class Scenario {
  Scenario(this.name, this.tags, this.steps);
  final String name;
  final Set<String> tags;
  final List<String> steps;
}

class Feature {
  Feature(this.name, this.path, this.scenarios);
  final String name;
  final String path;
  final List<Scenario> scenarios;
}

/// Parses Feature, Background, Scenario, Scenario Outline with Examples,
/// Given/When/Then/And/But and tags.  `#` lines are comments.
Feature parseFeature(String path) {
  final lines = File(path).readAsLinesSync();
  var featureName = path;
  final background = <String>[];
  final scenarios = <Scenario>[];
  var tags = <String>{};
  String? name;
  var steps = <String>[];
  var inBackground = false;
  var outline = false;
  List<String>? header;
  final rows = <List<String>>[];

  void close() {
    if (name == null) return;
    if (outline) {
      for (final row in rows) {
        String fill(String s) {
          var out = s;
          for (var i = 0; i < header!.length; i++) {
            out = out.replaceAll('<${header![i]}>', row[i]);
          }
          return out;
        }

        scenarios.add(
          Scenario('${fill(name!)} [${row.join(', ')}]', tags, [
            ...background,
            ...steps.map(fill),
          ]),
        );
      }
    } else {
      scenarios.add(Scenario(name!, tags, [...background, ...steps]));
    }
    name = null;
    steps = [];
    tags = {};
    outline = false;
    header = null;
    rows.clear();
  }

  final stepWord = RegExp(r'^(Given|When|Then|And|But)\s+(.*)$');
  for (final raw in lines) {
    final line = raw.trim();
    if (line.isEmpty || line.startsWith('#')) continue;
    if (line.startsWith('@')) {
      close();
      tags = {...tags, ...line.split(RegExp(r'\s+'))};
    } else if (line.startsWith('Feature:')) {
      featureName = line.substring(8).trim();
    } else if (line.startsWith('Background:')) {
      inBackground = true;
    } else if (line.startsWith('Scenario Outline:') ||
        line.startsWith('Scenario:')) {
      close();
      inBackground = false;
      outline = line.startsWith('Scenario Outline:');
      name = line.substring(line.indexOf(':') + 1).trim();
    } else if (line.startsWith('Examples:')) {
      // The header row follows.
    } else if (line.startsWith('|')) {
      final cells = line
          .substring(1, line.length - 1)
          .split('|')
          .map((c) => c.trim())
          .toList();
      if (header == null) {
        header = cells;
      } else {
        rows.add(cells);
      }
    } else if (stepWord.hasMatch(line)) {
      final text = stepWord.firstMatch(line)!.group(2)!;
      (inBackground ? background : steps).add(text);
    } else if (name == null && !inBackground) {
      // Free text under the Feature line: its description.
    } else {
      throw FormatException('$path: cannot read "$line"');
    }
  }
  close();
  return Feature(featureName, path, scenarios);
}

/// Registers one widget test per scenario of every feature in [dir].
void runFeatures(
  String dir,
  List<StepDef> steps, {
  required Future<void> Function(WidgetTester tester) setUpWorld,
  Future<void> Function(WidgetTester tester)? tearDownWorld,
}) {
  final files =
      Directory(dir)
          .listSync()
          .whereType<File>()
          .where((f) => f.path.endsWith('.feature'))
          .toList()
        ..sort((a, b) => a.path.compareTo(b.path));
  for (final file in files) {
    final feature = parseFeature(file.path);
    group('Feature: ${feature.name}', () {
      for (final scenario in feature.scenarios) {
        final pending = scenario.tags.contains('@pending');
        testWidgets('Scenario: ${scenario.name}', skip: pending, (
          tester,
        ) async {
          await setUpWorld(tester);
          for (final text in scenario.steps) {
            final step = steps.firstWhere(
              (s) => s.pattern.hasMatch(text),
              orElse: () => throw TestFailure('No step definition: "$text"'),
            );
            final m = step.pattern.firstMatch(text)!;
            try {
              await step.run(tester, [
                for (var i = 1; i <= m.groupCount; i++) m.group(i) ?? '',
              ]);
            } on TestFailure catch (e) {
              throw TestFailure('Step "$text" failed: ${e.message}');
            }
          }
          await tearDownWorld?.call(tester);
        });
      }
    });
  }
}
