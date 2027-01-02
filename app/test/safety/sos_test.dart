/// WSF-01: the discreet SOS.  A trigger counts down silently (cancel: nothing
/// sent), then shares with the confirmed contact for the chosen time; offline
/// it queues; without a contact or the server switch it offers the message;
/// the fake call and the emergency numbers are one tap away; nothing dials.
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quick_actions/quick_actions.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/conversation/worker_client.dart';
import 'package:travelbuddy/core/data_export.dart';
import 'package:travelbuddy/location/here.dart';
import 'package:travelbuddy/safety/checkin.dart';
import 'package:travelbuddy/safety/checkin_screen.dart';
import 'package:travelbuddy/safety/sos.dart';
import 'package:travelbuddy/safety/sos_screen.dart';
import 'package:travelbuddy/safety/sos_shortcut.dart';

import '../helpers.dart';
import 'fake_sos.dart';
import '../screens/lost_screen_test.dart' show reach;

final _t0 = sosTestNow;

class _Here implements Locator {
  @override
  Future<Here> locate(Locale locale) async => Here(
    latitude: 35.689487,
    longitude: 139.691706,
    accuracyMeters: 14,
    at: _t0,
  );

  @override
  Future<void> openSettings(HereProblem problem) async {}
}

class _Shortcut implements SosShortcut {
  String? title;
  void Function()? open;
  @override
  Future<void> install(String title, void Function() onOpen) async {
    this.title = title;
    open = onOpen;
  }
}

const _rita = CheckInContact(
  name: 'Rita',
  email: 'rita@example.com',
  travelerName: 'Nusrat',
);

void main() {
  late FakeSosServer server;
  final originalLocator = locator;
  final originalSharer = sosSharer;
  final shared = <String>[];

  setUp(useDiskRegistry);
  setUp(() async {
    await freshSettings();
    CheckInBook.resetShared();
    SosBook.resetShared();
    server = FakeSosServer();
    sosService = server;
    checkInOpen = true;
    checkInZone = () async => 'Asia/Tokyo';
    locator = _Here();
    shared.clear();
    sosSharer = (text) async => shared.add(text);
  });
  tearDown(() {
    sosService = null;
    checkInOpen = false;
    locator = originalLocator;
    sosSharer = originalSharer;
    sosShortcut = null;
    CheckInBook.resetShared();
    SosBook.resetShared();
  });

  Future<void> withContact() async =>
      (await CheckInBook.shared()).keepContact(_rita);

  Future<void> open(WidgetTester t, {bool trial = false}) async {
    phoneSurface(t);
    // A fresh page each time (the same widget in the same place keeps its
    // state).
    await t.pumpWidget(localized(const SizedBox()));
    await t.pumpWidget(localized(SosScreen(trial: trial, now: () => _t0)));
    await t.pump();
    await t.runAsync(() => Future<void>.delayed(Duration.zero));
    await t.pump();
  }

  String headline(WidgetTester t) =>
      (t.widget(find.byKey(const Key('sos-headline'))) as Text).data!;

  testWidgets('a trigger counts down, then shares with the contact for the '
      'chosen time with where I am; Stop ends it and sends nothing more', (
    tester,
  ) async {
    await withContact();
    await (await SosBook.shared()).setMinutes(60);
    await open(tester);
    expect(headline(tester), 'Sharing your location with Rita in 5 s');
    expect(server.started, isEmpty, reason: 'nothing before the countdown');
    await tester.pump(const Duration(seconds: 1));
    expect(headline(tester), 'Sharing your location with Rita in 4 s');
    await tester.pump(const Duration(seconds: 4));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
    expect(server.started.single.email, 'rita@example.com');
    expect(server.started.single.minutes, 60);
    expect(server.started.single.at!.lat, closeTo(35.6895, 0.001));
    expect(find.byKey(const Key('sos-status-sharing')), findsOneWidget);
    expect(
      headline(tester),
      startsWith('Sharing your location with Rita until'),
    );
    expect(
      find.textContaining('Rita was e-mailed a link to it at'),
      findsOneWidget,
    );
    final book = await SosBook.shared();
    expect(book.active, isNotNull);

    await tester.tap(find.byKey(const Key('sos-stop')));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
    expect(server.ended, ['A' * 22]);
    expect(book.active, isNull);
    expect(headline(tester), 'Sharing stopped. Nothing more is sent.');
    expect(tester.takeException(), isNull);
  });

  testWidgets('a false trigger cancelled in time: nothing is sent, silently', (
    tester,
  ) async {
    await withContact();
    await open(tester);
    await tester.pump(const Duration(seconds: 2));
    await tester.tap(find.byKey(const Key('sos-cancel')));
    await tester.pump(const Duration(seconds: 10));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump();
    expect(server.started, isEmpty);
    expect(headline(tester), 'Cancelled. Nothing was sent.');
  });

  testWidgets('offline: the trigger is queued, and the keeper shares it as '
      'soon as the server answers; an old queued trigger is dropped', (
    tester,
  ) async {
    await withContact();
    server.failNext = CheckInTrouble.offline;
    await open(tester);
    await tester.pump(const Duration(seconds: 5));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('sos-status-queued')), findsOneWidget);
    expect(find.byKey(const Key('sos-message')), findsOneWidget);
    final book = await SosBook.shared();
    final queuedAt = book.queuedAt;
    expect(queuedAt, isNotNull);

    final keeper = SosKeeper(
      book: book,
      service: server,
      contact: () async => _rita,
      locate: () async => null,
      zone: () async => 'Asia/Tokyo',
      now: () => queuedAt!.add(const Duration(minutes: 2)),
    );
    await tester.runAsync(keeper.tick);
    expect(server.started, hasLength(1));
    expect(book.queuedAt, isNull);
    expect(book.active, isNotNull);

    // Running: each tick sends where the phone is; after its time it ends.
    await tester.runAsync(keeper.tick);
    expect(server.pinged, hasLength(1));
    final late = SosKeeper(
      book: book,
      service: server,
      contact: () async => _rita,
      locate: () async => null,
      zone: () async => 'UTC',
      now: () => _t0.add(const Duration(hours: 2)),
    );
    await tester.runAsync(late.tick);
    expect(book.active, isNull);

    await book.queue(_t0);
    await tester.runAsync(late.tick);
    expect(book.queuedAt, isNull, reason: 'queued longer ago than its time');
    expect(server.started, hasLength(1));
  });

  testWidgets('no contact: nothing to share with, so it offers the message '
      'with a maps link; the contact not yet confirmed is said by name', (
    tester,
  ) async {
    await open(tester);
    expect(find.byKey(const Key('sos-status-unavailable')), findsOneWidget);
    expect(
      headline(tester),
      'No safety contact is set up, so your location cannot be shared by '
      'e-mail.',
    );
    await tester.tap(find.byKey(const Key('sos-message')));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump();
    expect(shared.single, startsWith('I need help. This is where I am: '));
    expect(shared.single, contains('query=35.68949,139.69171'));
    expect(shared.single, contains('accurate to about 14 m'));
    expect(find.byKey(const Key('sos-set-up')), findsOneWidget);

    await withContact();
    server.failNext = CheckInTrouble.notConfirmed;
    await open(tester);
    await tester.pump(const Duration(seconds: 5));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
    expect(
      headline(tester),
      'Rita has not confirmed their e-mail address yet, so nothing can be '
      'sent to them.',
    );
  });

  testWidgets('sharing switched off on the server: says so, offers the '
      'message, sends nothing', (tester) async {
    await withContact();
    checkInOpen = false;
    await open(tester);
    expect(headline(tester), 'Sharing by e-mail is not switched on yet.');
    expect(find.byKey(const Key('sos-message')), findsOneWidget);
    // The phone's speech engine is asked to stop when the page opens.
    await tester.pump(const Duration(seconds: 10));
    expect(server.started, isEmpty);
  });

  testWidgets('the e-mail could not be sent: it says so and offers the '
      'message as well', (tester) async {
    await withContact();
    server.emailFails = true;
    await open(tester);
    await tester.pump(const Duration(seconds: 5));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('The e-mail to Rita could not be sent'),
      findsOneWidget,
    );
    expect(find.byKey(const Key('sos-message')), findsOneWidget);
  });

  testWidgets('a rehearsal sends nothing; the fake call rings with the chosen '
      'name, answers with a running clock and ends', (tester) async {
    await withContact();
    await (await SosBook.shared()).setCaller('Mum');
    await open(tester, trial: true);
    expect(
      headline(tester),
      'A rehearsal: nothing is sent to anyone. This is what Quick help looks '
      'like.',
    );
    await tester.pump(const Duration(seconds: 10));
    expect(server.started, isEmpty);

    await tester.tap(find.byKey(const Key('sos-fake-call')));
    await tester.pumpAndSettle();
    expect(find.text('Mum'), findsOneWidget);
    expect(find.text('Incoming call'), findsOneWidget);
    await tester.tap(find.byKey(const Key('fake-accept')));
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('0:03'), findsOneWidget);
    await tester.tap(find.byKey(const Key('fake-end')));
    await tester.pumpAndSettle();
    expect(find.byType(FakeCallScreen), findsNothing);
    expect(find.byType(SosScreen), findsOneWidget);
    expect(find.byKey(const Key('sos-never-dials')), findsOneWidget);
  });

  testWidgets('setup: how to open it, who is told, share time and caller '
      'kept; no contact leads to adding one', (tester) async {
    phoneSurface(tester);
    await tester.pumpWidget(localized(const SosSetupScreen()));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('sos-how-icon')), findsOneWidget);
    expect(find.byKey(const Key('sos-how-help')), findsOneWidget);
    await reach(tester, const Key('sos-contact-none'));
    expect(find.byKey(const Key('sos-contact-none')), findsOneWidget);
    await reach(tester, const Key('sos-minutes-15'));
    await tester.tap(find.byKey(const Key('sos-minutes-15')));
    await tester.pumpAndSettle();
    await reach(tester, const Key('sos-caller'));
    await tester.enterText(find.byKey(const Key('sos-caller')), 'Maa');
    await tester.pumpAndSettle();
    SosBook.resetShared();
    final again = await SosBook.shared();
    expect(again.minutes, 15);
    expect(again.caller, 'Maa');

    await reach(tester, const Key('sos-try-call'));
    await tester.tap(find.byKey(const Key('sos-try-call')));
    await tester.pumpAndSettle();
    expect(find.text('Maa'), findsOneWidget);
    await tester.tap(find.byKey(const Key('fake-decline')));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.byKey(const Key('sos-contact-add')),
      -300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('sos-contact-add')));
    await tester.pumpAndSettle();
    expect(find.byType(CheckInScreen), findsOneWidget);
  });

  testWidgets('the triggers: the icon shortcut is titled Quick help and opens '
      'it; a long press on Help opens it; Help lists the setup', (
    tester,
  ) async {
    final shortcut = _Shortcut();
    sosShortcut = shortcut;
    checkInOpen = false;
    phoneSurface(tester);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: await freshSettings({'welcome.seen': true}),
        book: await currentBook(),
        medication: await currentMedication(),
      ),
    );
    await tester.pumpAndSettle();
    expect(shortcut.title, 'Quick help');
    shortcut.open!();
    await tester.pumpAndSettle();
    expect(find.byType(SosScreen), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.longPress(find.byKey(const Key('tab-help')));
    await tester.pumpAndSettle();
    expect(find.byType(SosScreen), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('tab-help')));
    await tester.pumpAndSettle();
    await scrollAndTap(tester, const Key('help-sos'));
    await tester.pumpAndSettle();
    expect(find.byType(SosSetupScreen), findsOneWidget);
  });

  test('Delete everything ends a running share first; the export has the '
      'settings, never the keys', () async {
    final book = await SosBook.shared();
    await book.setCaller('Mum');
    await book.keep(
      ActiveSos(
        id: 'B' * 22,
        secret: 'T' * 43,
        endsAt: _t0.add(const Duration(minutes: 30)),
        contactName: 'Rita',
        sentAt: _t0,
      ),
    );
    final export = buildExport(
      trips: await currentBook(),
      medication: await currentMedication(),
      sos: book,
      now: _t0,
      appVersion: 'test',
    );
    expect(export.json, contains('"fakeCaller": "Mum"'));
    expect(export.json, contains('"contact": "Rita"'));
    expect(export.json, isNot(contains('T' * 43)));
    expect(export.json, isNot(contains('B' * 22)));

    await book.eraseAll(service: server);
    expect(server.ended, ['B' * 22]);
    expect(book.active, isNull);
    expect(book.caller, '');
    expect(book.minutes, 30);
  });

  group('the server client', () {
    late List<(Uri, Map<String, Object?>)> sent;
    late (int, String) Function(Uri) answer;
    ServerSos client() {
      sent = [];
      return ServerSos(
        WorkerClient(
          Uri.parse('https://travelbuddy.test'),
          send: (method, uri, headers, body) async {
            if (uri.path == '/v1/install') return (200, '{"token":"inst"}');
            sent.add((uri, (jsonDecode(body!) as Map).cast<String, Object?>()));
            return answer(uri);
          },
        ),
      );
    }

    final running = ActiveSos(
      id: 'C' * 22,
      secret: 'U' * 43,
      endsAt: _t0.add(const Duration(minutes: 30)),
      contactName: 'Rita',
    );

    test(
      'starts with a rounded position, pings and ends with its keys',
      () async {
        final c = client();
        answer = (uri) => switch (uri.path) {
          '/v1/sos/start' => (
            200,
            '{"id":"${'C' * 22}","secret":"${'U' * 43}",'
                '"endsAt":"2027-01-02T13:30:00.000Z","sentAt":"2027-01-02T13:00:01.000Z"}',
          ),
          _ => (200, '{"ok":true}'),
        };
        final s = await c.start(
          contact: _rita,
          minutes: 30,
          zone: 'Asia/Tokyo',
          location: (
            lat: 35.6894871,
            lng: 139.6917063,
            accuracy: 14.2,
            at: _t0,
          ),
        );
        expect(sent.single.$1.path, '/v1/sos/start');
        expect(sent.single.$2, {
          'email': 'rita@example.com',
          'contactName': 'Rita',
          'travelerName': 'Nusrat',
          'minutes': 30,
          'zone': 'Asia/Tokyo',
          'location': {
            'lat': 35.68949,
            'lng': 139.69171,
            'accuracy': 14.2,
            'at': '2027-01-02T13:00:00.000Z',
          },
        });
        expect(s.id, 'C' * 22);
        expect(s.endsAt, DateTime.utc(2027, 1, 2, 13, 30));
        expect(s.sentAt, DateTime.utc(2027, 1, 2, 13, 0, 1));
        expect(s.contactName, 'Rita');

        await c.ping(running);
        expect(sent.last.$1.path, '/v1/sos/ping');
        expect(sent.last.$2, {'id': 'C' * 22, 'secret': 'U' * 43});
        await c.end(running);
        expect(sent.last.$1.path, '/v1/sos/end');
        expect(sent.last.$2, {'id': 'C' * 22, 'secret': 'U' * 43});
      },
    );

    test('refusals become what the page says', () async {
      final c = client();
      for (final (status, error, trouble) in [
        (409, 'contact-not-confirmed', CheckInTrouble.notConfirmed),
        (503, 'checkin-off', CheckInTrouble.off),
        (404, 'checkin-gone', CheckInTrouble.gone),
        (429, 'install-cap', CheckInTrouble.limit),
      ]) {
        answer = (_) => (status, '{"error":"$error"}');
        await expectLater(
          c.start(contact: _rita, minutes: 15, zone: 'UTC'),
          throwsA(
            isA<CheckInRefused>().having((e) => e.trouble, 'trouble', trouble),
          ),
        );
      }
      // An answer without its keys is never taken as sharing.
      answer = (_) => (200, '{"ok":true}');
      await expectLater(
        c.start(contact: _rita, minutes: 15, zone: 'UTC'),
        throwsA(
          isA<CheckInRefused>().having(
            (e) => e.trouble,
            'trouble',
            CheckInTrouble.busy,
          ),
        ),
      );
    });
  });

  test('a running share and the settings survive the app being closed; '
      'a damaged copy is ignored', () async {
    final book = await SosBook.shared();
    await book.setMinutes(15);
    await book.keep(
      ActiveSos(
        id: 'D' * 22,
        secret: 'V' * 43,
        endsAt: _t0.add(const Duration(minutes: 15)),
        contactName: 'Rita',
        sentAt: _t0,
      ),
    );
    SosBook.resetShared();
    final again = await SosBook.shared();
    expect(again.minutes, 15);
    expect(again.active!.id, 'D' * 22);
    expect(again.active!.sentAt, _t0);
    expect(again.active!.endedBy(_t0), isFalse);
    expect(again.active!.endedBy(_t0.add(const Duration(minutes: 16))), isTrue);

    expect(ActiveSos.fromJson({'id': 'x'}), isNull);
    expect(ActiveSos.fromJson('nonsense'), isNull);
  });

  testWidgets('the keeper: runs every 30 s and on return to the app; a share '
      'the server ended is cleared; a refused queued trigger is dropped, an '
      'offline one kept', (tester) async {
    final book = await SosBook.shared();
    var now = _t0;
    final keeper = SosKeeper(
      book: book,
      service: server,
      contact: () async => _rita,
      locate: () async => null,
      zone: () async => 'UTC',
      now: () => now,
    );
    await book.keep(
      ActiveSos(
        id: 'E' * 22,
        secret: 'W' * 43,
        endsAt: _t0.add(const Duration(minutes: 30)),
        contactName: 'Rita',
      ),
    );
    keeper.attach();
    await tester.pump();
    expect(server.pinged, hasLength(1), reason: 'at once');
    await tester.pump(const Duration(seconds: 30));
    expect(server.pinged, hasLength(2), reason: 'every 30 s');
    keeper.didChangeAppLifecycleState(AppLifecycleState.resumed);
    await tester.pump();
    expect(server.pinged, hasLength(3), reason: 'back in the app');

    server.failNext = CheckInTrouble.gone;
    await tester.runAsync(keeper.tick);
    expect(book.active, isNull);
    keeper.detach();
    await tester.pump(const Duration(minutes: 2));
    expect(server.pinged, hasLength(3), reason: 'stopped');

    await book.queue(now);
    server.failNext = CheckInTrouble.offline;
    await tester.runAsync(keeper.tick);
    expect(book.queuedAt, isNotNull, reason: 'offline: still waiting');
    server.failNext = CheckInTrouble.notConfirmed;
    await tester.runAsync(keeper.tick);
    expect(book.queuedAt, isNull, reason: 'refused: not retried forever');
    expect(server.started, isEmpty);
  });

  test('the app icon shortcut: titled in the app language, opens Quick help '
      'when used, and a phone without shortcuts is no error', () async {
    final actions = _Actions();
    var opened = 0;
    final shortcut = PhoneSosShortcut(actions: actions);
    await shortcut.install('Quick help', () => opened++);
    expect(actions.items.single.localizedTitle, 'Quick help');
    expect(actions.items.single.type, PhoneSosShortcut.type);
    actions.handler!('something.else');
    expect(opened, 0);
    actions.handler!(PhoneSosShortcut.type);
    expect(opened, 1);
    await shortcut.install('Ayuda rápida', () => opened += 10);
    expect(actions.initialized, 1, reason: 'set up once');
    expect(actions.items.single.localizedTitle, 'Ayuda rápida');
    actions.handler!(PhoneSosShortcut.type);
    expect(opened, 11);

    await PhoneSosShortcut(actions: _Actions()..fails = true)
        .install('Quick help', () {});
  });
}

class _Actions implements QuickActions {
  int initialized = 0;
  QuickActionHandler? handler;
  List<ShortcutItem> items = [];
  bool fails = false;

  @override
  Future<void> initialize(QuickActionHandler handler) async {
    if (fails) throw StateError('no shortcuts on this phone');
    initialized++;
    this.handler = handler;
  }

  @override
  Future<void> setShortcutItems(List<ShortcutItem> items) async =>
      this.items = items;

  @override
  Future<void> clearShortcutItems() async => items = [];
}
