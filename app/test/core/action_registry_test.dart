/// HUM-03: one set of actions for the screens and for Lina.
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/kids/child_card_book.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/medication/medication_book.dart';
import 'package:travelbuddy/settings/app_settings.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import '../helpers.dart';

/// Keeps photos as names only.
class NamePhotos implements PhotoStore {
  @override
  Future<void> init() async {}
  @override
  String? fileFor(String name) => name;
  @override
  Future<String> keep(String sourcePath, String cardId) async => '$cardId.jpg';
  @override
  Future<void> remove(String name) async {}
  @override
  Future<void> sweep(bool Function(String) inUse, DateTime before) async {}
}

final now = DateTime.utc(2027, 3, 1, 7, 30);

class World {
  World(this.trips, this.medication, this.settings, this.cards)
    : registry = buildAppActions(
        trips: trips,
        medication: medication,
        settings: settings,
        childCards: cards,
        clock: () => now,
      );

  final TripBook trips;
  final MedicationBook medication;
  final AppSettings settings;
  final ChildCardBook cards;
  final ActionRegistry registry;

  static Future<World> make() async {
    final settings = await freshSettings();
    return World(
      await currentBook(),
      await currentMedication(),
      settings,
      await ChildCardBook.load(photos: NamePhotos()),
    );
  }

  Future<ActionOutcome> lina(String name, [Map<String, Object?>? args]) =>
      registry.invoke(name, args ?? const {}, origin: ActionOrigin.model);

  Future<ActionResult> tap(String name, [Map<String, Object?>? args]) =>
      registry.perform(name, args ?? const {});
}

ActionRecord done(ActionOutcome o) {
  expect(o, isA<ActionDone>(), reason: '$o');
  return (o as ActionDone).record;
}

MedicationPlan draft(MedicationBook book) => MedicationPlan(
  id: book.newId(),
  label: 'Metformin 500 mg',
  instructions: 'With breakfast',
  original: DoseSchedule(zone: 'UTC', times: [LocalTime.parse('08:00')]),
  startDate: const CalendarDate(2027, 3, 1),
);

void main() {
  setUp(useDiskRegistry);

  group('declarations', () {
    test('every action is declared once, for the model too', () async {
      final w = await World.make();
      final specs = w.registry.specs;
      final tools = w.registry.toolDeclarations();
      expect(tools, hasLength(specs.length));
      expect({for (final s in specs) s.name}, hasLength(specs.length));
      for (final t in tools) {
        expect(t['name'], isA<String>());
        expect((t['description']! as String).length, greaterThan(10));
        final params = t['parameters']! as Map<String, Object?>;
        expect(params['type'], 'object');
      }
      final delete = tools.firstWhere((t) => t['name'] == 'trip.delete');
      expect(delete['description'], contains('must tap to confirm'));
      final create = tools.firstWhere((t) => t['name'] == 'trip.create');
      final props =
          (create['parameters']! as Map)['properties']! as Map<String, Object?>;
      expect((props['start']! as Map)['format'], 'date');
      final lang = tools.firstWhere((t) => t['name'] == 'settings.language');
      final tag =
          ((lang['parameters']! as Map)['properties']! as Map)['tag']! as Map;
      expect(tag['enum'], containsAll(['system', 'ja', 'bn']));
      expect(
        ((lang['parameters']! as Map)['required']! as List),
        contains('tag'),
      );
    });

    test('a bad name, or the same name twice, is refused', () {
      final r = ActionRegistry();
      ActionResult ok(ActionArgs _) => const ActionResult();
      AppAction named(String n) => AppAction(
        ActionSpec(name: n, description: 'x', risk: ActionRisk.look),
        (a) async => ok(a),
      );
      expect(() => r.register(named('NoDot')), throwsArgumentError);
      r.register(named('a.b'));
      expect(() => r.register(named('a.b')), throwsStateError);
      expect(r.spec('a.b')!.name, 'a.b');
      expect(() => r.perform('none.here', const {}), throwsStateError);
    });

    test('inputs are checked before anything runs', () async {
      final w = await World.make();
      Future<ActionOutcome> trip(Map<String, Object?> a) =>
          w.lina('trip.create', {'title': 'Kyoto', 'destination': 'JP', ...a});
      expect(await w.lina('trip.fly'), isA<ActionUnknown>());
      expect(
        await w.lina('trip.setActive'),
        isA<ActionInvalid>(),
        reason: 'missing',
      );
      expect(await trip({'colour': 'red'}), isA<ActionInvalid>());
      expect(await trip({'start': '2027-02-30'}), isA<ActionInvalid>());
      expect(await trip({'start': '12 April'}), isA<ActionInvalid>());
      expect(await trip({'title': 3}), isA<ActionInvalid>());
      expect(await trip({'title': null}), isA<ActionInvalid>());
      expect(await trip({'travelerIds': 'me'}), isA<ActionInvalid>());
      expect(
        await w.lina('settings.theme', {'mode': 'pink'}),
        isA<ActionInvalid>(),
      );
      expect(
        await w.lina('settings.reduceMotion', {'on': 'yes'}),
        isA<ActionInvalid>(),
      );
      expect(
        await w.lina('childCard.save', {
          'name': 'Ana',
          'parentPhone': '1',
          'age': double.nan,
        }),
        isA<ActionInvalid>(),
      );
      expect(w.trips.trips, isEmpty, reason: 'nothing ran');
      expect(
        await w.lina('trip.setActive', {'tripId': 'nope'}),
        isA<ActionInvalid>(),
        reason: 'an unknown trip is an invalid request',
      );
    });
  });

  group('Lina and the gate', () {
    test(
      'a change she makes runs, is marked hers, and can be undone',
      () async {
        final w = await World.make();
        final first = await w.trips.createTrip(
          title: 'Tokyo',
          destination: 'JP',
        );
        final r = done(
          await w.lina('trip.create', {
            'title': 'Kyoto',
            'destination': 'JP',
            'start': '2027-04-12',
            'end': '2027-04-18',
          }),
        );
        expect(r.byGuide, isTrue);
        expect(r.canUndo, isTrue);
        final kyoto = w.trips.active!;
        expect(kyoto.title, 'Kyoto');
        expect(kyoto.start, CalendarDate.parse('2027-04-12'));
        expect(r.result.show, Presentation(AppScreen.trip, id: kyoto.id));
        expect(w.registry.recent.first, same(r));
        expect(w.trips.welcomeSeen, isTrue);

        expect(await w.registry.undo(r), isTrue);
        expect(w.trips.trip(kyoto.id), isNull);
        expect(w.trips.active!.id, first.id, reason: 'the earlier trip again');
        expect(await w.registry.undo(r), isFalse, reason: 'once');
      },
    );

    test('updates and the active trip can be undone too', () async {
      final w = await World.make();
      final a = await w.trips.createTrip(
        title: 'Osaka',
        destination: 'JP',
        start: const CalendarDate(2027, 4, 1),
        end: const CalendarDate(2027, 4, 3),
      );
      final b = await w.trips.createTrip(title: 'Rome', destination: 'IT');
      final up = done(
        await w.lina('trip.update', {
          'tripId': a.id,
          'title': 'Osaka and Nara',
          'start': null,
          'end': null,
        }),
      );
      expect(w.trips.trip(a.id)!.title, 'Osaka and Nara');
      expect(w.trips.trip(a.id)!.start, isNull);
      expect(w.trips.trip(a.id)!.destination, 'JP', reason: 'not given');
      await w.registry.undo(up);
      expect(w.trips.trip(a.id)!.title, 'Osaka');
      expect(w.trips.trip(a.id)!.start, const CalendarDate(2027, 4, 1));

      final act = done(await w.lina('trip.setActive', {'tripId': a.id}));
      expect(w.trips.active!.id, a.id);
      await w.registry.undo(act);
      expect(w.trips.active!.id, b.id);
      expect(
        await w.lina('trip.update', {'tripId': 'gone'}),
        isA<ActionInvalid>(),
      );
    });

    test('a commit she asks for is only prepared; the tap runs it', () async {
      final w = await World.make();
      final t = await w.trips.createTrip(title: 'Rome', destination: 'IT');
      final asked = await w.lina('trip.delete', {'tripId': t.id});
      expect(asked, isA<ActionNeedsTap>());
      expect(w.trips.trip(t.id), isNotNull, reason: 'nothing happened yet');
      final c = (asked as ActionNeedsTap).confirmation;

      // A confirmation for another trip does not count.
      final other = await w.registry.invoke(
        'trip.delete',
        {'tripId': 'x'},
        origin: ActionOrigin.model,
        confirmationId: c.id,
      );
      expect(other, isA<ActionRefused>());

      final asked2 =
          await w.lina('trip.delete', {'tripId': t.id}) as ActionNeedsTap;
      final ran = await w.registry.invoke(
        'trip.delete',
        {'tripId': t.id},
        origin: ActionOrigin.model,
        confirmationId: asked2.confirmation.id,
      );
      expect(done(ran).canUndo, isFalse);
      expect(w.trips.trip(t.id), isNull);
      final again = await w.registry.invoke(
        'trip.delete',
        {'tripId': t.id},
        origin: ActionOrigin.model,
        confirmationId: asked2.confirmation.id,
      );
      expect(again, isA<ActionRefused>(), reason: 'used once');
    });

    test('words inside content never act, not even to look', () async {
      final w = await World.make();
      final o = await w.registry.invoke('app.open', {
        'screen': 'help',
      }, origin: ActionOrigin.untrustedContent);
      expect(o, isA<ActionRefused>());
    });

    test('a failure is reported, never thrown at Lina', () async {
      final w = await World.make();
      final o = await w.lina('trip.create', {
        'title': 'Nowhere',
        'destination': 'JPN',
      });
      expect(o, isA<ActionInvalid>());
      final crash = ActionRegistry()
        ..register(
          AppAction(
            const ActionSpec(
              name: 'x.crash',
              description: 'fails',
              risk: ActionRisk.look,
            ),
            (_) async => throw StateError('disk'),
          ),
        );
      final f = await crash.invoke(
        'x.crash',
        const {},
        origin: ActionOrigin.model,
      );
      expect((f as ActionFailed).error, isA<StateError>());
      expect(crash.recent, isEmpty);
    });
  });

  group('every action does what its screen does', () {
    test('app and trips', () async {
      final w = await World.make();
      final open = await w.tap('app.open', {'screen': 'wallet'});
      expect(open.show, const Presentation(AppScreen.wallet));
      await w.tap('trip.create', {'title': 'Kyoto', 'destination': 'JP'});
      final list = await w.tap('trip.list');
      final trips = list.facts['trips']! as List;
      expect(trips.single, containsPair('active', true));
      final person = await w.tap('trip.addTraveler', {
        'name': 'Priya',
        'label': 'Sister',
        'stepFree': true,
      });
      expect(w.trips.traveler(person.facts['id']! as String)!.stepFree, true);
      await w.tap('trip.discardSetAside');
      expect(w.registry.recent.first.origin, ActionOrigin.traveler);
      expect(w.registry.recent.first.byGuide, isFalse);
    });

    test('medicine', () async {
      final w = await World.make();
      final plan = draft(w.medication);
      await w.medication.savePlan(plan);
      final list = await w.tap('medicine.list');
      expect((list.facts['medicines']! as List).single, {
        'id': plan.id,
        'label': 'Metformin 500 mg',
        'confirmed': false,
      });
      await w.tap('medicine.confirm', {'planId': plan.id});
      expect(w.medication.plan(plan.id)!.confirmedAt, isNotNull);
      final today = await w.tap('medicine.today');
      final dose = (today.facts['doses']! as List).first as Map;
      expect(dose['label'], 'Metformin 500 mg');
      expect(dose['status'], 'upcoming');
      await w.tap('medicine.dose', {
        'occurrenceId': dose['occurrenceId'],
        'action': 'snoozed',
      });
      final after = await w.tap('medicine.today');
      expect(
        ((after.facts['doses']! as List).first as Map)['status'],
        'snoozed',
      );
      await w.tap('medicine.showNames', {'show': true});
      expect(w.medication.showNamesInNotifications, isTrue);
      await w.tap('medicine.discardSetAside');
      await w.tap('medicine.delete', {'planId': plan.id});
      expect(w.medication.plans, isEmpty);
      expect(
        await w.lina('medicine.delete', {'planId': plan.id}),
        isA<ActionNeedsTap>(),
      );
      expect(
        () => w.tap('medicine.delete', {'planId': plan.id}),
        throwsArgumentError,
      );
    });

    test('settings', () async {
      final w = await World.make();
      await w.tap('settings.language', {'tag': 'ja'});
      expect(w.settings.localeTag, 'ja');
      await w.tap('settings.language', {'tag': 'system'});
      expect(w.settings.localeTag, isNull);
      await w.tap('settings.theme', {'mode': 'light'});
      expect(w.settings.themeMode, ThemeMode.light);
      await w.tap('settings.textSize', {'scale': 1.3});
      expect(w.settings.textScale, closeTo(1.3, 0.001));
      expect(
        () => w.tap('settings.textSize', {'scale': 9}),
        throwsArgumentError,
      );
      await w.tap('settings.reduceMotion', {'on': true});
      expect(w.settings.reduceMotion, isTrue);
      expect(
        await w.lina('settings.theme', {'mode': 'dark'}),
        isA<ActionNeedsTap>(),
        reason: 'settings change on the traveler\'s tap (DAT-04)',
      );
    });

    test('child cards', () async {
      final w = await World.make();
      final saved = await w.tap('childCard.save', {
        'name': 'Ana',
        'age': 6,
        'parentPhone': '+44 7700 900123',
        'notes': 'Peanut allergy',
      });
      final id = saved.facts['id']! as String;
      expect(w.cards.card(id)!.age, 6);
      expect(
        () => w.tap('childCard.save', {
          'name': 'Ana',
          'parentPhone': '1',
          'age': 6.5,
        }),
        throwsArgumentError,
      );
      final list = await w.tap('childCard.list');
      expect((list.facts['cards']! as List).single, {'id': id, 'name': 'Ana'});
      await w.tap('childCard.discardSetAside');
      await w.tap('childCard.delete', {'cardId': id});
      expect(w.cards.cards, isEmpty);
      expect(
        () => w.tap('childCard.delete', {'cardId': id}),
        throwsArgumentError,
      );
    });

    test('every change can be undone; every commit needs a tap', () async {
      final w = await World.make();
      for (final s in w.registry.specs) {
        if (s.risk == ActionRisk.commit) {
          expect(
            s.toToolDeclaration()['description'],
            contains('must tap'),
            reason: s.name,
          );
        }
      }
      final changes = [
        for (final s in w.registry.specs)
          if (s.risk == ActionRisk.change) s.name,
      ];
      expect(changes, {'trip.create', 'trip.update', 'trip.setActive'});
    });
  });

  group('parity with the screens', () {
    // Screen code changes data only through actions.  The exceptions, with
    // their reasons:
    const exempt = {
      // MED-01: a medicine is exactly what the traveler typed; Lina opens
      // the editor instead.
      'medication/medication_screens.dart': ['savePlan'],
      // Housekeeping of the traveler's own trip editor before a save.
      'trips/trip_editor.dart': ['ensureSelf'],
    };
    const mutators = [
      'createTrip',
      'updateTrip',
      'deleteTrip',
      'setActive',
      'addTraveler',
      'discardSetAside',
      'markWelcomeSeen',
      'ensureSelf',
      'savePlan',
      'deletePlan',
      'confirm',
      'record',
      'setShowNames',
      'setLocaleTag',
      'setThemeMode',
      'setTextScale',
      'setReduceMotion',
    ];
    const owners = {
      'core/app_actions.dart',
      'trips/trip_book.dart',
      'medication/medication_book.dart',
      'kids/child_card_book.dart',
      'settings/app_settings.dart',
    };

    test('screens change data only through actions', () {
      final pattern = RegExp(
        r'\b(?:book|settings|medication|cards)\s*\.\s*'
        '(${mutators.join('|')})'
        r'\s*\(',
      );
      final found = <String>[];
      for (final f in Directory('lib').listSync(recursive: true)) {
        if (f is! File || !f.path.endsWith('.dart')) continue;
        final rel = f.path.substring('lib/'.length);
        if (owners.contains(rel)) continue;
        for (final m in pattern.allMatches(f.readAsStringSync())) {
          if (exempt[rel]?.contains(m.group(1)) ?? false) continue;
          found.add('$rel: ${m.group(1)}');
        }
      }
      expect(found, isEmpty);
    });

    test(
      'every action that changes something has a screen that uses it',
      () async {
        final w = await World.make();
        final source = [
          for (final f in Directory('lib').listSync(recursive: true))
            if (f is File &&
                f.path.endsWith('.dart') &&
                !f.path.endsWith('app_actions.dart'))
              f.readAsStringSync(),
        ].join('\n');
        for (final s in w.registry.specs) {
          if (s.risk == ActionRisk.look) continue;
          expect(source, contains("'${s.name}'"), reason: s.name);
        }
      },
    );

    testWidgets('a tap on a screen runs the action, as the traveler', (
      tester,
    ) async {
      phoneSurface(tester);
      final settings = await freshSettings();
      final book = await currentBook();
      final a = await book.createTrip(title: 'Osaka', destination: 'JP');
      await book.createTrip(title: 'Rome', destination: 'IT');
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: book,
          medication: await currentMedication(),
        ),
      );
      await tester.pumpAndSettle();
      final registry = ActionScope.of(
        tester.element(find.byType(Scaffold).first),
      );
      await tester.tap(find.byKey(const Key('tab-trip')));
      await tester.pumpAndSettle();
      await scrollAndTap(tester, Key('trip-activate-${a.id}'));
      await tester.pumpAndSettle();
      expect(book.active!.id, a.id);
      final r = registry.recent.first;
      expect(r.name, 'trip.setActive');
      expect(r.origin, ActionOrigin.traveler);
      expect(r.byGuide, isFalse);

      await tester.tap(find.byKey(const Key('tab-more')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('more-settings')));
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('settings-reduce-motion'));
      await tester.pumpAndSettle();
      expect(settings.reduceMotion, isTrue);
      expect(registry.recent.first.name, 'settings.reduceMotion');
    });
  });
}
