/// HUM-03: one set of actions for the screens and for Lina.
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';
import 'package:travelbuddy/trips/trip_editor.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/guide/guide_profile.dart';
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
  World(this.trips, this.medication, this.settings, this.cards, [this.guide])
    : registry = buildAppActions(
        trips: trips,
        medication: medication,
        settings: settings,
        childCards: cards,
        guide: guide,
        clock: () => now,
      );

  final TripBook trips;
  final MedicationBook medication;
  final AppSettings settings;
  final ChildCardBook cards;
  final GuideProfile? guide;
  final ActionRegistry registry;

  static Future<World> make() async {
    final settings = await freshSettings();
    return World(
      await currentBook(),
      await currentMedication(),
      settings,
      await ChildCardBook.load(photos: NamePhotos()),
      await GuideProfile.load(),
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
      expect(changes.toSet(), {
        'trip.create',
        'trip.update',
        'trip.setActive',
        'trip.budget',
        'trip.setPlan',
        'expense.save',
        'expense.delete',
        'guide.setName',
        'guide.setCallMe',
        'guide.setTone',
        'guide.forget',
      });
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
      // GRP-01: the sync engine is a store, not a screen: it writes what the
      // other members changed, and the version the traveller chose on the
      // sharing page.  Lina cannot share, join or choose (trip.share only
      // opens the page).
      'trips/shared_trip.dart': ['ensureSelf', 'createTrip', 'updateTrip'],
      // AGT-04/05: the provider's order, kept on the booking item that
      // wallet.save made, and a cancellation the airline confirmed.  Both
      // come only from the provider's answer to the traveler's own tap;
      // Lina never books or cancels (money), so they have no action.
      'travel/flight_screens.dart': ['save'],
      'wallet/booking_cancel.dart': ['save'],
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
      'setName',
      'setCallMe',
      'setTone',
      'remember',
      'forget',
      'restore',
      'forgetAll',
      // Child cards and the wallet (PhotoRecordBook).
      'save',
      'delete',
      // Delete everything (PRV-02).
      'eraseAll',
    ];
    const owners = {
      'core/app_actions.dart',
      'trips/trip_book.dart',
      'medication/medication_book.dart',
      'kids/child_card_book.dart',
      'core/photo_record_book.dart',
      'wallet/wallet_book.dart',
      'settings/app_settings.dart',
      'guide/guide_profile.dart',
    };

    test('screens change data only through actions', () {
      final pattern = RegExp(
        r'\b(?:book|settings|medication|cards|profile|guide|wallet|trips|childCards)!?\s*\.\s*'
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

  group('review round 1', () {
    test(
      'A1 Lina changing one detail of a child card keeps the rest',
      () async {
        final w = await World.make();
        final made = await w.tap('childCard.save', {
          'name': 'Ana',
          'age': 6,
          'parentPhone': '+44 1',
          'notes': 'Peanut allergy',
          'stay': 'Hotel Sakura',
          'photo': 'ana.jpg',
        });
        final id = made.facts['id']! as String;
        await w.tap('childCard.save', {'cardId': id, 'parentPhone': '+44 2'});
        final c = w.cards.card(id)!;
        expect(c.parentPhone, '+44 2');
        expect(c.name, 'Ana');
        expect(c.notes, 'Peanut allergy');
        expect(c.stay, 'Hotel Sakura');
        expect(c.photo, 'ana.jpg');
        expect(c.age, 6);
        await w.tap('childCard.save', {'cardId': id, 'age': null});
        expect(w.cards.card(id)!.age, isNull, reason: 'null clears the age');
        expect(
          await w.lina('childCard.save', {'name': 'Ben'}),
          isA<ActionNeedsTap>(),
        );
        expect(
          () => w.tap('childCard.save', {'name': 'Ben'}),
          throwsArgumentError,
          reason: 'a new card needs a phone',
        );
        expect(
          () => w.tap('childCard.save', {'cardId': 'gone', 'notes': 'x'}),
          throwsArgumentError,
          reason: 'no such card to change',
        );
      },
    );

    testWidgets('A2 deleting a trip that is already gone closes the editor', (
      tester,
    ) async {
      phoneSurface(tester);
      final settings = await freshSettings();
      final book = await currentBook();
      final t = await book.createTrip(title: 'Rome', destination: 'IT');
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: book,
          medication: await currentMedication(),
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => TripEditorScreen(tripId: t.id),
                  ),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('trip-delete'));
      await tester.pumpAndSettle();
      await book.deleteTrip(t.id);
      await tester.tap(find.byKey(const Key('confirm-delete')));
      await tester.pumpAndSettle();
      expect(find.byType(TripEditorScreen), findsNothing);
      expect(tester.takeException(), isNull);
    });

    test('A3 a refused welcome flag does not fail a created trip', () async {
      SharedPreferences.setMockInitialValues({});
      final store = WelcomeRefusingStore();
      SharedPreferencesStorePlatform.instance = store;
      final settings = await AppSettings.load();
      final w = World(
        await currentBook(),
        await currentMedication(),
        settings,
        await ChildCardBook.load(photos: NamePhotos()),
      );
      final r = done(
        await w.lina('trip.create', {'title': 'Kyoto', 'destination': 'JP'}),
      );
      expect(r.canUndo, isTrue);
      expect(w.trips.trips, hasLength(1));
    });

    test('A4 Undo never overwrites a later edit', () async {
      final w = await World.make();
      final made = done(
        await w.lina('trip.create', {'title': 'Kyoto', 'destination': 'JP'}),
      );
      final id = w.trips.active!.id;
      final up = done(
        await w.lina('trip.update', {'tripId': id, 'place': 'Gion'}),
      );
      await w.trips.updateTrip(w.trips.trip(id)!.copyWith(title: 'Kyoto 2'));
      expect(await w.registry.undo(up), isFalse);
      expect(await w.registry.undo(made), isFalse);
      expect(w.trips.trip(id)!.title, 'Kyoto 2');
      expect(up.canUndo, isFalse, reason: 'B1 no longer offered once stale');
      expect(made.canUndo, isFalse);

      final other = await w.trips.createTrip(title: 'Rome', destination: 'IT');
      final act = done(await w.lina('trip.setActive', {'tripId': id}));
      await w.trips.setActive(other.id);
      expect(await w.registry.undo(act), isFalse);
      expect(w.trips.active!.id, other.id);
    });

    test('A5 a dragged slider is one entry and keeps Lina\'s Undo', () async {
      final w = await World.make();
      final made = done(
        await w.lina('trip.create', {'title': 'Kyoto', 'destination': 'JP'}),
      );
      for (var i = 0; i < 40; i++) {
        await w.tap('settings.textSize', {'scale': 1 + i / 100});
      }
      expect(w.registry.recent, hasLength(2));
      expect(w.registry.recent.last, same(made));
      expect(await w.registry.undo(made), isTrue);
    });

    test('A6 a child\'s details are never kept in the history', () async {
      final w = await World.make();
      await w.tap('childCard.save', {
        'name': 'Ana',
        'parentPhone': '+44 7700 900123',
        'notes': 'Peanut allergy',
      });
      final args = w.registry.recent.first.args;
      expect(args['name'], '…');
      expect(args['parentPhone'], '…');
      expect(args['notes'], '…');
      expect(args.toString(), isNot(contains('7700')));
      await w.tap('trip.addTraveler', {'name': 'Priya'});
      expect(w.registry.recent.first.args['name'], '…');
    });

    test('A7 a trip cannot be renamed to nothing', () async {
      final w = await World.make();
      final t = await w.trips.createTrip(title: 'Rome', destination: 'IT');
      expect(
        await w.lina('trip.update', {'tripId': t.id, 'title': '  '}),
        isA<ActionInvalid>(),
      );
      expect(w.trips.trip(t.id)!.title, 'Rome');
    });
  });

  group('review round 2', () {
    test('B1 the history keeps no names or medicine labels', () async {
      final w = await World.make();
      await w.tap('childCard.save', {'name': 'Ana', 'parentPhone': '+44 1'});
      final listed = await w.lina('childCard.list') as ActionDone;
      expect(
        (listed.facts['cards']! as List).single,
        containsPair('name', 'Ana'),
      );
      expect(listed.record.result.facts, isEmpty);
      await w.medication.savePlan(draft(w.medication));
      final meds = await w.tap('medicine.list');
      expect(meds.facts.toString(), contains('Metformin'));
      for (final r in w.registry.recent) {
        expect(r.result.facts, isEmpty, reason: r.name);
        expect(r.args.toString(), isNot(contains('Ana')));
      }
    });

    test('B3 only the slider merges; different deletes stay apart', () async {
      final w = await World.make();
      final a = await w.trips.createTrip(title: 'Rome', destination: 'IT');
      final b = await w.trips.createTrip(title: 'Oslo', destination: 'NO');
      await w.tap('trip.delete', {'tripId': a.id});
      await w.tap('trip.delete', {'tripId': b.id});
      expect(
        w.registry.recent.where((r) => r.name == 'trip.delete'),
        hasLength(2),
      );
    });

    test('B4 a used or expired confirmation is not kept', () async {
      var t = DateTime.utc(2027, 3, 1, 8);
      final gate = ActionGate(approvedSellers: const {});
      const ask = ActionRequest(
        RunAction('childCard.save', '{"parentPhone":"+44 1"}', commit: true),
        ActionOrigin.model,
      );
      final c = (gate.evaluate(ask, now: t) as NeedsConfirmation).confirmation;
      expect(gate.evaluate(ask, now: t, confirmationId: c.id), isA<Allowed>());
      expect(
        gate.evaluate(ask, now: t, confirmationId: c.id),
        isA<Refused>(),
        reason: 'used once',
      );
      final late =
          (gate.evaluate(ask, now: t) as NeedsConfirmation).confirmation;
      t = t.add(const Duration(minutes: 5));
      // Another request prunes it; presenting it later asks again.
      gate.evaluate(ask, now: t);
      expect(
        gate.evaluate(ask, now: t, confirmationId: late.id),
        isA<NeedsConfirmation>(),
      );
      expect(
        gate.evaluate(ask, now: t, confirmationId: late.id),
        isA<Refused>(),
      );
    });

    test(
      'C1 C2 an abandoned confirmation goes; a mismatch is refused',
      () async {
        var t = DateTime.utc(2027, 3, 1, 8);
        final gate = ActionGate(approvedSellers: const {});
        final r = ActionRegistry(gate: gate, clock: () => t)
          ..register(
            AppAction(
              const ActionSpec(
                name: 'x.wipe',
                description: 'wipes',
                risk: ActionRisk.commit,
                params: [ParamSpec('id', ParamKind.text, 'which')],
              ),
              (_) async => const ActionResult(),
            ),
          )
          ..register(
            AppAction(
              const ActionSpec(
                name: 'x.look',
                description: 'looks',
                risk: ActionRisk.look,
              ),
              (_) async => const ActionResult(),
            ),
          );
        final a = await r.invoke('x.wipe', {
          'id': 'a',
        }, origin: ActionOrigin.model) as ActionNeedsTap;
        t = t.add(const Duration(minutes: 5));
        // Any later action prunes it, not only another request for a tap.
        await r.invoke('x.look', const {}, origin: ActionOrigin.model);
        final other = await r.invoke(
          'x.wipe',
          {'id': 'b'},
          origin: ActionOrigin.model,
          confirmationId: a.confirmation.id,
        );
        expect(other, isA<ActionRefused>());
      },
    );
  });
}

/// A phone that refuses to store the welcome flag.
class WelcomeRefusingStore extends InMemorySharedPreferencesStore {
  WelcomeRefusingStore() : super.empty();

  @override
  Future<bool> setValue(String valueType, String key, Object value) =>
      key.endsWith(TripBook.welcomeKey)
      ? Future.value(false)
      : super.setValue(valueType, key, value);
}
