/// help.emergency and the country screen (SAF-01, HUM-03): Lina's emergency
/// answer comes from the same registry entry and grouping as the Help card.
library;

import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/registry/coverage_screen.dart';
import 'package:travelbuddy/registry/registry.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import '../helpers.dart';

Future<(ActionRegistry, TripBook)> setUpActions({String? trip}) async {
  SharedPreferences.setMockInitialValues({'welcome.seen': true});
  final book = await currentBook();
  if (trip != null) await book.createTrip(title: 'Trip', destination: trip);
  final actions = buildAppActions(
    trips: book,
    medication: await currentMedication(),
    settings: await currentSettings(),
  );
  return (actions, book);
}

Future<ActionOutcome> ask(ActionRegistry a, [Map<String, Object?>? args]) =>
    a.invoke('help.emergency', args ?? const {}, origin: ActionOrigin.model);

void main() {
  setUp(useDiskRegistry);

  test('the active trip: same lines as the Help card, opens Help', () async {
    final (actions, _) = await setUpActions(trip: 'JP');
    final o = await ask(actions) as ActionDone;
    expect(o.facts['country'], 'Japan');
    expect(o.facts['known'], isTrue);
    final em = diskRegistry.country('JP')!.emergency;
    expect(o.facts['lines'], [
      for (final l in emergencyLines(em))
        {'number': l.shown, 'services': l.services},
    ]);
    expect(o.facts['reviewed'], isFalse);
    expect(o.facts['retrieved'], em.retrieved);
    expect(o.record.result.show, const Presentation(AppScreen.help));
  });

  test('another country, by code or English name, opens its card', () async {
    final (actions, _) = await setUpActions(trip: 'JP');
    for (final asked in ['th', 'Thailand', ' THAILAND ']) {
      final o = await ask(actions, {'country': asked}) as ActionDone;
      expect(o.facts['iso2'], 'TH', reason: asked);
      expect(
        o.record.result.show,
        const Presentation(AppScreen.country, id: 'TH'),
      );
    }
  });

  test('no trip and no country: says why, opens Help', () async {
    final (actions, _) = await setUpActions();
    final o = await ask(actions) as ActionDone;
    expect(o.facts, {'known': false, 'reason': 'no active trip'});
    expect(o.record.result.show, const Presentation(AppScreen.help));
  });

  test('an unknown country is refused, nothing is shown', () async {
    final (actions, _) = await setUpActions(trip: 'JP');
    expect(await ask(actions, {'country': 'Atlantis'}), isA<ActionInvalid>());
  });

  test('a country without numbers says so instead of inventing', () async {
    final (actions, _) = await setUpActions(trip: 'JP');
    final o = await ask(actions, {'country': 'AQ'}) as ActionDone;
    expect(o.facts['known'], isFalse);
    expect(o.facts['reason'], 'not in the registry');
    expect(o.facts.containsKey('lines'), isFalse);
  });

  test('app.open checks a country code before anything opens', () async {
    final (actions, _) = await setUpActions();
    Future<ActionOutcome> open(String? id) => actions.invoke('app.open', {
      'screen': 'country',
      'id': ?id,
    }, origin: ActionOrigin.model);
    final ok = await open('it') as ActionDone;
    expect(
      ok.record.result.show,
      const Presentation(AppScreen.country, id: 'IT'),
    );
    expect(await open('XX'), isA<ActionInvalid>());
    expect(await open(null), isA<ActionInvalid>());
  });

  test('emergencyLines: shared numbers share a line, all services alone', () {
    Emergency em(Map<String, Object?> j) => Emergency.fromJson({
      'police': null,
      'ambulance': null,
      'fire': null,
      'general': null,
      'notes': null,
      'source': 's',
      'retrieved': '2026-12-06',
      'status': 'sourced-unreviewed',
      ...j,
    });
    final lines = emergencyLines(
      em({
        'general': '112',
        'police': '112/911',
        'ambulance': '119',
        'fire': '119/118',
      }),
    );
    expect(
      [
        for (final l in lines) [l.dial, l.services, l.also],
      ],
      [
        [
          '112',
          ['general'],
          ['911'],
        ],
        [
          '119',
          ['ambulance', 'fire'],
          ['118'],
        ],
      ],
    );
    expect(emergencyLines(em({'police': 'ask locally'})), isEmpty);
  });

  test('the bundled registry is read once; a failed read is retried', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    addTearDown(() => Registry.loader = () async => diskRegistry);
    Registry.loader = Registry.defaultLoader;
    Registry.forgetCached();
    addTearDown(Registry.forgetCached);
    var reads = 0;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler('flutter/assets', (message) async {
          reads++;
          if (reads == 1) return null; // the first read fails
          final bytes = await File('assets/registry/registry.json')
              .readAsBytes();
          return ByteData.sublistView(bytes);
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMessageHandler('flutter/assets', null),
    );
    await expectLater(Registry.load(), throwsA(anything));
    final a = await Registry.load();
    final b = await Registry.load();
    expect(identical(a, b), isTrue);
    expect(reads, 2);
  });
}
