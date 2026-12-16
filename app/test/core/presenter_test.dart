/// UX-01, HUM-03: the screen shows what an action's result names.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/presenter.dart';
import 'package:travelbuddy/guide/guide_profile.dart';
import 'package:travelbuddy/guide/guide_profile_screen.dart';
import 'package:travelbuddy/guide/guide_screen.dart';
import 'package:travelbuddy/kids/child_card_book.dart';
import 'package:travelbuddy/kids/child_card_screens.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/medication/medication_book.dart';
import 'package:travelbuddy/medication/medication_screens.dart';
import 'package:travelbuddy/screens/help_screen.dart';
import 'package:travelbuddy/screens/interpreter_screen.dart';
import 'package:travelbuddy/screens/settings_screen.dart';
import 'package:travelbuddy/screens/wallet_screen.dart';
import 'package:travelbuddy/shell/home_shell.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_book.dart';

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

class World {
  World(this.trips, this.medication, this.cards);
  final TripBook trips;
  final MedicationBook medication;
  final ChildCardBook? cards;
}

Future<World> showApp(
  WidgetTester tester, {
  bool cards = true,
  bool profile = true,
}) async {
  SharedPreferences.setMockInitialValues({'welcome.seen': true});
  phoneSurface(tester);
  final w = World(
    await currentBook(),
    await currentMedication(),
    cards ? await ChildCardBook.load(photos: NamePhotos()) : null,
  );
  await tester.pumpWidget(
    TravelBuddyApp(
      settings: await currentSettings(),
      book: w.trips,
      medication: w.medication,
      childCards: w.cards,
      guide: profile ? await GuideProfile.load() : null,
    ),
  );
  await tester.pumpAndSettle();
  return w;
}

Presenter presenterOf(WidgetTester tester) => PresenterScope.maybeOf(
  tester.element(find.byType(HomeShell, skipOffstage: false)),
)!;

Future<Presentation> present(WidgetTester tester, Presentation p) async {
  final presenter = presenterOf(tester);
  presenter.show(p);
  await tester.pumpAndSettle();
  return presenter.shown!;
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
    await tester.pumpAndSettle();

    final cases = <Presentation, Type>{
      const Presentation(AppScreen.wallet): WalletScreen,
      const Presentation(AppScreen.help): HelpScreen,
      const Presentation(AppScreen.medicines): MedicationListScreen,
      Presentation(AppScreen.medicine, id: plan.id): MedicationReviewScreen,
      const Presentation(AppScreen.childCards): ChildCardListScreen,
      Presentation(AppScreen.childCard, id: card.id): ChildCardView,
      const Presentation(AppScreen.interpreter): InterpreterScreen,
      const Presentation(AppScreen.guide): GuideScreen,
      const Presentation(AppScreen.guideProfile): GuideProfileScreen,
      const Presentation(AppScreen.settings): SettingsScreen,
    };
    for (final MapEntry(key: p, value: page) in cases.entries) {
      final shown = await present(tester, p);
      expect(shown, p, reason: '${p.screen}');
      expect(onTab(tester, page), isTrue, reason: '${p.screen}');
    }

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

  testWidgets('the guide reopens when it was already open', (tester) async {
    await showApp(tester);
    await present(tester, const Presentation(AppScreen.guide));
    await present(tester, const Presentation(AppScreen.guide));
    expect(find.byType(GuideScreen), findsOneWidget);
    await present(tester, const Presentation(AppScreen.today));
    expect(find.byType(GuideScreen), findsNothing);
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
    final created = await registry.invoke('trip.create', {
      'title': 'Osaka',
      'destination': 'JP',
    }, origin: ActionOrigin.model) as ActionDone;
    final show = created.record.result.show!;
    final shown = await present(tester, show);
    final id = w.trips.active!.id;
    expect(shown, Presentation(AppScreen.trip, id: id));
    expect(
      (tester.widget<Card>(find.byKey(Key('trip-card-$id'))).shape!
              as RoundedRectangleBorder)
          .side
          .width,
      2,
    );
    final opened = await registry.invoke('app.open', {
      'screen': 'settings',
    }, origin: ActionOrigin.model) as ActionDone;
    expect(
      await present(tester, opened.record.result.show!),
      const Presentation(AppScreen.settings),
    );
    expect(onTab(tester, SettingsScreen), isTrue);
  });
}
