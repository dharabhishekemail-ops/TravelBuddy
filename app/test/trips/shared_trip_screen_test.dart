// GRP-01: sharing a trip and joining one, through the app's pages, with a
// companion on another phone played through the stand-in server.
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/data_export.dart';
import 'package:travelbuddy/shell/home_shell.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/shared_trip.dart';
import 'package:travelbuddy/trips/shared_trip_screen.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import '../helpers.dart';
import 'fake_group_server.dart';

void main() {
  setUp(useDiskRegistry);

  late FakeGroupServer server;
  late List<String> sent;

  Future<(TripBook, ActionRegistry)> show(
    WidgetTester tester, {
    bool open = true,
    Future<void> Function(TripBook)? before,
  }) async {
    phoneSurface(tester);
    final settings = await freshSettings();
    final book = await currentBook();
    await before?.call(book);
    server = FakeGroupServer(enabled: open);
    groupsOpen = open;
    groupSync = GroupSync(
      book: book,
      groups: await GroupBook.shared(),
      worker: server.client(),
    );
    sent = [];
    shareInvitation = (text) async => sent.add(text);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: book,
        medication: await currentMedication(),
      ),
    );
    await tester.pumpAndSettle();
    return (book, ActionScope.of(tester.element(find.byType(HomeShell))));
  }

  Future<String> kyoto(TripBook book) async => (await book.createTrip(
    title: 'Kyoto',
    destination: 'JP',
    start: const CalendarDate(2027, 4, 12),
    end: const CalendarDate(2027, 4, 18),
  )).id;

  Future<void> openSharing(WidgetTester tester, String tripId) async {
    await tester.tap(find.byKey(const Key('tab-trip')));
    await tester.pumpAndSettle();
    await scrollAndTap(tester, Key('trip-share-$tripId'));
    await tester.pumpAndSettle();
    expect(find.byType(SharedTripScreen), findsOneWidget);
  }

  /// Scrolls the page from its top until [finder] is on screen, as a
  /// person would.
  Future<void> reach(WidgetTester tester, Finder finder) async {
    // The page's own list (selectable text has a scrollable of its own).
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

  Future<void> enter(WidgetTester tester, Key key, String text) async {
    await reach(tester, find.byKey(key));
    await tester.enterText(find.byKey(key), text);
    await tester.pump();
  }

  Future<void> tapOn(WidgetTester tester, Key key) async {
    if (find.byType(ListView).evaluate().isNotEmpty &&
        find.byKey(key).hitTestable().evaluate().isEmpty) {
      await reach(tester, find.byKey(key));
    }
    if (find.byKey(key).hitTestable().evaluate().isEmpty) {
      await scrollAndTap(tester, key);
    } else {
      await tester.tap(find.byKey(key));
    }
    await tester.pumpAndSettle();
  }

  /// Nusrat shares Kyoto from its card; returns the invitation.
  Future<String> shareKyoto(WidgetTester tester, String id) async {
    await openSharing(tester, id);
    await enter(tester, const Key('group-name'), 'Nusrat');
    await tapOn(tester, const Key('group-share'));
    final link = (await GroupBook.shared()).link(id)!;
    return link.invite!;
  }

  testWidgets('share a trip from its card: what is shared, the invitation, '
      'a companion joins, the card says with whom', (tester) async {
    String? id;
    await show(tester, before: (b) async => id = await kyoto(b));
    await tester.tap(find.byKey(const Key('tab-trip')));
    await tester.pumpAndSettle();
    expect(find.text('Share with travel companions'), findsOneWidget);
    await openSharing(tester, id!);
    expect(find.byKey(const Key('group-intro')), findsOneWidget);
    await reach(tester, find.byKey(const Key('group-not-shared')));
    expect(
      find.textContaining('Never shared: your wallet, medicines'),
      findsOneWidget,
    );
    // A name the server would refuse is said before anything is sent.
    await enter(tester, const Key('group-name'), '<Nusrat>');
    await tapOn(tester, const Key('group-share'));
    await reach(
      tester,
      find.text('Use 1 to 40 letters, numbers, spaces, dots or hyphens.'),
    );
    expect(server.calls.where((c) => c.contains('share')), isEmpty);

    await enter(tester, const Key('group-name'), 'Nusrat');
    await tapOn(tester, const Key('group-share'));
    final invite = (await GroupBook.shared()).link(id!)!.invite!;
    await reach(tester, find.text('Nusrat (you)'));
    await reach(tester, find.text(invite));
    await reach(tester, find.byKey(const Key('group-kept')));
    await tapOn(tester, const Key('group-invite-send'));
    expect(sent.single, contains(invite));
    expect(sent.single, contains('“Kyoto”'));

    // Rita joins on her phone; Nusrat's page shows her after a sync.
    await server.call('join', {'invite': invite, 'name': 'Rita'});
    await tapOn(tester, const Key('group-sync'));
    await reach(tester, find.text('Rita'));
    Navigator.of(tester.element(find.byType(SharedTripScreen))).pop();
    await tester.pumpAndSettle();
    expect(find.text('Shared with Rita'), findsOneWidget);
  });

  testWidgets('copying the invitation puts it on the clipboard', (
    tester,
  ) async {
    final copied = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied.add((call.arguments as Map)['text'] as String);
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    String? id;
    await show(tester, before: (b) async => id = await kyoto(b));
    final invite = await shareKyoto(tester, id!);
    await tapOn(tester, const Key('group-invite-copy'));
    expect(copied.single, invite);
    expect(find.text('Invitation copied'), findsOneWidget);
  });

  testWidgets('a new invitation replaces the old one', (tester) async {
    String? id;
    await show(tester, before: (b) async => id = await kyoto(b));
    final old = await shareKyoto(tester, id!);
    await tapOn(tester, const Key('group-invite-new'));
    final fresh = (await GroupBook.shared()).link(id!)!.invite!;
    expect(fresh, isNot(old));
    await reach(tester, find.text(fresh));
    expect(
      (await server.call('join', {'invite': old, 'name': 'Rita'}))['error'],
      'group-invite-invalid',
    );
  });

  testWidgets('switched off on the server: the page says so, no form', (
    tester,
  ) async {
    String? id;
    await show(tester, open: false, before: (b) async => id = await kyoto(b));
    await openSharing(tester, id!);
    await reach(tester, find.byKey(const Key('group-off')));
    expect(find.byKey(const Key('group-share')), findsNothing);
    Navigator.of(tester.element(find.byType(SharedTripScreen))).pop();
    await tester.pumpAndSettle();
    await tapOn(tester, const Key('trip-join'));
    await reach(tester, find.byKey(const Key('join-off')));
  });

  testWidgets('the same part changed on two phones: the card says so, the '
      'page asks, and the choice is applied', (tester) async {
    String? id;
    final (book, _) = await show(
      tester,
      before: (b) async => id = await kyoto(b),
    );
    final invite = await shareKyoto(tester, id!);
    final rita = await server.call('join', {'invite': invite, 'name': 'Rita'});
    final access = {
      'groupId': rita['groupId'],
      'memberId': rita['memberId'],
      'secret': rita['secret'],
    };
    // Rita moves the trip a day later; Nusrat renames it meanwhile.
    final trip = ((rita['items']! as Map)['trip'] as Map)['data'] as Map;
    await server.call('sync', {
      ...access,
      'since': 0,
      'changes': [
        {
          'key': 'trip',
          'base': 1,
          'data': {...trip, 'start': '2027-04-13', 'end': '2027-04-19'},
        },
      ],
    });
    await book.updateTrip(book.trip(id!)!.copyWith(title: 'Kyoto & Nara'));
    await tapOn(tester, const Key('group-sync'));
    expect(find.byKey(const Key('group-conflict-trip')), findsOneWidget);
    expect(
      find.text('Also changed by Rita. Choose which version everyone keeps.'),
      findsOneWidget,
    );
    expect(
      find.text('Theirs: Kyoto · Tue, Apr 13 – Mon, Apr 19'),
      findsOneWidget,
    );
    expect(
      find.text('Mine: Kyoto & Nara · Mon, Apr 12 – Sun, Apr 18'),
      findsOneWidget,
    );
    Navigator.of(tester.element(find.byType(SharedTripScreen))).pop();
    await tester.pumpAndSettle();
    expect(find.text('Changed on two phones'), findsOneWidget);

    await scrollAndTap(tester, Key('trip-share-${id!}'));
    await tester.pumpAndSettle();
    await tapOn(tester, const Key('group-use-theirs-trip'));
    expect(find.byKey(const Key('group-conflict-trip')), findsNothing);
    expect(book.trip(id!)!.title, 'Kyoto');
    expect(book.trip(id!)!.start, const CalendarDate(2027, 4, 13));
    await reach(tester, find.textContaining('Up to date'));
  });

  testWidgets('join from the Trips page: the whole message pasted works; a '
      'wrong or old one is explained', (tester) async {
    final (book, _) = await show(tester);
    // Someone else shared a trip through the server.
    final owner = await server.call('share', {
      'name': 'Rita',
      'items': {
        'trip': {
          'title': 'Lisbon',
          'destination': 'PT',
          'start': '2027-05-01',
          'end': '2027-05-05',
        },
        'traveler:t-rita': {'name': 'Rita'},
        'costs': {'currency': 'EUR'},
      },
    });
    final invite = owner['invite']! as String;
    await tester.tap(find.byKey(const Key('tab-trip')));
    await tester.pumpAndSettle();
    await tapOn(tester, const Key('trip-join'));
    expect(find.byType(JoinTripScreen), findsOneWidget);
    await enter(tester, const Key('join-code'), 'hello');
    await enter(tester, const Key('join-name'), 'Nusrat');
    await tapOn(tester, const Key('join-go'));
    await reach(
      tester,
      find.text('That is not a TravelBuddy invitation. It starts with TB1-.'),
    );
    final stale = '${invite.substring(0, invite.length - 4)}AAAA';
    await enter(tester, const Key('join-code'), stale);
    await tapOn(tester, const Key('join-go'));
    await reach(tester, find.byKey(const Key('join-trouble')));
    expect(book.trips, isEmpty);

    await enter(
      tester,
      const Key('join-code'),
      'Join my trip “Lisbon” in TravelBuddy: … paste this invitation: $invite',
    );
    await tapOn(tester, const Key('join-go'));
    expect(find.byType(JoinTripScreen), findsNothing);
    expect(find.text('You joined “Lisbon”.'), findsOneWidget);
    final trip = book.active!;
    expect(trip.title, 'Lisbon');
    expect(trip.costs!.currency, 'EUR');
    expect(book.traveler('t-rita')!.name, 'Rita');
    expect(find.text('Shared with Rita'), findsOneWidget);
  });

  testWidgets('stop sharing: asked first; the trip stays, the card offers to '
      'share again', (tester) async {
    String? id;
    final (book, _) = await show(
      tester,
      before: (b) async => id = await kyoto(b),
    );
    await shareKyoto(tester, id!);
    await tapOn(tester, const Key('group-leave'));
    expect(find.text('Stop sharing this trip?'), findsOneWidget);
    await tapOn(tester, const Key('group-leave-cancel'));
    expect((await GroupBook.shared()).link(id!), isNotNull);
    await tapOn(tester, const Key('group-leave'));
    await tapOn(tester, const Key('group-leave-yes'));
    expect((await GroupBook.shared()).link(id!), isNull);
    expect(book.trip(id!), isNotNull);
    await reach(tester, find.byKey(const Key('group-share')));
    expect(server.groups, isEmpty, reason: 'the last one out deletes it');
  });

  testWidgets('deleted on the server: the page says so and keeps the copy', (
    tester,
  ) async {
    String? id;
    final (book, _) = await show(
      tester,
      before: (b) async => id = await kyoto(b),
    );
    await shareKyoto(tester, id!);
    server.groups.clear();
    await tapOn(tester, const Key('group-sync'));
    expect(find.byKey(const Key('group-gone')), findsOneWidget);
    await tapOn(tester, const Key('group-forget'));
    expect((await GroupBook.shared()).link(id!), isNull);
    expect(book.trip(id!), isNotNull);
  });

  testWidgets('offline: changes wait, counted, and go when it is back', (
    tester,
  ) async {
    String? id;
    final (book, _) = await show(
      tester,
      before: (b) async => id = await kyoto(b),
    );
    await shareKyoto(tester, id!);
    server.offline = true;
    await book.updateTrip(book.trip(id!)!.copyWith(place: () => 'Gion'));
    await tester.pumpAndSettle();
    await tapOn(tester, const Key('group-sync'));
    await reach(tester, find.byKey(const Key('group-trouble')));
    await reach(tester, find.text('1 change waiting to be sent'));
    server.offline = false;
    await tapOn(tester, const Key('group-sync'));
    await reach(tester, find.textContaining('Up to date'));
    expect(find.byKey(const Key('group-trouble')), findsNothing);
  });

  testWidgets('Lina opens the sharing page and says how it stands', (
    tester,
  ) async {
    String? id;
    final (_, actions) = await show(
      tester,
      before: (b) async => id = await kyoto(b),
    );
    final o = await actions.invoke(
      'trip.share',
      const {},
      origin: ActionOrigin.model,
    );
    await tester.pumpAndSettle();
    expect((o as ActionDone).facts['shared'], isFalse);
    expect(o.facts['sharingAvailable'], isTrue);
    expect(find.byType(SharedTripScreen), findsOneWidget);
    await enter(tester, const Key('group-name'), 'Nusrat');
    await tapOn(tester, const Key('group-share'));
    final invite = (await GroupBook.shared()).link(id!)!.invite!;
    await server.call('join', {'invite': invite, 'name': 'Rita'});
    await tapOn(tester, const Key('group-sync'));
    final r = await actions.perform('trip.share', {'tripId': id});
    expect(r.facts['sharedWith'], ['Rita']);
    expect(r.facts['changesWaitingToSend'], 0);
    expect(
      (await actions.perform('trip.share', {'tripId': 'nope'})).facts['found'],
      isFalse,
    );
  });

  testWidgets('export lists shared trips without the secret; delete '
      'everything stops sharing first', (tester) async {
    String? id;
    final (book, actions) = await show(
      tester,
      before: (b) async => id = await kyoto(b),
    );
    await shareKyoto(tester, id!);
    final groups = await GroupBook.shared();
    final secret = groups.link(id!)!.secret;
    final export = buildExport(
      trips: book,
      medication: await currentMedication(),
      groups: groups,
      now: DateTime.utc(2027, 1, 2),
      appVersion: 'test',
    );
    final text = jsonEncode(jsonDecode(export.json));
    expect(text, contains('"myName":"Nusrat"'));
    expect(text, isNot(contains(secret)));
    Navigator.of(tester.element(find.byType(SharedTripScreen))).pop();
    await tester.pumpAndSettle();
    await actions.perform('privacy.deleteAll', const {});
    await tester.pumpAndSettle();
    expect(groups.links, isEmpty);
    expect(server.groups, isEmpty);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getKeys().where((k) => k.startsWith('group.')), isEmpty);
  });

  testWidgets('large text on a small phone: the page fits, nothing cut off', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    String? id;
    await show(tester, before: (b) async => id = await kyoto(b));
    phoneSurface(tester, width: 320, height: 640);
    await tester.pumpAndSettle();
    await shareKyoto(tester, id!);
    await scrollAndTap(tester, const Key('group-leave'));
    expect(tester.takeException(), isNull);
  });
}
