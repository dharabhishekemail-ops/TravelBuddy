/// Children on a trip (KID-01, AGT-04): a traveler can be a child with an
/// age, the age moves on with time, and every search counts children by age
/// (journey simulation 31-Dec-2026: stays were searched for adults only).
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/screens/trip_screen.dart';
import 'package:travelbuddy/trips/booking_links.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_editor.dart';

import '../helpers.dart';

void main() {
  setUp(useDiskRegistry);

  test('a child noted at 7 is 8 a year later, never younger', () {
    const kid = Traveler(
      id: 'k',
      name: 'Sofía',
      childAge: 7,
      ageNotedOn: CalendarDate(2026, 12, 31),
    );
    expect(kid.isChild, isTrue);
    expect(kid.ageOn(const CalendarDate(2027, 4, 12)), 7);
    expect(kid.ageOn(const CalendarDate(2027, 12, 31)), 8);
    expect(kid.ageOn(const CalendarDate(2027, 12, 30)), 7);
    expect(kid.ageOn(const CalendarDate(2025, 1, 1)), 7);
    expect(kid.ageOn(null), 7);
    const adult = Traveler(id: 'a', name: 'Lucía');
    expect(adult.isChild, isFalse);
    expect(adult.ageOn(const CalendarDate(2027, 1, 1)), isNull);
    // Kept across a restart; a broken age or date is read as unknown.
    final back = Traveler.fromJson(kid.toJson());
    expect(back.childAge, 7);
    expect(back.ageNotedOn, const CalendarDate(2026, 12, 31));
    final odd = Traveler.fromJson({
      'id': 'x',
      'childAge': 40,
      'ageNotedOn': '2026-02-30',
    });
    expect(odd.childAge, isNull);
    expect(odd.ageNotedOn, isNull);
    expect(kid.copyWith(name: 'Sofi').childAge, 7);
  });

  test('the party: adults and children with their ages on the first day', () {
    final people = {
      'self': const Traveler(id: 'self', isSelf: true),
      'lucia': const Traveler(id: 'lucia', name: 'Lucía'),
      'sofia': const Traveler(
        id: 'sofia',
        name: 'Sofía',
        childAge: 7,
        ageNotedOn: CalendarDate(2026, 1, 1),
      ),
      'diego': const Traveler(id: 'diego', name: 'Diego', childAge: 4),
    };
    const t = Trip(
      id: 't',
      title: 'Tokyo',
      destination: 'JP',
      start: CalendarDate(2027, 4, 12),
      end: CalendarDate(2027, 4, 18),
      travelerIds: ['self', 'lucia', 'sofia', 'diego'],
    );
    final party = tripParty(t, (id) => people[id]);
    expect(party.adults, 2);
    expect(party.childAges, [8, 4]);
    final links = bookingLinks(
      t,
      where: 'Tokyo',
      travelers: party.adults,
      childAges: party.childAges,
    );
    expect(links.stays.queryParameters['group_adults'], '2');
    expect(links.stays.queryParameters['group_children'], '2');
    expect(links.stays.queryParametersAll['age'], ['8', '4']);
    // Children alone still search with one adult room-holder.
    const kids = Trip(
      id: 'k',
      title: 'Camp',
      destination: 'JP',
      travelerIds: ['diego'],
    );
    expect(tripParty(kids, (id) => people[id]).adults, 1);
    final none = bookingLinks(kids, where: 'Tokyo', travelers: 1);
    expect(none.stays.queryParameters.containsKey('group_children'), isFalse);
  });

  testWidgets('a parent adds a child with an age, and Find stays counts them', (
    tester,
  ) async {
    phoneSurface(tester);
    final original = openBookingLink;
    final opened = <Uri>[];
    openBookingLink = (uri) async {
      opened.add(uri);
      return true;
    };
    addTearDown(() => openBookingLink = original);
    final settings = await freshSettings();
    final book = await currentBook();
    final t = await book.createTrip(
      title: 'Japan in spring',
      destination: 'JP',
      start: const CalendarDate(2027, 4, 12),
      end: const CalendarDate(2027, 4, 18),
    );
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: book,
        medication: await currentMedication(),
        home: TripEditorScreen(tripId: t.id),
      ),
    );
    await tester.pumpAndSettle();
    await scrollAndTap(tester, const Key('traveler-add'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('traveler-name')), 'Sofía');
    expect(find.byKey(const Key('traveler-age')), findsNothing);
    await tester.tap(find.byKey(const Key('traveler-child')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('traveler-age')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('7 years').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('traveler-save')));
    await tester.pumpAndSettle();
    expect(find.text('Sofía (age 7)'), findsOneWidget);
    final sofia = book.travelers.singleWhere((p) => p.name == 'Sofía');
    expect(sofia.childAge, 7);
    expect(sofia.ageNotedOn, isNotNull);
    await scrollAndTap(tester, const Key('trip-save'));
    await tester.pumpAndSettle();
    expect(book.trip(t.id)!.travelerIds, contains(sofia.id));

    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: book,
        medication: await currentMedication(),
        home: const Scaffold(body: TripScreen()),
      ),
    );
    await tester.pumpAndSettle();
    await scrollAndTap(tester, Key('trip-stays-${t.id}'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await tester.pumpAndSettle();
    final q = opened.single.queryParametersAll;
    expect(q['group_adults'], ['1']);
    expect(q['group_children'], ['1']);
    expect(q['age']!.single, anyOf('7', '8'));
  });

  testWidgets('Lina adds a child; an impossible age is refused', (
    tester,
  ) async {
    final book = await currentBook();
    expect(
      () => book.addTraveler(name: 'Too old', childAge: 18),
      throwsArgumentError,
    );
    final k = await book.addTraveler(
      name: 'Diego',
      childAge: 4,
      now: DateTime(2026, 12, 31),
    );
    expect(k.ageNotedOn, const CalendarDate(2026, 12, 31));
  });
}
