// GRP-03: where everyone is, and the meeting point: the estimates, two
// phones through the stand-in server, and the page as a traveller uses it.
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/data_export.dart';
import 'package:travelbuddy/l10n/app_localizations.dart';
import 'package:travelbuddy/location/here.dart';
import 'package:travelbuddy/shell/home_shell.dart';
import 'package:travelbuddy/trips/group_where.dart';
import 'package:travelbuddy/trips/group_where_screen.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/shared_trip.dart';
import 'package:travelbuddy/trips/shared_trip_screen.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import '../helpers.dart';
import 'fake_group_server.dart';

/// Nishiki Market's east end, Kyoto, and a spot 1.1 km north of it.
const nishiki = (35.00503, 135.76488);
const north = (35.01503, 135.76488);

class FakeLocator implements Locator {
  FakeLocator(this.at, {this.problem});
  (double, double) at;
  HereProblem? problem;
  int asked = 0;

  @override
  Future<Here> locate(Locale locale) async {
    asked++;
    if (problem case final p?) throw HereUnavailable(p);
    return Here(
      latitude: at.$1,
      longitude: at.$2,
      accuracyMeters: 12,
      at: DateTime.utc(2027, 1, 2, 9),
    );
  }

  @override
  Future<void> openSettings(HereProblem problem) async {}
}

String clock(DateTime t) => keepTogether(
  const DefaultMaterialLocalizations().formatTimeOfDay(
    TimeOfDay.fromDateTime(t.toLocal()),
  ),
);

void main() {
  setUp(useDiskRegistry);

  group('estimates', () {
    test('distance and walk: a straight line, a third longer on streets, '
        '80 m a minute, never under a minute', () {
      final m = metersBetween(nishiki.$1, nishiki.$2, north.$1, north.$2);
      expect(m, closeTo(1112, 2));
      expect(walkMinutes(m), 19);
      expect(walkMinutes(0), 1);
      // Across the world it is still a number, never an error.
      expect(metersBetween(35, 135, -35, -45), closeTo(20015000, 10000));
    });

    test('distance text: metres to 10 m, then kilometres; miles where '
        'people walk in miles', () async {
      final l = await AppLocalizations.delegate.load(const Locale('en'));
      const india = Locale('en', 'IN');
      expect(distanceText(l, india, 846), '850 m');
      expect(distanceText(l, india, 1234), '1.2 km');
      expect(distanceText(l, india, 12345), '12 km');
      expect(distanceText(l, const Locale('en', 'US'), 1609.344), '1 mi');
      expect(distanceText(l, const Locale('en', 'GB'), 50), '0.1 mi');
      final de = await AppLocalizations.delegate.load(const Locale('de'));
      expect(distanceText(de, const Locale('de', 'DE'), 1234), '1,2 km');
    });

    test('a meeting time already past today is tomorrow', () {
      final now = DateTime(2027, 1, 2, 18, 0);
      expect(
        nextAt(const TimeOfDay(hour: 19, minute: 30), now),
        DateTime(2027, 1, 2, 19, 30),
      );
      expect(
        nextAt(const TimeOfDay(hour: 9, minute: 0), now),
        DateTime(2027, 1, 3, 9, 0),
      );
    });

    test('labels follow the server rule', () {
      expect(pointLabelOk('East gate'), isTrue);
      expect(pointLabelOk('  '), isFalse);
      expect(pointLabelOk('x' * 81), isFalse);
      expect(pointLabelOk('a\nb'), isFalse);
    });
  });

  group('two phones', () {
    late FakeGroupServer server;
    late FakeLocator here;
    late GroupWhereService mine;
    late String tripId;
    late Map<String, Object?> rita;

    DateTime now() =>
        DateTime.fromMillisecondsSinceEpoch(server.now, isUtc: true);

    setUp(() async {
      await freshSettings();
      final book = await currentBook();
      tripId = (await book.createTrip(
        title: 'Kyoto',
        destination: 'JP',
        start: const CalendarDate(2027, 4, 12),
        end: const CalendarDate(2027, 4, 18),
      )).id;
      server = FakeGroupServer();
      groupsOpen = true;
      groupSync = GroupSync(
        book: book,
        groups: await GroupBook.shared(),
        worker: server.client(),
      );
      here = FakeLocator(nishiki);
      locator = here;
      mine = GroupWhereService(sync: groupSync!, now: now);
      final link = await groupSync!.share(tripId, 'Nusrat');
      final joined = await server.call('join', {
        'invite': link.invite,
        'name': 'Rita',
      });
      rita = {
        'groupId': joined['groupId'],
        'memberId': joined['memberId'],
        'secret': joined['secret'],
      };
      await groupSync!.sync(tripId);
    });

    test('nobody is shown until they choose; a position ends on time, on '
        'stop, or when the member leaves', () async {
      var w = await mine.refresh(tripId, const Locale('en'));
      expect(w.positions, isEmpty);
      expect(here.asked, 0, reason: 'not showing: no location is read');

      w = await mine.start(
        tripId,
        const Duration(hours: 1),
        const Locale('en'),
      );
      expect(mine.sharingUntil(tripId), now().add(const Duration(hours: 1)));
      final seen = await server.call('where', rita);
      expect(
        (seen['positions']! as List).single,
        containsPair('lat', 35.00503),
      );

      // While showing, each refresh sends a fresh position.
      here.at = north;
      server.now += 60000;
      await mine.tick(const Locale('en'));
      final moved = await server.call('where', rita);
      expect(
        (moved['positions']! as List).single,
        containsPair('lat', 35.01503),
      );

      // Past the hour it is gone on both sides; the phone stops sending.
      server.now += const Duration(hours: 1).inMilliseconds;
      expect(mine.sharingUntil(tripId), isNull);
      expect(mine.sharingTrips, isEmpty);
      w = await mine.refresh(tripId, const Locale('en'));
      expect(w.positions, isEmpty);

      // Stop takes it away at once.
      await mine.start(tripId, const Duration(hours: 3), const Locale('en'));
      await mine.stop(tripId);
      expect(mine.sharingUntil(tripId), isNull);
      expect((await server.call('where', rita))['positions'], isEmpty);

      // Leaving the trip takes it, and the phone forgets its choice.
      await mine.start(tripId, const Duration(hours: 3), const Locale('en'));
      await groupSync!.leave(tripId);
      expect((await server.call('where', rita))['positions'], isEmpty);
      final prefs = await SharedPreferences.getInstance();
      expect(
        prefs.getKeys().where((k) => k.startsWith('groupwhere.')),
        isEmpty,
      );
    });

    test('a meeting point Rita sets reaches this phone with its time and who '
        'set it; it ends 3 hours after', () async {
      final meetAt = now().add(const Duration(hours: 2));
      await server.call('point', {
        ...rita,
        'point': {
          'lat': north.$1,
          'lng': north.$2,
          'label': 'Kamo river steps',
          'meetAt': meetAt.toIso8601String(),
        },
      });
      final w = await mine.refresh(tripId, const Locale('en'));
      expect(w.point!.label, 'Kamo river steps');
      expect(w.point!.meetAt, meetAt);
      expect(w.point!.byName, 'Rita');
      server.now += const Duration(hours: 5).inMilliseconds;
      expect((await mine.refresh(tripId, const Locale('en'))).point, isNull);
    });

    test('location switched off while showing: it stops and the server '
        'forgets, with no asking again every minute', () async {
      await mine.start(tripId, const Duration(hours: 3), const Locale('en'));
      here.problem = HereProblem.denied;
      server.now += 60000;
      await mine.tick(const Locale('en'));
      expect(mine.sharingUntil(tripId), isNull);
      expect(mine.hasWork, isFalse);
      expect((await server.call('where', rita))['positions'], isEmpty);
      final asked = here.asked;
      await mine.tick(const Locale('en'));
      expect(here.asked, asked);
    });

    test('a stop made offline is sent when the phone is back online', () async {
      await mine.start(tripId, const Duration(hours: 3), const Locale('en'));
      server.offline = true;
      await expectLater(mine.stop(tripId), throwsA(isA<GroupRefused>()));
      expect(mine.sharingUntil(tripId), isNull, reason: 'stopped here at once');
      expect(mine.hasWork, isTrue);
      server.offline = false;
      expect((await server.call('where', rita))['positions'], hasLength(1));
      await mine.tick(const Locale('en'));
      expect((await server.call('where', rita))['positions'], isEmpty);
      expect(mine.hasWork, isFalse);
    });

    test(
      'without a position nothing is sent, and the reason is given',
      () async {
        here.problem = HereProblem.denied;
        await expectLater(
          mine.start(tripId, const Duration(hours: 1), const Locale('en')),
          throwsA(isA<HereUnavailable>()),
        );
        await expectLater(
          mine.setPoint(tripId, 'Gate', null, const Locale('en')),
          throwsA(isA<HereUnavailable>()),
        );
        expect(server.calls.where((c) => c.endsWith('/where')), isEmpty);
        expect(server.calls.where((c) => c.endsWith('/point')), isEmpty);
        expect(mine.sharingUntil(tripId), isNull);
      },
    );

    test('switched off, nobody starts showing; stopping still works; a '
        'trip left on the server is marked gone', () async {
      await mine.start(tripId, const Duration(hours: 1), const Locale('en'));
      server.enabled = false;
      groupsOpen = false;
      await expectLater(
        mine.setPoint(tripId, 'Gate', null, const Locale('en')),
        throwsA(
          isA<GroupRefused>().having((e) => e.trouble, 't', GroupTrouble.off),
        ),
      );
      await mine.stop(tripId);
      expect((await server.call('where', rita))['positions'], isEmpty);
      // The server forgets this member (deleted after the trip, say).
      final link = groupSync!.groups.link(tripId)!;
      server.groups[link.groupId]!.members.remove(link.memberId);
      await expectLater(
        mine.refresh(tripId, const Locale('en')),
        throwsA(isA<GroupRefused>()),
      );
      expect(groupSync!.groups.link(tripId)!.gone, isTrue);
    });
  });

  group('the page', () {
    late FakeGroupServer server;
    late FakeLocator here;
    late Map<String, Object?> rita;
    late List<Uri> opened;

    DateTime now() =>
        DateTime.fromMillisecondsSinceEpoch(server.now, isUtc: true);

    Future<(String, ActionRegistry)> show(WidgetTester tester) async {
      phoneSurface(tester);
      final settings = await freshSettings();
      final book = await currentBook();
      final tripId = (await book.createTrip(
        title: 'Kyoto',
        destination: 'JP',
        start: const CalendarDate(2027, 4, 12),
        end: const CalendarDate(2027, 4, 18),
      )).id;
      server = FakeGroupServer();
      groupsOpen = true;
      groupSync = GroupSync(
        book: book,
        groups: await GroupBook.shared(),
        worker: server.client(),
      );
      groupWhere = GroupWhereService(sync: groupSync!, now: now);
      here = FakeLocator(nishiki);
      locator = here;
      opened = [];
      openHereLink = (u) async {
        opened.add(u);
        return true;
      };
      final link = await tester.runAsync(
        () => groupSync!.share(tripId, 'Nusrat'),
      );
      final joined = await tester.runAsync(
        () => server.call('join', {'invite': link!.invite, 'name': 'Rita'}),
      );
      rita = {
        'groupId': joined!['groupId'],
        'memberId': joined['memberId'],
        'secret': joined['secret'],
      };
      await tester.runAsync(() => groupSync!.sync(tripId));
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: book,
          medication: await currentMedication(),
        ),
      );
      await tester.pumpAndSettle();
      return (tripId, ActionScope.of(tester.element(find.byType(HomeShell))));
    }

    Future<void> reach(WidgetTester tester, Finder finder) async {
      final list = find
          .descendant(
            of: find.byType(ListView).last,
            matching: find.byType(Scrollable),
          )
          .first;
      tester.state<ScrollableState>(list).position.jumpTo(0);
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(finder, 100, scrollable: list);
      await tester.pumpAndSettle();
    }

    Future<void> tapOn(WidgetTester tester, Key key) async {
      if (find.byKey(key).hitTestable().evaluate().isEmpty) {
        await reach(tester, find.byKey(key));
      }
      await tester.tap(find.byKey(key));
      await tester.pumpAndSettle();
    }

    Future<void> openWhere(WidgetTester tester, String tripId) async {
      await tester.tap(find.byKey(const Key('tab-trip')));
      await tester.pumpAndSettle();
      await scrollAndTap(tester, Key('trip-share-$tripId'));
      await tester.pumpAndSettle();
      await tapOn(tester, const Key('group-where'));
      expect(find.byType(GroupWhereScreen), findsOneWidget);
    }

    /// Pulls the page down, as a person would, to fetch now.
    Future<void> pull(WidgetTester tester) async {
      final list = find
          .descendant(
            of: find.byType(ListView).last,
            matching: find.byType(Scrollable),
          )
          .first;
      tester.state<ScrollableState>(list).position.jumpTo(0);
      await tester.pumpAndSettle();
      await tester.fling(
        find.byKey(const Key('where-list')),
        const Offset(0, 400),
        1000,
      );
      await tester.pumpAndSettle();
    }

    testWidgets('from the sharing page: nobody shown yet; Rita shows where '
        'she is and sets a meeting point; the page says where and when, and '
        'her walk', (tester) async {
      final (tripId, _) = await show(tester);
      await openWhere(tester, tripId);
      expect(find.byKey(const Key('where-point-none')), findsOneWidget);
      expect(find.text('Not showing where they are'), findsOneWidget);
      expect(find.text('You are not showing where you are'), findsOneWidget);
      await reach(tester, find.byKey(const Key('where-not-showing')));
      expect(
        find.textContaining('sent only while TravelBuddy is open'),
        findsOneWidget,
      );

      // On Rita's phone: her position (1.1 km north) and a point at Nishiki,
      // in two hours.
      final meetAt = now().add(const Duration(hours: 2));
      await tester.runAsync(() async {
        await server.call('where', {
          ...rita,
          'position': {
            'lat': north.$1,
            'lng': north.$2,
            'until': now().add(const Duration(hours: 1)).toIso8601String(),
          },
        });
        await server.call('point', {
          ...rita,
          'point': {
            'lat': nishiki.$1,
            'lng': nishiki.$2,
            'label': 'Nishiki Market, east gate',
            'meetAt': meetAt.toIso8601String(),
          },
        });
      });
      await pull(tester);
      expect(find.text('Nishiki Market, east gate'), findsOneWidget);
      expect(find.text('Meet at ${clock(meetAt)}'), findsOneWidget);
      expect(find.text('Set by Rita at ${clock(now())}'), findsOneWidget);
      expect(
        find.text('About 19 min walk to the meeting point · Updated just now'),
        findsOneWidget,
      );
      await reach(tester, find.byKey(const Key('where-walk-note')));
      expect(
        find.textContaining('estimates from the straight-line distance'),
        findsOneWidget,
      );

      // Twenty minutes with nothing new: last seen, not there now.
      server.now += const Duration(minutes: 20).inMilliseconds;
      await pull(tester);
      expect(
        find.text(
          'About 19 min walk to the meeting point · '
          'Last seen at ${clock(now().subtract(const Duration(minutes: 20)))}',
        ),
        findsOneWidget,
      );

      // Walk there opens walking directions to the point in the maps app.
      await tapOn(tester, const Key('where-point-walk'));
      expect(opened.single.queryParameters['travelmode'], 'walking');
      expect(
        opened.single.queryParameters['destination'],
        '${nishiki.$1},${nishiki.$2}',
      );
      // Rita's row opens walking directions to her.
      await tapOn(tester, Key('where-member-${rita['memberId']}'));
      expect(
        opened.last.queryParameters['destination'],
        '${north.$1},${north.$2}',
      );

      // Back on the sharing page the row says it too.
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(
        find.text(
          'Nishiki Market, east gate · 1 person is showing where they are',
        ),
        findsOneWidget,
      );
    });

    testWidgets('showing where I am for 3 hours, then stopping', (
      tester,
    ) async {
      final (tripId, _) = await show(tester);
      await openWhere(tester, tripId);
      await tapOn(tester, const Key('where-for-3'));
      await tapOn(tester, const Key('where-show'));
      final until = now().add(const Duration(hours: 3));
      expect(
        find.text('The others can see where you are until ${clock(until)}.'),
        findsOneWidget,
      );
      final seen = await tester.runAsync(() => server.call('where', rita));
      final p = (seen!['positions']! as List).single as Map;
      expect(p['name'], 'Nusrat');
      expect(p['until'], until.toIso8601String());
      // My own row says it was just updated; no walk to myself.
      await reach(tester, find.text('Nusrat (you)'));
      expect(find.text('Updated just now'), findsOneWidget);

      await tapOn(tester, const Key('where-stop'));
      expect(find.byKey(const Key('where-not-showing')), findsOneWidget);
      final after = await tester.runAsync(() => server.call('where', rita));
      expect(after!['positions'], isEmpty);
    });

    testWidgets('setting a meeting point where I stand: a name is needed; '
        'then everyone sees it; clearing it', (tester) async {
      final (tripId, _) = await show(tester);
      await openWhere(tester, tripId);
      await tapOn(tester, const Key('where-point-set'));
      expect(find.text('A meeting point where you are'), findsOneWidget);
      await tester.tap(find.byKey(const Key('where-point-save')));
      await tester.pumpAndSettle();
      expect(
        find.text('Give it a name of up to 80 characters.'),
        findsOneWidget,
      );
      await tester.enterText(
        find.byKey(const Key('where-point-label')),
        'Hotel lobby',
      );
      await tester.tap(find.byKey(const Key('where-point-save')));
      await tester.pumpAndSettle();
      expect(find.text('Hotel lobby'), findsOneWidget);
      expect(find.text('No time agreed'), findsOneWidget);
      expect(find.text('Set by you at ${clock(now())}'), findsOneWidget);
      final seen = await tester.runAsync(() => server.call('where', rita));
      expect((seen!['point']! as Map)['label'], 'Hotel lobby');
      expect((seen['point']! as Map)['lat'], nishiki.$1);

      await tapOn(tester, const Key('where-point-clear'));
      expect(find.byKey(const Key('where-point-none')), findsOneWidget);
      final after = await tester.runAsync(() => server.call('where', rita));
      expect(after!['point'], isNull);
    });

    testWidgets('location refused: the page says why and offers the phone '
        'settings; nothing is sent', (tester) async {
      final (tripId, _) = await show(tester);
      await openWhere(tester, tripId);
      here.problem = HereProblem.denied;
      await tapOn(tester, const Key('where-show'));
      await reach(tester, find.byKey(const Key('where-here-problem')));
      expect(find.byKey(const Key('where-here-problem')), findsOneWidget);
      expect(find.text('Open settings'), findsOneWidget);
      expect(groupWhere!.sharingUntil(tripId), isNull);
      final seen = await tester.runAsync(() => server.call('where', rita));
      expect(seen!['positions'], isEmpty);
    });

    testWidgets('offline: the page says so and keeps the last answer', (
      tester,
    ) async {
      final (tripId, _) = await show(tester);
      await tester.runAsync(
        () => server.call('point', {
          ...rita,
          'point': {
            'lat': nishiki.$1,
            'lng': nishiki.$2,
            'label': 'Station',
            'meetAt': null,
          },
        }),
      );
      await openWhere(tester, tripId);
      expect(find.text('Station'), findsOneWidget);
      server.offline = true;
      await pull(tester);
      expect(find.byKey(const Key('where-trouble')), findsOneWidget);
      expect(find.text('Station'), findsOneWidget);
    });

    testWidgets("Lina's group.where gives the point, the time and each walk, "
        'and opens the page; she cannot set or show anything', (tester) async {
      final (tripId, actions) = await show(tester);
      final meetAt = now().add(const Duration(hours: 1));
      await tester.runAsync(() async {
        await server.call('where', {
          ...rita,
          'position': {
            'lat': north.$1,
            'lng': north.$2,
            'until': now().add(const Duration(hours: 1)).toIso8601String(),
          },
        });
        await server.call('point', {
          ...rita,
          'point': {
            'lat': nishiki.$1,
            'lng': nishiki.$2,
            'label': 'East gate',
            'meetAt': meetAt.toIso8601String(),
          },
        });
      });
      final done = await tester.runAsync(
        () =>
            actions.invoke('group.where', const {}, origin: ActionOrigin.model),
      );
      await tester.pumpAndSettle();
      final facts = (done! as ActionDone).facts;
      expect(facts['shared'], isTrue);
      expect((facts['meetingPoint']! as Map)['label'], 'East gate');
      expect((facts['meetingPoint']! as Map)['setBy'], 'Rita');
      final members = (facts['members']! as List).cast<Map<Object?, Object?>>();
      final r = members.firstWhere((m) => m['name'] == 'Rita');
      expect(r['estimatedWalkMinutesToMeetingPoint'], 19);
      expect(r['lastSeenNotCurrent'], isFalse);
      expect(
        members.firstWhere((m) => m['name'] == 'you')['showsWhereTheyAre'],
        isFalse,
      );
      expect(find.byType(GroupWhereScreen), findsOneWidget);
      final spec = actions.specs.firstWhere((s) => s.name == 'group.where');
      expect(spec.risk, ActionRisk.look);
      // A trip that is not shared opens the sharing page instead.
      final book = TripScope.of(
        tester.element(find.byType(HomeShell, skipOffstage: false)),
      );
      final other = await tester.runAsync(
        () => book.createTrip(title: 'Goa', destination: 'IN'),
      );
      final solo = await tester.runAsync(
        () => actions.invoke('group.where', {
          'tripId': other!.id,
        }, origin: ActionOrigin.model),
      );
      await tester.pumpAndSettle();
      expect((solo! as ActionDone).facts['shared'], isFalse);
      expect(find.byType(SharedTripScreen), findsOneWidget);
      expect(tripId, isNotEmpty);
    });

    testWidgets('export says until when I show where I am, never the '
        'secret', (tester) async {
      final (tripId, _) = await show(tester);
      await openWhere(tester, tripId);
      await tapOn(tester, const Key('where-show'));
      final export = buildExport(
        trips: TripScope.of(
          tester.element(find.byType(HomeShell, skipOffstage: false)),
        ),
        medication: await currentMedication(),
        groups: groupSync!.groups,
        now: now(),
        appVersion: 'test',
      );
      final shared =
          (jsonDecode(export.json) as Map)['sharedTrips'] as List<Object?>;
      expect(
        (shared.single! as Map)['showingMyLocationUntil'],
        now().add(const Duration(hours: 1)).toIso8601String(),
      );
      expect(
        export.json,
        isNot(contains(groupSync!.groups.link(tripId)!.secret)),
      );
    });
  });
}
