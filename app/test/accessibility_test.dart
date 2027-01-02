/// PRV-04 (accessible equivalent paths): the newer screens meet Flutter's
/// built-in accessibility guidelines - Android's 48 dp and iOS's 44 pt tap
/// targets, a label on every tappable element (VoiceOver and TalkBack), and
/// text contrast - in light and dark.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/conversation/live_session.dart'
    show LivePause, pausedTalk;
import 'package:travelbuddy/safety/checkin.dart';
import 'package:travelbuddy/safety/checkin_screen.dart';
import 'package:travelbuddy/trips/shared_trip.dart';
import 'package:travelbuddy/trips/shared_trip_screen.dart';
import 'package:travelbuddy/screens/family_screen.dart';
import 'package:travelbuddy/screens/lost_screen.dart';
import 'package:travelbuddy/travel/flight_screens.dart';
import 'package:travelbuddy/travel/flights.dart';
import 'package:travelbuddy/travel/stays.dart';

import 'safety/fake_checkin.dart';
import 'trips/fake_group_server.dart';
import 'travel/flights_test.dart' show FakeSupply;
import 'travel/stays_test.dart' show FakeStays;

import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/guide/conversation_screen.dart';
import 'package:travelbuddy/kids/child_card_book.dart';
import 'package:travelbuddy/kids/meeting_point_book.dart';
import 'package:travelbuddy/kids/child_card_screens.dart';
import 'package:travelbuddy/medication/medication_screens.dart';
import 'package:travelbuddy/safety/ride_book.dart';
import 'package:travelbuddy/safety/ride_screens.dart';
import 'package:travelbuddy/screens/help_screen.dart';
import 'package:travelbuddy/screens/settings_screen.dart';
import 'package:travelbuddy/shell/home_shell.dart';
import 'package:travelbuddy/screens/privacy_screen.dart';
import 'package:travelbuddy/screens/trip_screen.dart';
import 'package:travelbuddy/trips/budget_screen.dart';
import 'package:travelbuddy/trips/expenses_screen.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/wallet/wallet_book.dart';
import 'package:travelbuddy/wallet/wallet_screens.dart';

import 'conversation/fakes.dart';
import 'helpers.dart';

class NoPhotos implements PhotoStore {
  @override
  Future<void> init() async {}
  @override
  String? fileFor(String name) => null;
  @override
  Future<String> keep(String sourcePath, String recordId) async => recordId;
  @override
  Future<void> remove(String name) async {}
  @override
  Future<void> sweep(bool Function(String) inUse, DateTime before) async {}
}

void main() {
  setUp(useDiskRegistry);

  for (final dark in [false, true]) {
    final mode = dark ? 'dark' : 'light';

    Future<String> show(
      WidgetTester tester,
      Widget Function(String) home, {
      Future<void> Function()? before,
      Future<void> Function(String tripId)? withTrip,
    }) async {
      phoneSurface(tester, height: 2000);
      final settings = await freshSettings();
      await before?.call();
      await settings.setThemeMode(dark ? ThemeMode.dark : ThemeMode.light);
      final book = await currentBook();
      final trip = await book.createTrip(
        title: 'Kyoto',
        destination: 'JP',
        start: const CalendarDate(2027, 4, 12),
        end: const CalendarDate(2027, 4, 18),
      );
      await book.updateTrip(
        book
            .trip(trip.id)!
            .copyWith(
              budget: () =>
                  const TripBudget(currency: 'USD', flightsPerPerson: 900),
            ),
      );
      await withTrip?.call(trip.id);
      final wallet = await WalletBook.load(photos: NoPhotos());
      await wallet.save(
        WalletItem(
          id: wallet.newId(),
          kind: WalletKind.ticket,
          title: 'Train',
          validUntil: const CalendarDate(2020, 1, 1),
        ),
      );
      await wallet.save(
        WalletItem(id: wallet.newId(), kind: WalletKind.pass, title: 'Museum'),
      );
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: book,
          medication: await currentMedication(),
          childCards: await ChildCardBook.load(photos: NoPhotos()),
          wallet: wallet,
          rides: await RideBook.load(photos: NoPhotos()),
          meetingPoints: await MeetingPointBook.load(photos: NoPhotos()),
          home: home(trip.id),
        ),
      );
      await tester.pumpAndSettle();
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)),
      );
      await tester.pumpAndSettle();
      return trip.id;
    }

    Future<void> meetsAll(WidgetTester tester) async {
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    }

    testWidgets('trip card with hand-off and budget ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      await show(tester, (_) => const Scaffold(body: TripScreen()));
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('budget page ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      await show(tester, (id) => BudgetScreen(tripId: id));
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('wallet ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      await show(tester, (_) => const Scaffold(body: WalletScreen()));
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('wallet editor ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      await show(tester, (_) => const WalletEditorScreen());
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('the app as it opens: Today and the tab bar ($mode)', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await show(tester, (_) => const HomeShell());
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('help ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      await show(tester, (_) => const Scaffold(body: HelpScreen()));
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('settings ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      await show(tester, (_) => const SettingsScreen());
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('medicines ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      await show(tester, (_) => const MedicationListScreen());
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('child cards ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      await show(tester, (_) => const ChildCardListScreen());
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('the Interpreter ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      await show(
        tester,
        (_) => ConversationScreen(
          worker: FakeWorker().client(),
          interpreter: true,
        ),
      );
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('ride records and a new ride ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      await show(tester, (_) => const RideListScreen());
      await meetsAll(tester);
      await tester.tap(find.byKey(const Key('ride-add')));
      await tester.pumpAndSettle();
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('shared costs and a new expense ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      await show(tester, (id) => ExpensesScreen(tripId: id));
      await meetsAll(tester);
      await tester.tap(find.byKey(const Key('cost-add')));
      await tester.pumpAndSettle();
      await meetsAll(tester);
      handle.dispose();
    });

    // Pages added on 2-Jan-2027: lost wallet, family, flights, stays,
    // check-in (form, running, missed) and continuing a conversation.
    testWidgets('lost wallet steps ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      await show(tester, (_) => const LostScreen());
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('family needs ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      await show(tester, (_) => const FamilyScreen());
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('flight search ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      flightSupply = FakeSupply();
      addTearDown(() => flightSupply = null);
      await show(tester, (_) => const FlightSearchScreen());
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('stay search ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      staySupply = FakeStays();
      addTearDown(() => staySupply = null);
      await show(tester, (_) => const StaySearchScreen());
      await meetsAll(tester);
      handle.dispose();
    });

    for (final state in ['form', 'running', 'missed']) {
      testWidgets('check-in, $state ($mode)', (tester) async {
        final handle = tester.ensureSemantics();
        final fake = FakeCheckIn()..state = ContactState.confirmed;
        checkInService = fake;
        checkInOpen = true;
        checkInZone = () async => 'UTC';
        CheckInBook.resetShared();
        addTearDown(() {
          checkInService = null;
          checkInOpen = false;
          CheckInBook.resetShared();
        });
        Future<void> seed() async {
          final b = await CheckInBook.shared();
          await b.keepContact(
            const CheckInContact(
              name: 'Rita',
              email: 'rita@example.com',
              travelerName: 'Nusrat',
            ),
          );
          if (state != 'form') {
            final now = DateTime.now().toUtc();
            final due = state == 'missed'
                ? now.subtract(const Duration(minutes: 20))
                : now.add(const Duration(hours: 1));
            fake.due = due;
            if (state == 'missed') {
              fake
                ..alerted = true
                ..sentAt = due.add(const Duration(minutes: 15));
            }
            await b.keep(
              ActiveCheckIn(
                id: 'AAAAAAAAAAAAAAAAAAAAAA',
                secret: 'S' * 43,
                dueAt: due,
                graceMinutes: 15,
                contact: b.contact!,
                startedAt: now,
              ),
            );
          }
        }

        await show(tester, (_) => const CheckInScreen(), before: seed);
        await meetsAll(tester);
        handle.dispose();
      });
    }

    testWidgets('continuing a conversation ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      addTearDown(() => pausedTalk = null);
      await show(tester, (id) {
        // Kept from a conversation about this trip a minute ago.
        pausedTalk ??= LivePause(
          handle: 'h',
          endedAt: DateTime.now(),
          linaSaid: 'The gates open at dawn.',
          tripId: id,
        );
        return ConversationScreen(worker: FakeWorker().client());
      });
      expect(find.byKey(const Key('conv-continue-card')), findsOneWidget);
      await meetsAll(tester);
      handle.dispose();
    });

    // GRP-01: sharing a trip (before, and shared with a choice waiting) and
    // joining one.
    testWidgets('sharing a trip, before ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      groupsOpen = true;
      addTearDown(() {
        groupsOpen = false;
        groupSync = null;
      });
      await show(
        tester,
        (id) => SharedTripScreen(tripId: id),
        before: () async {
          groupsOpen = true;
          groupSync = GroupSync(
            book: await currentBook(),
            groups: await GroupBook.shared(),
            worker: FakeGroupServer().client(),
          );
        },
      );
      expect(find.byKey(const Key('group-share')), findsOneWidget);
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('sharing a trip, shared, a choice waiting ($mode)', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      groupsOpen = true;
      addTearDown(() => groupsOpen = false);
      await show(
        tester,
        (id) => SharedTripScreen(tripId: id),
        withTrip: (id) async {
          groupsOpen = true;
          final groups = await GroupBook.shared();
          final at = DateTime.now().toUtc();
          await groups.keep(
            GroupLink(
              tripId: id,
              groupId: 'g' * 22,
              memberId: 'me',
              secret: 's',
              myName: 'Nusrat',
              members: const [
                GroupMember(id: 'me', name: 'Nusrat'),
                GroupMember(id: 'r', name: 'Rita'),
              ],
              synced: {'trip': SyncedItem(v: 3, by: 'r', at: at)},
              conflicts: {
                'trip': GroupConflict(
                  key: 'trip',
                  mine: const {'title': 'Kyoto trip'},
                  theirs: const {'title': 'Kyoto & Nara'},
                  theirsV: 3,
                  by: 'r',
                  at: at,
                ),
              },
              invite: 'TB1-${'g' * 22}-${'c' * 16}',
              inviteExpires: at.add(const Duration(days: 7)),
              lastSync: at,
              expiresAt: at.add(const Duration(days: 60)),
            ),
          );
        },
      );
      expect(find.byKey(const Key('group-conflict-trip')), findsOneWidget);
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('joining a shared trip ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      groupsOpen = true;
      addTearDown(() {
        groupsOpen = false;
        groupSync = null;
      });
      await show(
        tester,
        (_) => const JoinTripScreen(),
        before: () async {
          groupsOpen = true;
          groupSync = GroupSync(
            book: await currentBook(),
            groups: await GroupBook.shared(),
            worker: FakeGroupServer().client(),
          );
        },
      );
      expect(find.byKey(const Key('join-go')), findsOneWidget);
      await meetsAll(tester);
      handle.dispose();
    });

    testWidgets('your data and privacy ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      await show(tester, (_) => const PrivacyScreen());
      await meetsAll(tester);
      handle.dispose();
    });
  }
}
