/// PRV-04 (accessible equivalent paths): the newer screens meet Flutter's
/// built-in accessibility guidelines - Android's 48 dp and iOS's 44 pt tap
/// targets, a label on every tappable element (VoiceOver and TalkBack), and
/// text contrast - in light and dark.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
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
      Widget Function(String) home,
    ) async {
      phoneSurface(tester, height: 2000);
      final settings = await freshSettings();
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

    testWidgets('your data and privacy ($mode)', (tester) async {
      final handle = tester.ensureSemantics();
      await show(tester, (_) => const PrivacyScreen());
      await meetsAll(tester);
      handle.dispose();
    });
  }
}
