/// UX-01, HUM-03: the screen shows what an action's result names.
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/presenter.dart';
import 'package:travelbuddy/guide/conversation_screen.dart';
import 'package:travelbuddy/guide/guide_profile.dart';
import 'package:travelbuddy/guide/guide_profile_screen.dart';
import 'package:travelbuddy/guide/guide_screen.dart';
import 'package:travelbuddy/kids/child_card_book.dart';
import 'package:travelbuddy/kids/child_card_screens.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/medication/medication_book.dart';
import 'package:travelbuddy/medication/medication_screens.dart';
import 'package:travelbuddy/screens/companion_screen.dart';
import 'package:travelbuddy/screens/help_screen.dart';
import 'package:travelbuddy/screens/settings_screen.dart';
import 'package:travelbuddy/shell/home_shell.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_book.dart';
import 'package:travelbuddy/wallet/wallet_book.dart';
import 'package:travelbuddy/wallet/wallet_screens.dart';
import 'package:travelbuddy/trips/trip_editor.dart';

import '../conversation/fakes.dart';
import '../helpers.dart';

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

/// Writes wait while [hold] is open, and fail while [refuse] is set.
class SlowStore extends InMemorySharedPreferencesStore {
  SlowStore() : super.withData({'welcome.seen': true});
  Completer<void>? hold;
  bool refuse = false;

  @override
  Future<bool> setValue(String valueType, String key, Object value) async {
    final h = hold;
    if (h != null) await h.future;
    if (refuse) return false;
    return super.setValue(valueType, key, value);
  }
}

class World {
  World(this.trips, this.medication, this.cards, this.wallet);
  final TripBook trips;
  final MedicationBook medication;
  final ChildCardBook? cards;
  final WalletBook wallet;
}

Future<World> showApp(
  WidgetTester tester, {
  bool cards = true,
  bool profile = true,
  FakeReminderPlatform? reminders,
}) async {
  SharedPreferences.setMockInitialValues({'welcome.seen': true});
  phoneSurface(tester);
  final w = World(
    await currentBook(),
    await currentMedication(reminders),
    cards ? await ChildCardBook.load(photos: NamePhotos()) : null,
    await WalletBook.load(photos: NamePhotos()),
  );
  await tester.pumpWidget(
    TravelBuddyApp(
      settings: await currentSettings(),
      book: w.trips,
      medication: w.medication,
      childCards: w.cards,
      wallet: w.wallet,
      guide: profile ? await GuideProfile.load() : null,
    ),
  );
  await tester.pumpAndSettle();
  return w;
}

Presenter presenterOf(WidgetTester tester) => PresenterScope.maybeOf(
  tester.element(find.byType(HomeShell, skipOffstage: false)),
)!;

Future<Presentation?> present(WidgetTester tester, Presentation p) async {
  final presenter = presenterOf(tester);
  presenter.show(p);
  await tester.pumpAndSettle();
  return presenter.shown;
}

/// Only the tab's own page is visible (no page pushed on top).
bool onTab(WidgetTester tester, Type page) =>
    find.byType(page).hitTestable().evaluate().isNotEmpty;

void main() {
  setUp(useDiskRegistry);

  testWidgets('every screen an action can name opens', (tester) async {
    final w = await showApp(tester);
    final trip = await w.trips.createTrip(title: 'Kyoto', destination: 'JP');
    final plan = MedicationPlan(
      id: w.medication.newId(),
      label: 'Metformin',
      instructions: '',
      original: DoseSchedule(zone: 'UTC', times: [LocalTime.parse('08:00')]),
      startDate: const CalendarDate(2027, 3, 1),
    );
    await w.medication.savePlan(plan);
    final card = ChildCard(id: w.cards!.newId(), name: 'Ana', parentPhone: '1');
    await w.cards!.save(card);
    final ticket = WalletItem(
      id: w.wallet.newId(),
      kind: WalletKind.ticket,
      title: 'Train',
    );
    await w.wallet.save(ticket);
    await tester.pumpAndSettle();

    final cases = <Presentation, Type>{
      const Presentation(AppScreen.wallet): WalletScreen,
      Presentation(AppScreen.walletItem, id: ticket.id): WalletItemView,
      const Presentation(AppScreen.help): HelpScreen,
      const Presentation(AppScreen.medicines): MedicationListScreen,
      Presentation(AppScreen.medicine, id: plan.id): MedicationReviewScreen,
      const Presentation(AppScreen.childCards): ChildCardListScreen,
      Presentation(AppScreen.childCard, id: card.id): ChildCardView,
      const Presentation(AppScreen.guide): GuideScreen,
      const Presentation(AppScreen.guideProfile): GuideProfileScreen,
      const Presentation(AppScreen.settings): SettingsScreen,
    };
    for (final MapEntry(key: p, value: page) in cases.entries) {
      final shown = await present(tester, p);
      expect(shown, p, reason: '${p.screen}');
      expect(onTab(tester, page), isTrue, reason: '${p.screen}');
    }
    // Not in the app until it is finished (App Store 2.1): asking for it
    // shows Today instead of a placeholder.
    // The Interpreter needs the server: without it, Today; with it, the
    // Interpreter (never a placeholder, App Store 2.1).
    await present(tester, const Presentation(AppScreen.interpreter));
    expect(onTab(tester, CompanionScreen), isTrue, reason: 'interpreter');
    expect(find.text('This part arrives in a later test build.'), findsNothing);
    expect(find.byKey(const Key('open-interpreter')), findsNothing);
    linaServer = FakeWorker().client();
    addTearDown(() => linaServer = null);
    final interp = await present(
      tester,
      const Presentation(AppScreen.interpreter),
    );
    expect(interp, const Presentation(AppScreen.interpreter));
    expect(
      tester
          .widget<ConversationScreen>(find.byType(ConversationScreen))
          .interpreter,
      isTrue,
    );
    // It lives above the app's pages (across screens): its back arrow
    // closes it when no conversation is running.
    await tester.tap(find.byKey(const Key('conv-minimize')));
    await tester.pumpAndSettle();
    expect(find.byType(ConversationScreen), findsNothing);
    linaServer = null;

    // Today and the trips list: the tab, with nothing on top.
    await present(tester, const Presentation(AppScreen.today));
    expect(find.byKey(const Key('ai-disclosure')).hitTestable(), findsOne);
    final shown = await present(
      tester,
      Presentation(AppScreen.trip, id: trip.id),
    );
    expect(shown, Presentation(AppScreen.trip, id: trip.id));
    expect(
      find.byKey(Key('trip-card-${trip.id}')).hitTestable(),
      findsOneWidget,
    );
    await present(tester, const Presentation(AppScreen.trips));
    expect(find.byKey(Key('trip-card-${trip.id}')).hitTestable(), findsOne);
  });

  testWidgets('an item that is gone opens its list, and says so', (
    tester,
  ) async {
    await showApp(tester);
    expect(
      await present(tester, const Presentation(AppScreen.trip, id: 'gone')),
      const Presentation(AppScreen.trips),
    );
    expect(
      await present(tester, const Presentation(AppScreen.medicine, id: 'gone')),
      const Presentation(AppScreen.medicines),
    );
    expect(onTab(tester, MedicationListScreen), isTrue);
    expect(
      await present(
        tester,
        const Presentation(AppScreen.childCard, id: 'gone'),
      ),
      const Presentation(AppScreen.childCards),
    );
    expect(onTab(tester, ChildCardListScreen), isTrue);
  });

  testWidgets('without child cards or a profile, the nearest screen opens', (
    tester,
  ) async {
    await showApp(tester, cards: false, profile: false);
    expect(
      await present(tester, const Presentation(AppScreen.childCards)),
      const Presentation(AppScreen.help),
    );
    expect(onTab(tester, HelpScreen), isTrue);
    expect(
      await present(tester, const Presentation(AppScreen.guideProfile)),
      const Presentation(AppScreen.guide),
    );
    expect(onTab(tester, GuideScreen), isTrue);
  });

  testWidgets('the guide stays open, not restarted, for Lina herself', (
    tester,
  ) async {
    await showApp(tester);
    await present(tester, const Presentation(AppScreen.guide));
    final guide = tester.state(find.byType(GuideScreen));
    await present(tester, const Presentation(AppScreen.guide));
    expect(tester.state(find.byType(GuideScreen)), same(guide));
    // Her own page opens over the guide, which stays below.
    await present(tester, const Presentation(AppScreen.guideProfile));
    expect(onTab(tester, GuideProfileScreen), isTrue);
    expect(
      tester.state(find.byType(GuideScreen, skipOffstage: false)),
      same(guide),
    );
    await present(tester, const Presentation(AppScreen.guide));
    expect(find.byType(GuideProfileScreen), findsNothing);
    expect(tester.state(find.byType(GuideScreen)), same(guide));
    // Anything else is a screen of the app: the guide closes.
    await present(tester, const Presentation(AppScreen.today));
    expect(find.byType(GuideScreen), findsNothing);
  });

  testWidgets('a page already opened for the same request is left alone', (
    tester,
  ) async {
    await showApp(tester);
    await present(tester, const Presentation(AppScreen.settings));
    final page = tester.element(find.byType(SettingsScreen));
    await present(tester, const Presentation(AppScreen.settings));
    expect(tester.element(find.byType(SettingsScreen)), same(page));
  });

  testWidgets('a page that will not close keeps the screen, and says so', (
    tester,
  ) async {
    await showApp(tester);
    final shell = tester.element(find.byType(HomeShell, skipOffstage: false));
    var canPop = false;
    late StateSetter setPage;
    Navigator.of(shell).push(
      MaterialPageRoute<void>(
        builder: (_) => StatefulBuilder(
          builder: (_, set) {
            setPage = set;
            return PopScope(
              canPop: canPop,
              child: const Scaffold(body: Text('saving', key: Key('busy'))),
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    await present(tester, const Presentation(AppScreen.trips));
    expect(presenterOf(tester).shown, isNull);
    expect(find.byKey(const Key('busy')).hitTestable(), findsOne);
    await present(tester, const Presentation(AppScreen.settings));
    expect(presenterOf(tester).shown, isNull);
    expect(find.byType(SettingsScreen), findsNothing);
    // Once it may close, the request goes through.
    setPage(() => canPop = true);
    await tester.pump();
    expect(
      await present(tester, const Presentation(AppScreen.settings)),
      const Presentation(AppScreen.settings),
    );
    expect(find.byKey(const Key('busy')), findsNothing);
  });

  testWidgets('an editor that is saving holds the screen, then closes itself', (
    tester,
  ) async {
    final w = await showApp(tester);
    final trip = await w.trips.createTrip(title: 'Kyoto', destination: 'JP');
    final plan = MedicationPlan(
      id: w.medication.newId(),
      label: 'Metformin',
      instructions: '',
      original: DoseSchedule(zone: 'UTC', times: [LocalTime.parse('08:00')]),
      startDate: const CalendarDate(2027, 3, 1),
    );
    await w.medication.savePlan(plan);
    final store = SlowStore();
    SharedPreferencesStorePlatform.instance = store;
    final nav = Navigator.of(
      tester.element(find.byType(HomeShell, skipOffstage: false)),
    );

    // The trip editor.
    nav.push(
      MaterialPageRoute<void>(
        builder: (_) => TripEditorScreen(tripId: trip.id),
      ),
    );
    await tester.pumpAndSettle();
    // A keyboard user has the dates button focused.
    Focus.of(
      tester.element(
        find
            .descendant(
              of: find.byKey(const Key('trip-choose-dates')),
              matching: find.byType(Text),
            )
            .first,
      ),
    ).requestFocus();
    await tester.pump();
    store.hold = Completer<void>();
    await scrollAndTap(tester, const Key('trip-save'));
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(find.byType(DateRangePickerDialog), findsNothing);
    // Nothing on it opens meanwhile: a picker or dialog on top would keep
    // the saved editor open, and a confirmed delete would be dropped.
    for (final key in const ['trip-delete', 'trip-choose-dates']) {
      await tester.tap(find.byKey(Key(key)), warnIfMissed: false);
      await tester.pump();
      expect(find.byType(Dialog), findsNothing, reason: key);
      expect(find.byType(DatePickerDialog), findsNothing, reason: key);
    }
    await tester.tap(
      find.byKey(const Key('traveler-add')),
      warnIfMissed: false,
    );
    await tester.pump();
    expect(find.byType(AddTravelerDialog), findsNothing);
    for (final p in const [
      Presentation(AppScreen.today),
      Presentation(AppScreen.settings),
    ]) {
      expect(await present(tester, p), isNull, reason: '${p.screen}');
      expect(find.byType(TripEditorScreen), findsOne, reason: '${p.screen}');
      expect(find.byType(SettingsScreen), findsNothing);
    }
    store.hold!.complete();
    store.hold = null;
    await tester.pumpAndSettle();
    expect(find.byType(TripEditorScreen), findsNothing);
    expect(find.byType(HomeShell), findsOne);

    // The add-traveler dialog holds too, and the editor below stays.
    nav.push(
      MaterialPageRoute<void>(
        builder: (_) => TripEditorScreen(tripId: trip.id),
      ),
    );
    await tester.pumpAndSettle();
    await scrollAndTap(tester, const Key('traveler-add'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('traveler-name')), 'Mia');
    store.hold = Completer<void>();
    await tester.tap(find.byKey(const Key('traveler-save')));
    await tester.pump();
    expect(
      await present(tester, const Presentation(AppScreen.settings)),
      isNull,
    );
    expect(find.byType(AddTravelerDialog), findsOne);
    expect(find.byType(TripEditorScreen), findsOne);
    // Cancel waits too: the traveler is being stored.
    await tester.tap(
      find.descendant(
        of: find.byType(AddTravelerDialog),
        matching: find.byType(TextButton),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(AddTravelerDialog), findsOne);
    store.hold!.complete();
    store.hold = null;
    await tester.pumpAndSettle();
    expect(find.byType(AddTravelerDialog), findsNothing);
    expect(onTab(tester, TripEditorScreen), isTrue);
    nav.pop();
    await tester.pumpAndSettle();

    // The medicine editor: saved, it becomes the review of the plan.
    nav.push(
      MaterialPageRoute<void>(
        builder: (_) =>
            MedicationEditorScreen(planId: plan.id, initialZone: 'UTC'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('med-label')), 'Metformin XR');
    store.hold = Completer<void>();
    await scrollAndTap(tester, const Key('med-save'));
    await tester.pump();
    for (final key in const ['med-delete', 'med-time-08:00']) {
      await tester.tap(find.byKey(Key(key)), warnIfMissed: false);
      await tester.pump();
      expect(find.byType(Dialog), findsNothing, reason: key);
      expect(find.byType(TimePickerDialog), findsNothing, reason: key);
    }
    expect(
      await present(tester, const Presentation(AppScreen.settings)),
      isNull,
    );
    expect(find.byType(MedicationEditorScreen), findsOne);
    store.hold!.complete();
    store.hold = null;
    await tester.pumpAndSettle();
    expect(find.byType(MedicationEditorScreen), findsNothing);
    expect(onTab(tester, MedicationReviewScreen), isTrue);
    expect(find.byType(HomeShell, skipOffstage: false), findsOne);
  });

  testWidgets('a new trip saved under another page is not made twice', (
    tester,
  ) async {
    final w = await showApp(tester);
    final store = SlowStore();
    SharedPreferencesStorePlatform.instance = store;
    final nav = Navigator.of(
      tester.element(find.byType(HomeShell, skipOffstage: false)),
    );
    nav.push(MaterialPageRoute<void>(builder: (_) => const TripEditorScreen()));
    await tester.pumpAndSettle();
    await scrollAndTap(tester, const Key('trip-destination'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('country-search')), 'Japan');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('country-JP')));
    await tester.pumpAndSettle();
    store.hold = Completer<void>();
    await scrollAndTap(tester, const Key('trip-save'));
    await tester.pump();
    // Something else opens a page over the editor while it saves.
    nav.push(
      MaterialPageRoute<void>(
        builder: (_) => const Scaffold(body: Text('over', key: Key('over'))),
      ),
    );
    store.hold!.complete();
    store.hold = null;
    await tester.pumpAndSettle();
    expect(w.trips.trips, hasLength(1));
    expect(find.byType(TripEditorScreen, skipOffstage: false), findsOne);
    nav.pop();
    await tester.pumpAndSettle();
    await scrollAndTap(tester, const Key('trip-save'));
    await tester.pumpAndSettle();
    expect(w.trips.trips, hasLength(1));
    expect(find.byType(TripEditorScreen), findsNothing);
  });

  testWidgets('a new medicine saved under another page is not stored twice', (
    tester,
  ) async {
    final w = await showApp(tester);
    final store = SlowStore();
    SharedPreferencesStorePlatform.instance = store;
    final nav = Navigator.of(
      tester.element(find.byType(HomeShell, skipOffstage: false)),
    );
    nav.push(
      MaterialPageRoute<void>(
        builder: (_) => const MedicationEditorScreen(initialZone: 'UTC'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('med-label')), 'Metformin');
    await scrollAndTap(tester, const Key('med-add-time'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    store.hold = Completer<void>();
    await scrollAndTap(tester, const Key('med-save'));
    await tester.pump();
    nav.push(
      MaterialPageRoute<void>(
        builder: (_) => const Scaffold(body: Text('over', key: Key('over'))),
      ),
    );
    store.hold!.complete();
    store.hold = null;
    await tester.pumpAndSettle();
    expect(w.medication.plans, hasLength(1));
    nav.pop();
    await tester.pumpAndSettle();
    await scrollAndTap(tester, const Key('med-save'));
    await tester.pumpAndSettle();
    expect(w.medication.plans, hasLength(1));
    expect(onTab(tester, MedicationReviewScreen), isTrue);
  });

  testWidgets('focus comes back when a save does not close the editor', (
    tester,
  ) async {
    final w = await showApp(tester);
    final trip = await w.trips.createTrip(title: 'Kyoto', destination: 'JP');
    final store = SlowStore();
    SharedPreferencesStorePlatform.instance = store;
    final nav = Navigator.of(
      tester.element(find.byType(HomeShell, skipOffstage: false)),
    );
    // A refused write: the trip editor stays, and so does the focus.
    nav.push(
      MaterialPageRoute<void>(
        builder: (_) => TripEditorScreen(tripId: trip.id),
      ),
    );
    await tester.pumpAndSettle();
    await tester.showKeyboard(find.byKey(const Key('trip-place')));
    final place = FocusManager.instance.primaryFocus;
    expect(place, isNotNull);
    store
      ..hold = Completer<void>()
      ..refuse = true;
    await scrollAndTap(tester, const Key('trip-save'));
    await tester.pump();
    expect(FocusManager.instance.primaryFocus, isNot(place));
    store.hold!.complete();
    store.hold = null;
    await tester.pumpAndSettle();
    expect(find.byType(TripEditorScreen), findsOne);
    expect(FocusManager.instance.primaryFocus, same(place));
    store.refuse = false;
    nav.pop();
    tester
        .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger).first)
        .clearSnackBars();
    await tester.pumpAndSettle();

    // A form error in the medicine editor: shown at once, focus stays.
    nav.push(
      MaterialPageRoute<void>(
        builder: (_) => const MedicationEditorScreen(initialZone: 'UTC'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.showKeyboard(find.byKey(const Key('med-label')));
    await tester.enterText(find.byKey(const Key('med-label')), 'Metformin');
    final label = FocusManager.instance.primaryFocus;
    expect(label, isNotNull);
    expect(label, isNot(place));
    await scrollAndTap(tester, const Key('med-save'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('med-error')), findsOne);
    expect(FocusManager.instance.primaryFocus, same(label));
  });

  testWidgets('the similar-medicine note never names the plan just stored', (
    tester,
  ) async {
    final reminders = FakeReminderPlatform();
    final w = await showApp(tester, reminders: reminders);
    final store = SlowStore();
    SharedPreferencesStorePlatform.instance = store;
    final nav = Navigator.of(
      tester.element(find.byType(HomeShell, skipOffstage: false)),
    );
    Future<void> newPlan() async {
      nav.push(
        MaterialPageRoute<void>(
          builder: (_) => const MedicationEditorScreen(initialZone: 'UTC'),
        ),
      );
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('med-label')), 'Metformin');
      await scrollAndTap(tester, const Key('med-add-time'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
    }

    // While the phone's reminders are set, after the plan is stored.
    await newPlan();
    expect(find.byKey(const Key('med-similar')), findsNothing);
    reminders.replaceDelays.addAll(
      List.filled(reminders.replaceCalls + 4, const Duration(seconds: 2)),
    );
    await scrollAndTap(tester, const Key('med-save'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(w.medication.plans, hasLength(1));
    expect(find.byType(MedicationEditorScreen), findsOne);
    expect(find.byKey(const Key('med-similar')), findsNothing);
    // Settling does not move the clock: the delayed reminders need it.
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(seconds: 2));
    }
    await tester.pumpAndSettle();
    expect(onTab(tester, MedicationReviewScreen), isTrue);
    reminders.replaceDelays.clear();
    await w.medication.deletePlan(w.medication.plans.single.id);
    nav.pop();
    await tester.pumpAndSettle();

    // Saved while another page covers the editor.
    await newPlan();
    final before = find.byKey(const Key('med-similar')).evaluate().length;
    store.hold = Completer<void>();
    await scrollAndTap(tester, const Key('med-save'));
    await tester.pump();
    nav.push(
      MaterialPageRoute<void>(
        builder: (_) => const Scaffold(body: Text('over', key: Key('over'))),
      ),
    );
    store.hold!.complete();
    store.hold = null;
    await tester.pumpAndSettle();
    expect(w.medication.plans, hasLength(1));
    nav.pop();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('med-similar')).evaluate().length, before);
  });

  testWidgets('a trip far down the list is marked and scrolled to', (
    tester,
  ) async {
    final w = await showApp(tester);
    for (var i = 0; i < 20; i++) {
      await w.trips.createTrip(title: 'Trip $i', destination: 'JP');
    }
    // The last card on screen: the other trips follow the active one.
    final target = w.trips.trips.lastWhere((t) => t.id != w.trips.active?.id);
    await tester.pumpAndSettle();
    await present(tester, Presentation(AppScreen.trip, id: target.id));
    final card = find.byKey(Key('trip-card-${target.id}'));
    expect(card.hitTestable(), findsOne);
    expect(
      (tester.widget<Card>(card).shape! as RoundedRectangleBorder).side.width,
      2,
    );
  });

  testWidgets('the named trip is marked, and only while it is named', (
    tester,
  ) async {
    final w = await showApp(tester);
    final a = await w.trips.createTrip(title: 'Kyoto', destination: 'JP');
    final b = await w.trips.createTrip(title: 'Rome', destination: 'IT');
    await present(tester, Presentation(AppScreen.trip, id: a.id));
    ShapeBorder? shape(String id) =>
        tester.widget<Card>(find.byKey(Key('trip-card-$id'))).shape;
    expect(shape(a.id), isA<RoundedRectangleBorder>());
    expect((shape(a.id)! as RoundedRectangleBorder).side.width, 2);
    expect(shape(b.id), isNull);
    await present(tester, Presentation(AppScreen.trip, id: b.id));
    expect(shape(a.id), isNull);
    expect(shape(b.id), isA<RoundedRectangleBorder>());
  });

  testWidgets('an action result opens its screen (Lina\'s path)', (
    tester,
  ) async {
    final w = await showApp(tester);
    final registry = ActionScope.of(
      tester.element(find.byType(HomeShell, skipOffstage: false)),
    );
    final presenter = presenterOf(tester);
    await tester.runAsync(
      () => registry.invoke('trip.create', {
        'title': 'Osaka',
        'destination': 'JP',
      }, origin: ActionOrigin.model),
    );
    await tester.pumpAndSettle();
    final id = w.trips.active!.id;
    expect(presenter.shown, Presentation(AppScreen.trip, id: id));
    final card = find.byKey(Key('trip-card-$id'));
    expect(card.hitTestable(), findsOne);
    expect(
      (tester.widget<Card>(card).shape! as RoundedRectangleBorder).side.width,
      2,
    );
    await tester.runAsync(
      () => registry.invoke('app.open', {
        'screen': 'settings',
      }, origin: ActionOrigin.model),
    );
    await tester.pumpAndSettle();
    expect(presenter.shown, const Presentation(AppScreen.settings));
    expect(onTab(tester, SettingsScreen), isTrue);
  });

  testWidgets('a tap does not move the screen', (tester) async {
    await showApp(tester);
    final registry = ActionScope.of(
      tester.element(find.byType(HomeShell, skipOffstage: false)),
    );
    await tester.runAsync(
      () => registry.perform('app.open', {'screen': 'settings'}),
    );
    await tester.pumpAndSettle();
    expect(presenterOf(tester).shown, isNull);
    expect(find.byType(SettingsScreen), findsNothing);
  });
}
