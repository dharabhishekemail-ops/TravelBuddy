/// HUM-04: "Lina and you" - her name, what she calls the traveler, her tone
/// and what she remembers, on this phone only.
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/core/stored_changes.dart';
import 'package:travelbuddy/guide/guide_profile.dart';
import 'package:travelbuddy/guide/guide_profile_screen.dart';
import 'package:travelbuddy/guide/guide_screen.dart';
import 'package:travelbuddy/guide/guide_voice.dart';
import 'package:travelbuddy/l10n/ui_locales.g.dart';

import '../helpers.dart';

final t0 = DateTime.utc(2027, 3, 1, 9);

class RefusingStore extends InMemorySharedPreferencesStore {
  RefusingStore() : super.empty();
  bool refuse = false;

  @override
  Future<bool> setValue(String valueType, String key, Object value) =>
      refuse ? Future.value(false) : super.setValue(valueType, key, value);
}

class SilentVoice implements GuideVoice {
  String? text;
  @override
  Future<bool> canSpeak(String languageTag) async => true;
  @override
  Future<void> speak(
    String text,
    String languageTag, {
    required void Function(int, int) onWord,
    required VoidCallback onDone,
  }) async => this.text = text;
  @override
  Future<void> stop() async {}
}

Future<GuideProfile> freshProfile([Map<String, Object> prefs = const {}]) {
  SharedPreferences.setMockInitialValues({'welcome.seen': true, ...prefs});
  return GuideProfile.load();
}

Future<void> showApp(
  WidgetTester tester,
  GuideProfile profile, {
  Widget? home,
  double width = 400,
}) async {
  phoneSurface(tester, width: width, height: 900);
  await tester.pumpWidget(
    TravelBuddyApp(
      settings: await currentSettings(),
      book: await currentBook(),
      medication: await currentMedication(),
      guide: profile,
      home: home,
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> typeAndSave(WidgetTester tester, String text) async {
  await tester.enterText(find.byKey(const Key('text-input')), text);
  await tester.tap(find.byKey(const Key('text-save')));
  await tester.pumpAndSettle();
}

void main() {
  setUp(useDiskRegistry);

  group('the profile', () {
    test('starts as Lina, friendly, remembering nothing', () async {
      final p = await freshProfile();
      expect(p.name, isNull);
      expect(p.callMe, isNull);
      expect(p.tone, GuideTone.friendly);
      expect(p.memories, isEmpty);
    });

    test(
      'names are trimmed; empty gives them back; too long is refused',
      () async {
        final p = await freshProfile();
        await p.setName('  Maya ');
        await p.setCallMe('Abhi');
        expect(p.name, 'Maya');
        expect(p.callMe, 'Abhi');
        await p.setName('');
        await p.setCallMe(null);
        expect(p.name, isNull);
        expect(p.callMe, isNull);
        expect(() => p.setName('x' * 31), throwsArgumentError);
      },
    );

    test('remembers once, within limits, and forgets on request', () async {
      final p = await freshProfile();
      final a = await p.remember(' Allergic to nuts ', t0);
      final again = await p.remember('allergic to NUTS', t0);
      expect(again.id, a.id, reason: 'the same thing is kept once');
      expect(p.memories.single.text, 'Allergic to nuts');
      expect(() => p.remember('  ', t0), throwsArgumentError);
      expect(() => p.remember('x' * 201, t0), throwsArgumentError);
      final b = await p.remember('Prefers trains', t0);
      await p.forget(a.id);
      await p.forget('missing');
      expect(p.memories.single.id, b.id);
      await p.restore(a, 0);
      await p.restore(a, 0);
      expect(
        [for (final m in p.memories) m.text],
        ['Allergic to nuts', 'Prefers trains'],
      );
      await p.forgetAll();
      expect(p.memories, isEmpty);
    });

    test('keeps at most 50 things', () async {
      final p = await freshProfile();
      for (var i = 0; i < GuideProfile.maxMemories; i++) {
        await p.remember('thing $i', t0);
      }
      await expectLater(p.remember('one more', t0), throwsA(isA<MemoryFull>()));
      expect(p.memories, hasLength(50));
    });

    test('survives a restart; unreadable parts are left out', () async {
      final p = await freshProfile();
      await p.setName('Maya');
      await p.setCallMe('Abhi');
      await p.setTone(GuideTone.playful);
      await p.remember('Allergic to nuts', t0);
      final again = await GuideProfile.load();
      expect(again.name, 'Maya');
      expect(again.callMe, 'Abhi');
      expect(again.tone, GuideTone.playful);
      expect(again.memories.single.text, 'Allergic to nuts');

      final odd = await freshProfile({
        GuideProfile.storeKey: jsonEncode({
          'name': 'x' * 40,
          'callMe': 7,
          'tone': 'flirty',
          'memories': [
            {'id': 'a', 'text': 'Kept', 'at': '2027-03-01T09:00:00Z'},
            {'id': 'a', 'text': 'Duplicate id', 'at': '2027-03-01T09:00:00Z'},
            {'id': 'b', 'text': '  ', 'at': '2027-03-01T09:00:00Z'},
            {'id': 'c', 'text': 'No date'},
            'junk',
          ],
        }),
      });
      expect(odd.name, isNull);
      expect(odd.callMe, isNull);
      expect(odd.tone, GuideTone.friendly);
      expect([for (final m in odd.memories) m.text], ['Kept']);

      final broken = await freshProfile({GuideProfile.storeKey: '{oops'});
      expect(broken.memories, isEmpty);
      final notMap = await freshProfile({GuideProfile.storeKey: '[1]'});
      expect(notMap.name, isNull);
    });

    test('a refused write changes nothing', () async {
      SharedPreferences.setMockInitialValues({});
      final store = RefusingStore();
      SharedPreferencesStorePlatform.instance = store;
      final p = await GuideProfile.load();
      await p.remember('Allergic to nuts', t0);
      store.refuse = true;
      await expectLater(p.setName('Maya'), throwsA(isA<StorageRefused>()));
      await expectLater(p.forgetAll(), throwsA(isA<StorageRefused>()));
      expect(p.name, isNull);
      expect(p.memories, hasLength(1));
    });
  });

  group('review round 1', () {
    test(
      'R1 unreadable data is set aside before anything overwrites it',
      () async {
        const raw = '{"name": "Maya", "memories": [{"id": "a"';
        final p = await freshProfile({GuideProfile.storeKey: raw});
        expect(p.recoveredFromCorruption, isTrue);
        expect(p.memories, isEmpty);
        await p.setName('Maya');
        final prefs = await SharedPreferences.getInstance();
        final kept = prefs.getKeys().where(
          (k) => k.startsWith('${GuideProfile.corruptKey}.'),
        );
        expect(kept, hasLength(1));
        expect(prefs.getString(kept.single), raw);
        await p.setName('Mia');
        expect(
          prefs.getKeys().where(
            (k) => k.startsWith('${GuideProfile.corruptKey}.'),
          ),
          hasLength(1),
          reason: 'set aside once',
        );

        final partial = await freshProfile({
          GuideProfile.storeKey: jsonEncode({
            'memories': [
              {'id': 'a', 'text': 'Kept', 'at': '2027-03-01T09:00:00Z'},
              'junk',
            ],
          }),
        });
        expect(partial.recoveredFromCorruption, isTrue);
        expect(partial.memories.single.text, 'Kept');
        final clean = await freshProfile({
          GuideProfile.storeKey: jsonEncode({
            'name': 'Maya',
            'tone': 'playful',
          }),
        });
        expect(clean.recoveredFromCorruption, isFalse);
      },
    );

    test('R3 Undo of a forget never lists a thing twice', () async {
      final p = await freshProfile();
      final a = await p.remember('Allergic to nuts', t0);
      await p.forget(a.id);
      await p.remember('allergic to nuts', t0);
      await p.restore(a, 0);
      expect(p.memories, hasLength(1));
    });

    testWidgets('R4 a failed Undo says so', (tester) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final store = RefusingStore();
      SharedPreferencesStorePlatform.instance = store;
      await store.setValue('Bool', 'flutter.welcome.seen', true);
      final p = await GuideProfile.load();
      final m = await p.remember('Allergic to nuts', t0);
      await showApp(tester, p, home: const GuideProfileScreen());
      await scrollAndTap(tester, Key('memory-forget-${m.id}'));
      await tester.pumpAndSettle();
      store.refuse = true;
      await tester.tap(find.byKey(const Key('memory-undo')));
      await tester.pumpAndSettle();
      expect(p.memories, isEmpty);
      expect(find.text('Could not save. Please try again.'), findsOneWidget);
    });

    testWidgets('R2 the screen does not promise more than the phone does', (
      tester,
    ) async {
      final p = await freshProfile();
      await showApp(tester, p, home: const GuideProfileScreen());
      final note = tester.widget<Text>(
        find.byKey(const Key('memories-privacy')),
      );
      expect(note.data, contains("phone's own backup may include"));
      expect(note.data, isNot(contains('only on this phone')));
    });
  });

  group('review round 2', () {
    test('S1 forget everything erases the set-aside copies too', () async {
      final p = await freshProfile({GuideProfile.storeKey: '{broken'});
      await p.remember('Allergic to nuts', t0);
      expect(p.hasSetAside, isTrue);
      await p.forgetAll();
      expect(p.hasSetAside, isFalse);
      expect(p.recoveredFromCorruption, isFalse);
      final prefs = await SharedPreferences.getInstance();
      expect(
        prefs.getKeys().where((k) => k.startsWith(GuideProfile.corruptKey)),
        isEmpty,
      );
    });

    testWidgets('S2 a recovery is shown, and its copy can be deleted', (
      tester,
    ) async {
      final p = await freshProfile({GuideProfile.storeKey: '{broken'});
      await showApp(tester, p, home: const GuideProfileScreen());
      expect(find.byKey(const Key('lina-recovered')), findsOneWidget);
      expect(
        find.byKey(const Key('lina-discard-set-aside')),
        findsOneWidget,
        reason: 'T1: erasable before anything was set aside',
      );
      await p.remember('Allergic to nuts', t0);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('lina-discard-set-aside')));
      await tester.pumpAndSettle();
      expect(p.hasSetAside, isFalse);
      expect(find.byKey(const Key('lina-recovered')), findsNothing);
      expect(p.memories, hasLength(1), reason: 'only the copy is deleted');
    });

    testWidgets('S3 an Undo that no longer applies says so', (tester) async {
      final p = await freshProfile();
      final m = await p.remember('Allergic to nuts', t0);
      await showApp(tester, p, home: const GuideProfileScreen());
      await scrollAndTap(tester, Key('memory-forget-${m.id}'));
      await tester.pumpAndSettle();
      await p.restore(m, 0);
      await tester.tap(find.byKey(const Key('memory-undo')));
      await tester.pumpAndSettle();
      expect(
        find.text('It has changed since, so it cannot be undone.'),
        findsOneWidget,
      );
      expect(p.memories, hasLength(1));
    });
  });

  group('review round 3', () {
    testWidgets('T1 wholly unreadable data can be erased at once', (
      tester,
    ) async {
      final p = await freshProfile({GuideProfile.storeKey: '{broken'});
      await showApp(tester, p, home: const GuideProfileScreen());
      expect(find.byKey(const Key('memories-forget-all')), findsNothing);
      await tester.tap(find.byKey(const Key('lina-discard-set-aside')));
      await tester.pumpAndSettle();
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(GuideProfile.storeKey), isNot(contains('broken')));
      expect(p.hasSetAside, isFalse);
      expect(find.byKey(const Key('lina-recovered')), findsNothing);
    });

    test('T2 forget everything clears the list even if a copy stays', () async {
      SharedPreferences.setMockInitialValues({
        GuideProfile.storeKey: '{broken',
      });
      final store = RemoveRefusingStore();
      SharedPreferencesStorePlatform.instance = store;
      await store.setValue(
        'String',
        'flutter.${GuideProfile.storeKey}',
        '{broken',
      );
      final p = await GuideProfile.load();
      await p.remember('Allergic to nuts', t0);
      store.refuse = true;
      await p.forgetAll();
      expect(p.memories, isEmpty);
      expect(p.hasSetAside, isTrue);
      expect(p.recoveredFromCorruption, isTrue, reason: 'the notice stays');
    });
  });

  group('her actions', () {
    test('Lina renames herself with Undo; remembering needs a tap', () async {
      final p = await freshProfile();
      final r = ActionRegistry(clock: () => t0)..registerAll(guideActions(p));
      final named = await r.invoke('guide.setName', {
        'name': 'Maya',
      }, origin: ActionOrigin.model);
      final rec = (named as ActionDone).record;
      expect(p.name, 'Maya');
      expect(rec.byGuide, isTrue);
      expect(rec.args['name'], '…', reason: 'names stay out of the history');
      expect(await r.undo(rec), isTrue);
      expect(p.name, isNull);

      final asked = await r.invoke('guide.remember', {
        'text': 'Allergic to nuts',
      }, origin: ActionOrigin.model);
      expect(asked, isA<ActionNeedsTap>());
      expect(p.memories, isEmpty);
      await r.perform('guide.remember', {'text': 'Allergic to nuts'});
      await r.perform('guide.remember', {'text': 'Prefers trains'});
      // What to keep in mind, read without changing the screen.
      final mind = await r.invoke(
        'guide.keepInMind',
        const {},
        origin: ActionOrigin.model,
      );
      expect(mind, isA<ActionDone>());
      expect((mind as ActionDone).record.result.show, isNull);
      expect(
        [for (final m in mind.facts['keepInMind']! as List) (m as Map)['text']],
        ['Allergic to nuts', 'Prefers trains'],
      );
      final first = p.memories.first;
      final forgot = await r.invoke('guide.forget', {
        'memoryId': first.id,
      }, origin: ActionOrigin.model);
      expect(p.memories, hasLength(1));
      expect(await r.undo((forgot as ActionDone).record), isTrue);
      expect(p.memories.first.id, first.id, reason: 'back in its place');
      expect(
        await r.invoke('guide.forget', {
          'memoryId': 'gone',
        }, origin: ActionOrigin.model),
        isA<ActionInvalid>(),
      );

      final look = await r.invoke(
        'guide.profile',
        const {},
        origin: ActionOrigin.model,
      ) as ActionDone;
      expect((look.facts['memories']! as List), hasLength(2));
      expect(look.record.result.facts, isEmpty);

      await r.perform('guide.setCallMe', {'name': 'Abhi'});
      await r.perform('guide.setTone', {'tone': 'professional'});
      expect(p.callMe, 'Abhi');
      expect(p.tone, GuideTone.professional);
      final tone = await r.invoke('guide.setTone', {
        'tone': 'playful',
      }, origin: ActionOrigin.model);
      final call = await r.invoke('guide.setCallMe', {
        'name': 'Abhishek',
      }, origin: ActionOrigin.model);
      expect(await r.undo((tone as ActionDone).record), isTrue);
      expect(await r.undo((call as ActionDone).record), isTrue);
      expect(p.tone, GuideTone.professional);
      expect(p.callMe, 'Abhi');

      expect(
        await r.invoke('guide.forgetAll', const {}, origin: ActionOrigin.model),
        isA<ActionNeedsTap>(),
      );
      await r.perform('guide.forgetAll', const {});
      expect(p.memories, isEmpty);
    });
  });

  group('the screen', () {
    testWidgets('More opens it; every part changes through the screen', (
      tester,
    ) async {
      final p = await freshProfile();
      await showApp(tester, p);
      await tester.tap(find.byKey(const Key('tab-more')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('more-lina')));
      await tester.pumpAndSettle();
      expect(find.byType(GuideProfileScreen), findsOneWidget);
      expect(find.text('Lina and you'), findsOneWidget);
      expect(find.byKey(const Key('memories-empty')), findsOneWidget);
      expect(
        find.text('Lina uses this once she can talk with you.'),
        findsOneWidget,
        reason: 'honest: tone has no effect until conversation exists',
      );

      await tester.tap(find.byKey(const Key('lina-call-me')));
      await tester.pumpAndSettle();
      await typeAndSave(tester, 'Abhi');
      expect(p.callMe, 'Abhi');

      await tester.tap(find.text('Playful'));
      await tester.pumpAndSettle();
      expect(p.tone, GuideTone.playful);

      await scrollAndTap(tester, const Key('memory-add'));
      await tester.pumpAndSettle();
      await typeAndSave(tester, 'Allergic to nuts');
      expect(p.memories.single.text, 'Allergic to nuts');
      expect(find.text('Allergic to nuts'), findsOneWidget);

      // Cancel adds nothing.
      await scrollAndTap(tester, const Key('memory-add'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(p.memories, hasLength(1));

      final id = p.memories.single.id;
      await scrollAndTap(tester, Key('memory-forget-$id'));
      await tester.pumpAndSettle();
      expect(p.memories, isEmpty);
      await tester.tap(find.byKey(const Key('memory-undo')));
      await tester.pumpAndSettle();
      expect(p.memories.single.id, id);

      await scrollAndTap(tester, const Key('memories-forget-all'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('memories-forget-all-confirm')));
      await tester.pumpAndSettle();
      expect(p.memories, isEmpty);

      await tester.scrollUntilVisible(
        find.byKey(const Key('lina-name')),
        -200,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(find.byKey(const Key('lina-name')));
      await tester.pumpAndSettle();
      await typeAndSave(tester, 'Maya');
      expect(p.name, 'Maya');
      expect(find.text('Maya and you'), findsOneWidget);
    });

    testWidgets('a renamed guide is renamed everywhere, and greets by name', (
      tester,
    ) async {
      final p = await freshProfile();
      await p.setName('Maya');
      await p.setCallMe('Abhi');
      await showApp(tester, p);
      expect(find.text('Maya · AI guide'), findsOneWidget);
      expect(find.text('Meet Maya'), findsOneWidget);
      final voice = SilentVoice();
      await showApp(tester, p, home: GuideScreen(voice: voice));
      const greeting =
          "Hello, Abhi! I'm Maya, your AI guide. I'll help you find your way, talk with people and stay safe on your trip.";
      expect(find.text(greeting), findsOneWidget);
      await tester.tap(find.byKey(const Key('guide-hear')));
      await tester.pump();
      expect(voice.text, greeting);
      await tester.tap(find.byKey(const Key('guide-profile')));
      await tester.pumpAndSettle();
      expect(find.byType(GuideProfileScreen), findsOneWidget);
    });

    testWidgets('a full list says so and stops adding', (tester) async {
      final p = await freshProfile();
      for (var i = 0; i < GuideProfile.maxMemories; i++) {
        await p.remember('thing $i', t0);
      }
      await showApp(tester, p, home: const GuideProfileScreen());
      await tester.scrollUntilVisible(
        find.byKey(const Key('memory-add')),
        400,
        scrollable: find.byType(Scrollable).first,
      );
      final add = tester.widget<ButtonStyleButton>(
        find.byKey(const Key('memory-add')),
      );
      expect(add.onPressed, isNull);
      expect(find.byKey(const Key('memories-full')), findsOneWidget);
    });

    testWidgets('a refused save says so', (tester) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      final store = RefusingStore();
      SharedPreferencesStorePlatform.instance = store;
      await store.setValue('Bool', 'flutter.welcome.seen', true);
      final p = await GuideProfile.load();
      await showApp(tester, p, home: const GuideProfileScreen());
      store.refuse = true;
      await tester.tap(find.byKey(const Key('memory-add')));
      await tester.pumpAndSettle();
      await typeAndSave(tester, 'Allergic to nuts');
      expect(find.text('Could not save. Please try again.'), findsOneWidget);
      expect(p.memories, isEmpty);
    });

    // GLB-02: every shipped language, narrow phone, large text.
    for (final ui in kUiLocales) {
      testWidgets('renders in ${ui.tag} at 320 pt and 1.5x', (tester) async {
        final p = await freshProfile({'settings.locale': ui.tag});
        await p.setCallMe('Abhi');
        await p.remember('Allergic to nuts', t0);
        tester.platformDispatcher.textScaleFactorTestValue = 1.5;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await showApp(tester, p, home: const GuideProfileScreen(), width: 320);
        expect(tester.takeException(), isNull);
      });
    }
  });
}

/// A phone that refuses to delete stored values when [refuse] is set.
class RemoveRefusingStore extends InMemorySharedPreferencesStore {
  RemoveRefusingStore() : super.empty();
  bool refuse = false;

  @override
  Future<bool> remove(String key) =>
      refuse ? Future.value(false) : super.remove(key);
}
