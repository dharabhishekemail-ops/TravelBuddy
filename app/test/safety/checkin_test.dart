/// SOL-01: the check-in timer.  The traveler names a contact, who confirms
/// their address once; sets a time; and if it passes unanswered the server
/// e-mails the contact once.  The page says which channels exist and whether
/// each was sent; SMS and the contact's app are "not available yet".
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/conversation/worker_client.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/core/data_export.dart';
import 'package:travelbuddy/location/here.dart';
import 'package:travelbuddy/notifications/reminder_platform.dart';
import 'package:travelbuddy/safety/checkin.dart';
import 'package:travelbuddy/safety/checkin_screen.dart';

import '../helpers.dart';
import 'fake_checkin.dart';
import '../screens/lost_screen_test.dart' show reach;

final _now = checkInTestNow;

class FakeLocator implements Locator {
  FakeLocator({this.fail = false});
  final bool fail;
  @override
  Future<Here> locate(Locale locale) async {
    if (fail) throw const HereUnavailable(HereProblem.denied);
    return Here(
      latitude: 23.780812,
      longitude: 90.279237,
      accuracyMeters: 18,
      at: _now,
    );
  }

  @override
  Future<void> openSettings(HereProblem problem) async {}
}

String _clock(DateTime t) => const DefaultMaterialLocalizations()
    .formatTimeOfDay(TimeOfDay.fromDateTime(t.toLocal()));

Future<void> _fill(WidgetTester t) async {
  for (final (key, text) in [
    ('checkin-traveler', 'Nusrat'),
    ('checkin-contact-name', 'Rita'),
    ('checkin-contact-email', 'Rita@Example.com '),
  ]) {
    await reach(t, Key(key));
    await t.enterText(find.byKey(Key(key)), text);
  }
  await t.pump();
}

Future<bool> _startEnabled(WidgetTester t) async {
  await _top(t);
  await reach(t, const Key('checkin-start'));
  return t
          .widget<ButtonStyleButton>(find.byKey(const Key('checkin-start')))
          .onPressed !=
      null;
}

/// Back to the top of the page (reach only scrolls down).
Future<void> _top(WidgetTester t) async {
  // Not a drag: one that starts on a text field selects text instead.
  t
      .state<ScrollableState>(
        find
            .descendant(
              of: find.byType(ListView),
              matching: find.byType(Scrollable),
            )
            .first,
      )
      .position
      .jumpTo(0);
  await t.pumpAndSettle();
}

Future<void> _tap(WidgetTester t, Key key) async {
  await _top(t);
  await reach(t, key);
  await t.tap(find.byKey(key));
  await t.pumpAndSettle();
}

void main() {
  late FakeCheckIn server;
  late FakeReminderPlatform phone;
  final originalLocator = locator;

  setUp(useDiskRegistry);
  setUp(() async {
    await freshSettings();
    CheckInBook.resetShared();
    checkInZone = () async => 'Asia/Dhaka';
    server = FakeCheckIn();
    phone = FakeReminderPlatform();
    checkInService = server;
    checkInOpen = true;
    checkInReminderPlatform = phone;
  });
  tearDown(() {
    checkInService = null;
    checkInOpen = false;
    locator = originalLocator;
    CheckInBook.resetShared();
  });

  Future<void> open(
    WidgetTester t, {
    Locale locale = const Locale('en'),
  }) async {
    await t.pumpWidget(
      localized(locale: locale, CheckInScreen(now: () => _now)),
    );
    await t.pumpAndSettle();
  }

  testWidgets('from Help, switched off: says so, every channel not available', (
    tester,
  ) async {
    checkInService = null;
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
    await tester.tap(find.byKey(const Key('tab-help')));
    await tester.pumpAndSettle();
    await scrollAndTap(tester, const Key('help-checkin'));
    await tester.pumpAndSettle();
    expect(find.byType(CheckInScreen), findsOneWidget);
    expect(find.byKey(const Key('checkin-off')), findsOneWidget);
    expect(find.byKey(const Key('checkin-start')), findsNothing);
    await reach(tester, const Key('checkin-channels'));
    for (final k in ['email', 'sms', 'app']) {
      expect(
        (tester.widget(find.byKey(Key('checkin-channel-$k'))) as Text).data,
        'Not available yet',
      );
    }
  });

  testWidgets('the whole workflow: confirm, set, remind, extend, I am safe', (
    tester,
  ) async {
    phoneSurface(tester);
    await open(tester);
    expect(find.byKey(const Key('checkin-off')), findsNothing);
    // SMS and the contact's app are never claimed.
    await reach(tester, const Key('checkin-channels'));
    expect(
      (tester.widget(
        find.byKey(const Key('checkin-channel-sms')),
      ) as Text).data,
      'Not available yet',
    );
    await _top(tester);

    await _fill(tester);
    await tester.tap(find.byKey(const Key('checkin-ask')));
    await tester.pumpAndSettle();
    expect(server.asked.single.email, 'rita@example.com');
    expect(server.asked.single.travelerName, 'Nusrat');
    expect(find.textContaining('We e-mailed Rita a link'), findsOneWidget);

    // Not confirmed yet: Start stays off even with a time.
    await _tap(tester, const Key('checkin-when-60'));
    expect(await _startEnabled(tester), isFalse);
    server.state = ContactState.confirmed;
    await _tap(tester, const Key('checkin-recheck'));
    await _top(tester);
    expect(find.byKey(const Key('checkin-confirmed')), findsOneWidget);

    final due = _now.add(const Duration(hours: 1));
    await reach(tester, const Key('checkin-due-text'));
    expect(find.text('Check in by ${_clock(due)}'), findsOneWidget);
    await _tap(tester, const Key('checkin-grace-30'));
    await reach(tester, const Key('checkin-grace-text'));
    expect(
      find.textContaining('30 minutes after that time, Rita gets one e-mail'),
      findsOneWidget,
    );
    await reach(tester, const Key('checkin-plan'));
    await tester.enterText(
      find.byKey(const Key('checkin-plan')),
      'Dinner in Gulshan, taxi back',
    );
    await _tap(tester, const Key('checkin-start'));

    expect(server.started!['dueAt'], due);
    expect(server.started!['grace'], 30);
    expect(server.started!['plan'], 'Dinner in Gulshan, taxi back');
    expect(server.started!['share'], isFalse);
    expect(server.startLocation, isNull);

    // Running: the time, what happens, and the reminders on this phone.
    await _top(tester);
    expect(find.byKey(const Key('checkin-running')), findsOneWidget);
    expect(
      (tester.widget(find.byKey(const Key('checkin-due'))) as dynamic).text,
      _clock(due),
    );
    expect(find.text('1 h 0 min left'), findsOneWidget);
    final alertAt = due.add(const Duration(minutes: 30));
    expect(
      find.text(
        'If you have not checked in, Rita is e-mailed at ${_clock(alertAt)}.',
      ),
      findsOneWidget,
    );
    expect(phone.asked, isTrue);
    expect(phone.checkIns.map((r) => r.key), ['soon', 'due']);
    expect(
      phone.checkIns.first.atUtc,
      due.subtract(const Duration(minutes: 10)),
    );
    expect(phone.checkIns.last.body, contains('Rita is e-mailed at'));
    expect(phone.checkInChannel, 'Check-in reminders');
    await reach(tester, const Key('checkin-reminders'));
    expect(
      (tester.widget(
        find.byKey(const Key('checkin-channel-email')),
      ) as Text).data,
      'Ready',
    );
    // Kept on the phone across a restart.
    final reloaded = await CheckInBook.load();
    expect(reloaded.active?.dueAt, due);
    expect(reloaded.contact?.name, 'Rita');

    // Extend: 30 minutes later on the server and in the reminders.
    await _top(tester);
    await tester.tap(find.byKey(const Key('checkin-extend')));
    await tester.pumpAndSettle();
    expect(server.extended.single, due.add(const Duration(minutes: 30)));
    expect(find.text('1 h 30 min left'), findsOneWidget);
    expect(phone.checkIns.last.atUtc, due.add(const Duration(minutes: 30)));

    // I'm safe: ended on the server, nothing sent, reminders cancelled.
    await _top(tester);
    await tester.tap(find.byKey(const Key('checkin-safe')));
    await tester.pumpAndSettle();
    expect(server.ended, 1);
    expect(find.text('Check-in ended. Nothing was sent.'), findsOneWidget);
    expect(phone.checkIns, isEmpty);
    expect((await CheckInBook.load()).active, isNull);
    // Back to the form, at its top, with the contact kept.
    expect(find.byKey(const Key('checkin-intro')), findsOneWidget);
    expect(
      tester
          .widget<TextField>(find.byKey(const Key('checkin-contact-name')))
          .controller!
          .text,
      'Rita',
    );
  });

  testWidgets(
    'a missed check-in: the contact was e-mailed, said with the time',
    (tester) async {
      phoneSurface(tester);
      final book = await CheckInBook.shared();
      final due = _now.subtract(const Duration(minutes: 30));
      await book.keep(
        ActiveCheckIn(
          id: 'AAAAAAAAAAAAAAAAAAAAAA',
          secret: 'S' * 43,
          dueAt: due,
          graceMinutes: 15,
          contact: const CheckInContact(
            name: 'Rita',
            email: 'rita@example.com',
            travelerName: 'Nusrat',
          ),
          startedAt: _now.subtract(const Duration(hours: 2)),
        ),
      );
      server
        ..due = due
        ..alerted = true
        ..sentAt = due.add(const Duration(minutes: 15));
      await open(tester);
      expect(server.statusCalls, 1);
      expect(
        find.text(
          'You missed the check-in. Rita was e-mailed at '
          '${_clock(due.add(const Duration(minutes: 15)))}.',
        ),
        findsOneWidget,
      );
      expect(find.byKey(const Key('checkin-extend')), findsNothing);
      await reach(tester, const Key('checkin-channels'));
      expect(
        (tester.widget(
          find.byKey(const Key('checkin-channel-email')),
        ) as Text).data,
        'Sent at ${_clock(due.add(const Duration(minutes: 15)))}',
      );
      await _tap(tester, const Key('checkin-safe'));
      expect(
        find.text('Check-in ended. Tell Rita you are safe.'),
        findsOneWidget,
      );
    },
  );

  testWidgets('missed, but the e-mail failed: never shown as sent', (
    tester,
  ) async {
    phoneSurface(tester);
    final book = await CheckInBook.shared();
    await book.keep(
      ActiveCheckIn(
        id: 'AAAAAAAAAAAAAAAAAAAAAA',
        secret: 'S' * 43,
        dueAt: _now.subtract(const Duration(minutes: 20)),
        graceMinutes: 10,
        contact: const CheckInContact(
          name: 'Rita',
          email: 'rita@example.com',
          travelerName: 'Nusrat',
        ),
        startedAt: _now.subtract(const Duration(hours: 1)),
      ),
    );
    server.alerted = true;
    await open(tester);
    expect(find.byKey(const Key('checkin-missed-failed')), findsOneWidget);
    expect(find.textContaining('emergency number'), findsOneWidget);
    await reach(tester, const Key('checkin-channels'));
    expect(
      (tester.widget(
        find.byKey(const Key('checkin-channel-email')),
      ) as Text).data,
      'Could not be sent',
    );
  });

  testWidgets('past the time, before the alert: says when the e-mail goes', (
    tester,
  ) async {
    phoneSurface(tester);
    final book = await CheckInBook.shared();
    final due = _now.subtract(const Duration(minutes: 5));
    await book.keep(
      ActiveCheckIn(
        id: 'AAAAAAAAAAAAAAAAAAAAAA',
        secret: 'S' * 43,
        dueAt: due,
        graceMinutes: 15,
        contact: const CheckInContact(
          name: 'Rita',
          email: 'rita@example.com',
          travelerName: 'Nusrat',
        ),
        startedAt: _now.subtract(const Duration(hours: 1)),
      ),
    );
    server.due = due;
    await open(tester);
    expect(
      find.text(
        'Your check-in time has passed. Check in now, or Rita is e-mailed '
        'at ${_clock(due.add(const Duration(minutes: 15)))}.',
      ),
      findsOneWidget,
    );
    // Extending from an overdue time starts from now.
    await _tap(tester, const Key('checkin-extend'));
    expect(server.extended.single, _now.add(const Duration(minutes: 30)));
  });

  testWidgets('a contact who stopped e-mails cannot be named', (tester) async {
    phoneSurface(tester);
    server.state = ContactState.stopped;
    await open(tester);
    await _fill(tester);
    await _tap(tester, const Key('checkin-ask'));
    expect(find.byKey(const Key('checkin-stopped')), findsOneWidget);
    await _tap(tester, const Key('checkin-when-30'));
    expect(await _startEnabled(tester), isFalse);
  });

  testWidgets('names and address are checked on the phone first', (
    tester,
  ) async {
    phoneSurface(tester);
    await open(tester);
    await tester.enterText(find.byKey(const Key('checkin-traveler')), 'N1');
    await tester.enterText(find.byKey(const Key('checkin-contact-name')), 'R');
    await tester.enterText(
      find.byKey(const Key('checkin-contact-email')),
      'not-an-address',
    );
    await _tap(tester, const Key('checkin-ask'));
    expect(server.asked, isEmpty);
    expect(find.text('Use letters only.'), findsOneWidget);
    expect(find.text('Enter an e-mail address.'), findsOneWidget);
  });

  testWidgets('sharing where I am: the position goes with it; none is said', (
    tester,
  ) async {
    phoneSurface(tester);
    server.state = ContactState.confirmed;
    locator = FakeLocator();
    await open(tester);
    await _fill(tester);
    await _tap(tester, const Key('checkin-ask'));
    await _tap(tester, const Key('checkin-when-120'));
    await _tap(tester, const Key('checkin-share'));
    await _tap(tester, const Key('checkin-start'));
    expect(server.started!['share'], isTrue);
    expect(server.startLocation!.lat, 23.780812);
    expect(server.startLocation!.accuracy, 18);
    expect(find.byKey(const Key('checkin-no-location')), findsNothing);
  });

  testWidgets('sharing chosen but no position: it starts and says so', (
    tester,
  ) async {
    phoneSurface(tester);
    server.state = ContactState.confirmed;
    locator = FakeLocator(fail: true);
    await open(tester);
    await _fill(tester);
    await _tap(tester, const Key('checkin-ask'));
    await _tap(tester, const Key('checkin-when-30'));
    await _tap(tester, const Key('checkin-share'));
    await _tap(tester, const Key('checkin-start'));
    expect(server.started, isNotNull);
    expect(server.startLocation, isNull);
    await reach(tester, const Key('checkin-no-location'));
  });

  testWidgets(
    'notifications off: the check-in runs, the page says no reminder',
    (tester) async {
      phoneSurface(tester);
      phone.allowed = ReminderDelivery.off;
      server.state = ContactState.confirmed;
      await open(tester);
      await _fill(tester);
      await _tap(tester, const Key('checkin-ask'));
      await _tap(tester, const Key('checkin-when-30'));
      await _tap(tester, const Key('checkin-start'));
      await reach(tester, const Key('checkin-reminders-off'));
      expect(find.byKey(const Key('checkin-reminders')), findsNothing);
    },
  );

  testWidgets('a time picked from the clock becomes the check-in time', (
    tester,
  ) async {
    phoneSurface(tester);
    await open(tester);
    await _tap(tester, const Key('checkin-when-pick'));
    expect(find.byType(TimePickerDialog), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    final at = _now.add(const Duration(hours: 2));
    expect(find.text('Check in by ${_clock(at)}'), findsOneWidget);
  });

  for (final (trouble, text) in [
    (CheckInTrouble.offline, 'No connection. Nothing changed'),
    (CheckInTrouble.limit, "today's limit"),
    (CheckInTrouble.busy, 'The server is busy'),
    (CheckInTrouble.rejected, 'That did not work'),
    (CheckInTrouble.notConfirmed, 'Rita has not confirmed yet'),
    (CheckInTrouble.off, 'not switched on yet'),
  ]) {
    testWidgets('a refused start is said, nothing changes ($trouble)', (
      tester,
    ) async {
      phoneSurface(tester);
      server.state = ContactState.confirmed;
      await open(tester);
      await _fill(tester);
      await _tap(tester, const Key('checkin-ask'));
      await _tap(tester, const Key('checkin-when-30'));
      server.failNext = trouble;
      await _tap(tester, const Key('checkin-start'));
      await reach(tester, const Key('checkin-trouble'));
      expect(find.textContaining(text), findsOneWidget);
      expect((await CheckInBook.load()).active, isNull);
      expect(phone.checkIns, isEmpty);
    });
  }

  testWidgets('the server no longer has it: the phone forgets it', (
    tester,
  ) async {
    phoneSurface(tester);
    final book = await CheckInBook.shared();
    await book.keep(
      ActiveCheckIn(
        id: 'AAAAAAAAAAAAAAAAAAAAAA',
        secret: 'S' * 43,
        dueAt: _now.add(const Duration(hours: 1)),
        graceMinutes: 15,
        contact: const CheckInContact(
          name: 'Rita',
          email: 'rita@example.com',
          travelerName: 'Nusrat',
        ),
        startedAt: _now,
      ),
    );
    server.failNext = CheckInTrouble.gone;
    await open(tester);
    expect(find.byKey(const Key('checkin-running')), findsNothing);
    await reach(tester, const Key('checkin-start'));
    expect(book.active, isNull);
  });

  for (final loc in ['de', 'ar', 'bn', 'ru', 'th']) {
    testWidgets('fits 320 points at 200 % text, form and running ($loc)', (
      tester,
    ) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      phoneSurface(tester, width: 320);
      server.state = ContactState.confirmed;
      await open(tester, locale: Locale(loc));
      expect(tester.takeException(), isNull);
      await _fill(tester);
      await _tap(tester, const Key('checkin-ask'));
      await _tap(tester, const Key('checkin-when-240'));
      await reach(tester, const Key('checkin-start'));
      expect(tester.takeException(), isNull);
      await _tap(tester, const Key('checkin-start'));
      expect(find.byKey(const Key('checkin-running')), findsOneWidget);
      await reach(tester, const Key('checkin-channels'));
      expect(tester.takeException(), isNull);
    });
  }

  group('keeping in touch (the app open)', () {
    ActiveCheckIn running({bool share = false, bool missed = false}) =>
        ActiveCheckIn(
          id: 'AAAAAAAAAAAAAAAAAAAAAA',
          secret: 'S' * 43,
          dueAt: _now.add(const Duration(hours: 1)),
          graceMinutes: 15,
          contact: const CheckInContact(
            name: 'Rita',
            email: 'rita@example.com',
            travelerName: 'Nusrat',
          ),
          startedAt: _now,
          shareLocation: share,
          emailFailed: missed,
        );

    test('a ping carries the position only when sharing was chosen', () async {
      final book = await CheckInBook.shared();
      final keeper = CheckInKeeper(
        book: book,
        service: server,
        locate: () async => (lat: 1.0, lng: 2.0, accuracy: 9.0, at: _now),
        now: () => _now.add(const Duration(minutes: 20)),
      );
      await keeper.ping();
      expect(server.pings, isEmpty, reason: 'nothing running');
      await book.keep(running());
      await keeper.ping();
      expect(server.pings.single, isNull);
      await book.keep(running(share: true));
      await keeper.ping();
      expect(server.pings.last!.lat, 1.0);
      expect(book.active!.lastHeard, _now.add(const Duration(minutes: 20)));
    });

    test('a missed one is only read; a gone one is forgotten', () async {
      final book = await CheckInBook.shared();
      final keeper = CheckInKeeper(book: book, service: server);
      await book.keep(running(missed: true));
      await keeper.ping();
      expect(server.pings, isEmpty);
      expect(server.statusCalls, 1);
      server.failNext = CheckInTrouble.gone;
      await keeper.ping();
      expect(book.active, isNull);
    });

    test('offline: the phone keeps its copy', () async {
      final book = await CheckInBook.shared();
      final keeper = CheckInKeeper(book: book, service: server);
      await book.keep(running());
      server.failNext = CheckInTrouble.offline;
      await keeper.ping();
      expect(book.active, isNotNull);
    });
  });

  test('Lina opens the page and says only what is true', () async {
    final actions = buildAppActions(
      trips: await currentBook(),
      medication: await currentMedication(),
      settings: await freshSettings(),
    );
    CheckInBook.resetShared();
    checkInOpen = false;
    var done = await actions.invoke(
      'help.checkIn',
      const {},
      origin: ActionOrigin.model,
    ) as ActionDone;
    expect(done.facts['available'], isFalse);
    expect(done.facts['running'], isFalse);
    expect((done.facts['channels']! as Map)['sms'], 'not available yet');
    expect(done.record.result.show, const Presentation(AppScreen.checkIn));
    final spec = actions.specs.firstWhere((s) => s.name == 'help.checkIn');
    expect(spec.risk, ActionRisk.look);
    expect(spec.description, contains('You cannot set, extend or end'));

    checkInOpen = true;
    final book = await CheckInBook.shared();
    final due = _now.add(const Duration(hours: 1));
    await book.keep(
      ActiveCheckIn(
        id: 'AAAAAAAAAAAAAAAAAAAAAA',
        secret: 'S' * 43,
        dueAt: due,
        graceMinutes: 15,
        contact: const CheckInContact(
          name: 'Rita',
          email: 'rita@example.com',
          travelerName: 'Nusrat',
        ),
        startedAt: _now,
      ),
    );
    done = await actions.invoke(
      'help.checkIn',
      const {},
      origin: ActionOrigin.model,
    ) as ActionDone;
    expect(done.facts['running'], isTrue);
    expect(done.facts['checkInBy'], due.toIso8601String());
    expect(
      done.facts['contactEmailedAt'],
      due.add(const Duration(minutes: 15)).toIso8601String(),
    );
    expect(jsonEncode(done.facts), isNot(contains('rita@example.com')));
  });

  group('privacy (PRV-01, PRV-02)', () {
    Future<CheckInBook> withRunning() async {
      final book = await CheckInBook.shared();
      await book.keepContact(
        const CheckInContact(
          name: 'Rita',
          email: 'rita@example.com',
          travelerName: 'Nusrat',
        ),
      );
      await book.keep(
        ActiveCheckIn(
          id: 'AAAAAAAAAAAAAAAAAAAAAA',
          secret: 'S' * 43,
          dueAt: _now.add(const Duration(hours: 1)),
          graceMinutes: 15,
          contact: book.contact!,
          startedAt: _now,
          plan: 'Dinner',
        ),
      );
      return book;
    }

    test(
      'delete everything ends a running check-in first, then forgets',
      () async {
        final book = await withRunning();
        final actions = buildAppActions(
          trips: await currentBook(),
          medication: await currentMedication(),
          settings: await currentSettings(),
        );
        await actions.invoke(
          'privacy.deleteAll',
          const {},
          origin: ActionOrigin.traveler,
        );
        expect(server.ended, 1);
        expect(book.active, isNull);
        expect(book.contact, isNull);
        final prefs = await SharedPreferences.getInstance();
        expect(prefs.getString(CheckInBook.activeKey), isNull);
        expect(prefs.getString(CheckInBook.contactKey), isNull);
      },
    );

    test('delete everything offline still forgets on the phone', () async {
      final book = await withRunning();
      server.failNext = CheckInTrouble.offline;
      await book.eraseAll(service: server);
      expect(book.active, isNull);
    });

    test(
      'the export has the contact and the check-in, never its secret',
      () async {
        final book = await withRunning();
        final export = buildExport(
          trips: await currentBook(),
          medication: await currentMedication(),
          checkIn: book,
          now: _now,
          appVersion: '1',
        );
        final data = jsonDecode(export.json) as Map<String, dynamic>;
        expect(data['checkIn']['contact']['email'], 'rita@example.com');
        expect(data['checkIn']['running']['plan'], 'Dinner');
        expect(export.json, isNot(contains('S' * 43)));
        expect(export.json, isNot(contains('AAAAAAAAAAAAAAAAAAAAAA')));
      },
    );
  });

  group('the server client', () {
    late List<(String, Uri, String?)> sent;
    late (int, String) Function(Uri) answer;
    ServerCheckIn client() {
      sent = [];
      return ServerCheckIn(
        WorkerClient(
          Uri.parse('https://travelbuddy.test'),
          send: (method, uri, headers, body) async {
            sent.add((method, uri, body));
            if (uri.path == '/v1/install') return (200, '{"token":"inst"}');
            return answer(uri);
          },
        ),
        now: () => _now,
      );
    }

    const contact = CheckInContact(
      name: 'Rita',
      email: 'rita@example.com',
      travelerName: 'Nusrat',
    );

    test(
      'asks a contact, starts with a rounded position, reads status',
      () async {
        final c = client();
        answer = (uri) => switch (uri.path) {
          '/v1/checkin/contact' => (
            200,
            '{"confirmed":false,"stopped":false,"sent":true}',
          ),
          '/v1/checkin/start' => (
            200,
            '{"id":"AAAAAAAAAAAAAAAAAAAAAA","secret":"${'S' * 43}",'
                '"state":"active","dueAt":"2027-01-02T19:00:00.000Z"}',
          ),
          _ => (
            200,
            '{"ok":true,"state":"alerted","dueAt":"2027-01-02T19:00:00.000Z",'
                '"sentAt":"2027-01-02T19:15:00.000Z","emailFailed":false}',
          ),
        };
        expect(await c.askContact(contact), (ContactState.waiting, true));
        final body = jsonDecode(sent.last.$3!) as Map;
        expect(body, {
          'email': 'rita@example.com',
          'contactName': 'Rita',
          'travelerName': 'Nusrat',
        });
        final started = await c.start(
          contact: contact,
          dueAt: DateTime.utc(2027, 1, 2, 19),
          graceMinutes: 15,
          plan: 'Dinner',
          zone: 'Asia/Dhaka',
          shareLocation: true,
          location: (
            lat: 23.7808123,
            lng: 90.2792371,
            accuracy: 18.4,
            at: _now,
          ),
        );
        final start = jsonDecode(sent.last.$3!) as Map;
        expect(start['location'], {
          'lat': 23.78081,
          'lng': 90.27924,
          'accuracy': 18.4,
          'at': _now.toIso8601String(),
        });
        expect(start['zone'], 'Asia/Dhaka');
        expect(started.dueAt, DateTime.utc(2027, 1, 2, 19));
        expect(started.lastHeard, _now);
        final st = await c.status(started);
        expect(st.alerted, isTrue);
        expect(st.sentAt, DateTime.utc(2027, 1, 2, 19, 15));
        expect(jsonDecode(sent.last.$3!), {
          'id': started.id,
          'secret': 'S' * 43,
        });
      },
    );

    test('no position goes when sharing is off', () async {
      final c = client();
      answer = (_) =>
          (200, '{"id":"AAAAAAAAAAAAAAAAAAAAAA","secret":"${'S' * 43}"}');
      await c.start(
        contact: contact,
        dueAt: DateTime.utc(2027, 1, 2, 19),
        graceMinutes: 15,
        plan: '',
        zone: 'UTC',
        shareLocation: false,
        location: (lat: 1, lng: 2, accuracy: 3, at: _now),
      );
      expect(
        (jsonDecode(sent.last.$3!) as Map).containsKey('location'),
        isFalse,
      );
    });

    for (final (status, code, trouble) in [
      (503, 'checkin-off', CheckInTrouble.off),
      (409, 'contact-not-confirmed', CheckInTrouble.notConfirmed),
      (404, 'checkin-gone', CheckInTrouble.gone),
      (409, 'checkin-alerted', CheckInTrouble.alerted),
      (429, 'install-cap', CheckInTrouble.limit),
      (503, 'checkin-unavailable', CheckInTrouble.busy),
      (400, 'bad-checkin', CheckInTrouble.rejected),
    ]) {
      test('the server\'s "$code" is $trouble', () async {
        final c = client();
        answer = (_) => (status, '{"error":"$code"}');
        await expectLater(
          c.contactState('rita@example.com'),
          throwsA(
            isA<CheckInRefused>().having((e) => e.trouble, 'trouble', trouble),
          ),
        );
      });
    }
  });

  test('the phone checks names and addresses as the server does', () {
    expect(checkInNameOk('Nusrat Jahan'), isTrue);
    expect(checkInNameOk("O'Brien-Smith"), isTrue);
    expect(checkInNameOk('রিতা'), isTrue);
    expect(checkInNameOk('ลินา'), isTrue);
    expect(checkInNameOk('see http://x.y'), isFalse);
    expect(checkInNameOk(''), isFalse);
    expect(checkInNameOk('A' * 61), isFalse);
    expect(checkInEmailOk('rita@example.com'), isTrue);
    expect(checkInEmailOk('rita@example'), isFalse);
    expect(checkInEmailOk('ri ta@example.com'), isFalse);
  });
}
