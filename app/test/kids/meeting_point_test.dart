/// KID-02 meeting points: one at a time, shown on every child card while it
/// lasts (in the local language and English), gone when it ends.
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/kids/child_card_book.dart';
import 'package:travelbuddy/kids/child_card_screens.dart';
import 'package:travelbuddy/kids/meeting_point_book.dart';
import 'package:travelbuddy/kids/meeting_point_screens.dart';

import '../helpers.dart';

class NamePhotos implements PhotoStore {
  final List<String> removed = [];
  @override
  Future<void> init() async {}
  @override
  String? fileFor(String name) => null;
  @override
  Future<String> keep(String sourcePath, String recordId) async =>
      '$recordId.jpg';
  @override
  Future<void> remove(String name) async => removed.add(name);
  @override
  Future<void> sweep(bool Function(String) inUse, DateTime before) async {}
}

final now = DateTime.utc(2027, 4, 15, 10);

MeetingPoint point(String id, {required DateTime until, String? photo}) =>
    MeetingPoint(id: id, place: 'Big clock', until: until, photo: photo);

void main() {
  group('the book', () {
    test(
      'one at a time; an ended point is never current, and is deleted',
      () async {
        SharedPreferences.setMockInitialValues({
          MeetingPointBook.storeKey: jsonEncode({
            'version': 1,
            'points': [
              point(
                'old',
                until: now.subtract(const Duration(minutes: 1)),
                photo: 'old.jpg',
              ).toJson(),
            ],
          }),
        });
        final photos = NamePhotos();
        final book = await MeetingPointBook.load(
          photos: photos,
          now: () => now,
        );
        expect(book.records, isEmpty, reason: 'ended: deleted at start');
        expect(photos.removed, contains('old.jpg'));
        await book.replaceWith(
          point('a', until: now.add(const Duration(hours: 2))),
        );
        await book.replaceWith(
          point('b', until: now.add(const Duration(hours: 4))),
        );
        expect(book.records.map((p) => p.id), ['b']);
        expect(book.current!.id, 'b');
      },
    );

    test(
      'a point ends when its time comes, even while the app is open',
      () async {
        SharedPreferences.setMockInitialValues({});
        var clock = now;
        final book = await MeetingPointBook.load(
          photos: NamePhotos(),
          now: () => clock,
        );
        await book.replaceWith(
          point('a', until: now.add(const Duration(hours: 2))),
        );
        expect(book.current, isNotNull);
        clock = now.add(const Duration(hours: 2));
        expect(book.current, isNull);
      },
    );

    test('how long a point lasts', () {
      final at = DateTime(2027, 4, 15, 14, 30);
      expect(
        meetingEnd(at, MeetingDuration.twoHours),
        DateTime(2027, 4, 15, 16, 30),
      );
      expect(
        meetingEnd(at, MeetingDuration.fourHours),
        DateTime(2027, 4, 15, 18, 30),
      );
      expect(
        meetingEnd(at, MeetingDuration.today),
        DateTime(2027, 4, 15, 23, 59),
      );
      expect(
        meetingEnd(DateTime(2027, 4, 30, 9), MeetingDuration.tomorrow),
        DateTime(2027, 5, 1, 23, 59),
      );
    });

    // Found by CI at 23:59 on 31-Dec-2026: "end of today" set a minute before
    // midnight ended at once and was refused.
    test('late at night, "end of today" is not offered and two hours is', () {
      final day = DateTime(2026, 12, 31, 21, 59);
      expect(meetingChoices(day), contains(MeetingDuration.today));
      expect(meetingDefault(day), MeetingDuration.today);
      for (final late in [
        DateTime(2026, 12, 31, 22, 0),
        DateTime(2026, 12, 31, 23, 59),
      ]) {
        expect(meetingChoices(late), isNot(contains(MeetingDuration.today)));
        expect(meetingDefault(late), MeetingDuration.twoHours);
        // Opened before 22:00, saved after: two hours, never minutes.
        final end = meetingSaveEnd(late, MeetingDuration.today);
        expect(end, late.add(const Duration(hours: 2)));
        expect(end.isAfter(late), isTrue);
      }
      final ok = meetingSaveEnd(day, MeetingDuration.today);
      expect(ok, DateTime(2026, 12, 31, 23, 59));
    });
  });

  group('actions', () {
    Future<(MeetingPointBook, ActionRegistry)> world() async {
      SharedPreferences.setMockInitialValues({});
      final book = await MeetingPointBook.load(photos: NamePhotos());
      return (book, ActionRegistry()..registerAll(meetingPointActions(book)));
    }

    test('set needs a place and a future end; show; clear', () async {
      final (book, r) = await world();
      final later = DateTime.now().add(const Duration(hours: 2)).toUtc();
      expect(
        () => r.perform('meetingPoint.set', {
          'pointId': 'p1',
          'place': 'Clock',
          'until': DateTime.now()
              .subtract(const Duration(hours: 1))
              .toIso8601String(),
        }),
        throwsArgumentError,
      );
      expect(
        () => r.perform('meetingPoint.set', {
          'pointId': 'p1',
          'place': ' ',
          'until': later.toIso8601String(),
        }),
        throwsArgumentError,
      );
      await r.perform('meetingPoint.set', {
        'pointId': 'p1',
        'place': ' Big clock ',
        'note': 'Main hall',
        'until': later.toIso8601String(),
      });
      final shown = await r.perform('meetingPoint.show', const {});
      expect(shown.facts['place'], 'Big clock');
      expect(shown.show, const Presentation(AppScreen.childCards));
      await r.perform('meetingPoint.clear', const {});
      expect(book.current, isNull);
      expect(
        (await r.perform('meetingPoint.show', const {})).facts['set'],
        isFalse,
      );
    });

    test('Lina can say it, but only the parent sets it', () async {
      final (book, r) = await world();
      final o = await r.invoke('meetingPoint.set', {
        'pointId': 'p1',
        'place': 'Clock',
        'until': DateTime.now().add(const Duration(hours: 1)).toIso8601String(),
      }, origin: ActionOrigin.model);
      expect(o, isA<ActionNeedsTap>());
      expect(book.current, isNull);
    });
  });

  group('screens', () {
    Future<(ChildCardBook, MeetingPointBook)> show(
      WidgetTester tester, {
      double width = 400,
    }) async {
      phoneSurface(tester, width: width, height: 1400);
      final settings = await freshSettings();
      final trips = await currentBook();
      await trips.createTrip(
        title: 'Kyoto',
        destination: 'JP',
        localLanguage: 'ja',
      );
      final cards = await ChildCardBook.load(photos: NamePhotos());
      await cards.save(
        ChildCard(
          id: cards.newId(),
          name: 'Ana',
          parentPhone: '+44 7700 900123',
        ),
      );
      final points = await MeetingPointBook.load(photos: NamePhotos());
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: trips,
          medication: await currentMedication(),
          childCards: cards,
          meetingPoints: points,
          home: ChildCardListScreen(picker: (_) async => '/tmp/clock.jpg'),
        ),
      );
      await tester.pumpAndSettle();
      return (cards, points);
    }

    testWidgets('set it; every card shows it, in Japanese and English', (
      tester,
    ) async {
      final (cards, points) = await show(tester);
      await tester.tap(find.byKey(const Key('meet-set')));
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('meet-save'));
      await tester.pumpAndSettle();
      expect(find.text('Say where to meet.'), findsOneWidget);
      await tester.enterText(
        find.byKey(const Key('meet-place')),
        'Under the big clock',
      );
      await tester.enterText(
        find.byKey(const Key('meet-note')),
        'Main hall, by the ticket gates',
      );
      await scrollAndTap(tester, const Key('meet-save'));
      await tester.pumpAndSettle();
      expect(points.current!.place, 'Under the big clock');
      expect(find.byKey(const Key('meet-place-text')), findsOneWidget);
      expect(find.textContaining('Until '), findsOneWidget);

      await tester.tap(find.text('Ana'));
      await tester.pumpAndSettle();
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
      await tester.pumpAndSettle();
      expect(find.text('Meeting point: Under the big clock'), findsOneWidget);
      expect(find.text('待ち合わせ場所：Under the big clock'), findsOneWidget);
      expect(find.byKey(const Key('child-face-meeting-note')), findsOneWidget);
      Navigator.of(tester.element(find.byType(ChildCardView))).pop();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('meet-remove')));
      await tester.pumpAndSettle();
      expect(points.current, isNull);
      expect(find.byKey(const Key('meet-set')), findsOneWidget);
    });

    testWidgets('a narrow phone at 2x text: nothing overflows', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await show(tester, width: 320);
      expect(tester.takeException(), isNull);
      await scrollAndTap(tester, const Key('meet-set'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });
}
