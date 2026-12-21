/// Performance baselines on the test machine (NFR-01, NFR-03).  These are
/// not phone numbers: a phone is several times slower.  They catch a change
/// that makes a step much slower; the budgets are wide on purpose.  The
/// measured values are printed for docs/testing/BDD.md.
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/registry/registry.dart';

import '../helpers.dart';

void main() {
  test('reading the bundled registry (250 countries)', () {
    final text = File('assets/registry/registry.json').readAsStringSync();
    final sw = Stopwatch()..start();
    const runs = 5;
    for (var i = 0; i < runs; i++) {
      Registry.fromJson(jsonDecode(text) as Map<String, dynamic>);
    }
    final ms = sw.elapsedMicroseconds / runs / 1000;
    // ignore: avoid_print
    print('PERF registry parse: ${ms.toStringAsFixed(1)} ms');
    expect(ms, lessThan(1500));
  });

  test("Lina's emergency answer, from request to facts", () async {
    useDiskRegistry();
    SharedPreferences.setMockInitialValues({'welcome.seen': true});
    final trips = await currentBook();
    await trips.createTrip(title: 'Kyoto', destination: 'JP');
    final actions = buildAppActions(
      trips: trips,
      medication: await currentMedication(),
      settings: await currentSettings(),
    );
    const runs = 200;
    final sw = Stopwatch()..start();
    for (var i = 0; i < runs; i++) {
      final o = await actions.invoke(
        'help.emergency',
        const {},
        origin: ActionOrigin.model,
      );
      expect(o, isA<ActionDone>());
    }
    final ms = sw.elapsedMicroseconds / runs / 1000;
    // ignore: avoid_print
    print('PERF help.emergency: ${ms.toStringAsFixed(2)} ms');
    expect(ms, lessThan(50));
  });
}
